const { logError, logWarning } = require("./safeLogger");
// Загрузка изображений пинов в Supabase Storage (решение проблемы временных ссылок GPTunnel)
const supabase = require("./supabase");
const http = require("node:http");
const https = require("node:https");
const { httpError } = require("./validate");
const { MAX_IMAGE_BYTES, validateImageBuffer } = require("./imageValidation");
const { compressPinImage } = require("./imageCompression");
const { assertPublicUrl, createPinnedLookup } = require("./publicUrl");
const { extractManagedPinImagePath, buildPinImageObjectPath, uploadManagedPinImageObject, deleteManagedPinImageObject, findCompletedManagedPinImageUpload, validatePinImageBucketConfiguration, EXPECTED_PIN_IMAGE_MIMES } = require("./pinImageLifecycle");

const BUCKET = "pin-images";
const ALLOWED_IMAGE_MIMES = EXPECTED_PIN_IMAGE_MIMES;
let bucketReady = false;

function getManagedPinImagePublicUrl(objectPath) {
  const { data } = supabase.storage.from(BUCKET).getPublicUrl(objectPath);
  if (!data || typeof data.publicUrl !== "string" || !data.publicUrl.trim()) {
    throw httpError(500, "Не удалось получить ссылку на изображение");
  }
  const publicBase = process.env.SUPABASE_PUBLIC_URL;
  if (!publicBase) return data.publicUrl;
  try {
    const internalUrl = new URL(data.publicUrl);
    const externalBase = new URL(publicBase);
    if (externalBase.protocol !== "https:" && process.env.NODE_ENV === "production") {
      throw new Error("SUPABASE_PUBLIC_URL must use HTTPS in production");
    }
    return new URL(`${internalUrl.pathname}${internalUrl.search}`, externalBase.origin).toString();
  } catch {
    throw httpError(500, "Публичный адрес хранилища настроен некорректно");
  }
}

async function ensureBucket() {
  if (bucketReady) return;

  let buckets;
  try {
    const result = await supabase.storage.listBuckets();
    if (result && result.error) {
      throw httpError(503, "Не удалось проверить настройки хранилища изображений");
    }
    buckets = result.data || result;
  } catch (error) {
    logError("storage.event_001", error);
    throw httpError(503, "Не удалось проверить настройки хранилища изображений");
  }

  let bucket = (buckets || []).find((item) => item.name === BUCKET);
  if (!bucket) {
    let created, createError;
    try {
      const result = await supabase.storage.createBucket(BUCKET, {
        public: true,
        fileSizeLimit: MAX_IMAGE_BYTES,
        allowedMimeTypes: ALLOWED_IMAGE_MIMES,
      });
      if (result && result.error) {
        throw httpError(503, "Не удалось создать бакет изображений: " + result.error.message);
      }
      created = result.data || result;
      createError = result.error;
    } catch (error) {
      logError("storage.event_001", error);
      throw httpError(503, "Не удалось создать бакет изображений");
    }
    if (createError) {
      throw httpError(503, "Не удалось создать бакет изображений: " + createError.message);
    }
    bucket = created || { name: BUCKET, public: true, file_size_limit: MAX_IMAGE_BYTES, allowed_mime_types: ALLOWED_IMAGE_MIMES };
  }

  try {
    validatePinImageBucketConfiguration({ ...bucket, name: bucket && bucket.name || BUCKET });
  } catch (error) {
    logError("storage.event_001", error);
    throw httpError(503, "Настройки бакета pin-images не соответствуют требованиям приложения");
  }
  bucketReady = true;
}

// Проверяем сигнатуру, а не доверяем Content-Type, присланному клиентом или источникам.
async function uploadPinImage(file, options = {}) {
  let imageType;
  try {
    imageType = validateImageBuffer(file && file.buffer, file && file.mimetype);
  } catch (e) {
    throw httpError(422, e.message);
  }

  // Сжатие до сохранения: провайдер отдаёт файлы по 2–5 МБ, а в хранилище должен уходить
  // результат. Неудача сжатия не ломает загрузку — уходит исходник (см. imageCompression.js).
  const compression = await compressPinImage(file.buffer);
  if (compression.compressed && compression.buffer !== file.buffer) {
    file = { buffer: compression.buffer, mimetype: compression.mimetype };
    imageType = validateImageBuffer(file.buffer, file.mimetype);
  }
  await ensureBucket();
  const path = buildPinImageObjectPath(imageType.ext, options.idempotencyKey || null);

  try {
    await uploadManagedPinImageObject({
      supabase,
      bucket: BUCKET,
      objectPath: path,
      file: file.buffer,
      contentType: imageType.mime,
    });
  } catch (error) {
    if (error && error.code === "referenced") {
      throw httpError(409, "Это изображение уже используется и не может быть перезаписано");
    }
    if (error && (error.code === "upload_in_progress" || error.code === "deletion_in_progress")) {
      throw httpError(409, "Изображение сейчас обрабатывается. Повторите запрос позже");
    }
    if (error && error.code === "already_deleted") {
      const conflict = httpError(409, "Адрес этого изображения уже был удалён и не может использоваться повторно");
      conflict.code = "already_deleted";
      throw conflict;
    }
    if (error && error.code === "path_quarantined") {
      // A quarantined deterministic key is intentionally never reused: an
      // earlier Storage request may still complete asynchronously. Surface a
      // conflict instead of disguising this lifecycle fence as an HTTP 500.
      const conflict = httpError(409, "Сохранение этого изображения остановлено для защиты от дубликатов. Выполняется безопасное восстановление по новому адресу");
      conflict.code = "path_quarantined";
      throw conflict;
    }
    if (error && error.httpStatus) throw error;
    throw httpError(500, "Не удалось сохранить изображение: " + (error && error.message));
  }

  return getManagedPinImagePublicUrl(path);
}

// Delete only through the database claim protocol. Reference-write triggers
// and upload reservations serialize pins, schedules and generation journals
// against both Storage writes and deletes.
async function deletePinImageIfUnreferenced(imageUrl) {
  const objectPath = extractManagedPinImagePath(
    imageUrl,
    [process.env.SUPABASE_PUBLIC_URL, process.env.SUPABASE_URL],
    BUCKET
  );
  if (!objectPath) return false;
  return deleteManagedPinImageObject({ supabase, bucket: BUCKET, objectPath });
}

module.exports = { uploadPinImage, rehostImage, deletePinImageIfUnreferenced };

// Скачивает картинку по URL (например, временную ссылку GPTunnel) и кладёт её в хранилище.
// URL из ответа внешнего провайдера считается недоверенным: запрещаем private IP,
// DNS rebinding и redirects, чтобы не превратить сервер в SSRF-прокси.
/**
 * "The image is already stored, do not send it again" - a fact the customer cannot infer.
 *
 * These two answers used to be bare 5xx with exactly that sentence, and a 5xx never carries its
 * message: the customer read "внутренняя ошибка сервера, попробуйте позже" and did the one thing the
 * sentence forbids - uploaded the picture again. The code lets the client say it in the customer's
 * language and keep the control disabled.
 */
function imageAlreadyStoredError(message) {
  const error = httpError(503, message);
  error.details = { ...(error.details || {}), code: "image_already_stored" };
  return error;
}

function getManagedPinImagePublicUrl(objectPath) {
  try {
    return getManagedPinImagePublicUrlFromStorage(objectPath);
  } catch {
    throw imageAlreadyStoredError("Изображение уже сохранено, но ссылка на него временно недоступна. Повторите восстановление позже");
  }
}

function getManagedPinImagePublicUrlFromStorage(objectPath) {
  const { data } = supabase.storage.from(BUCKET).getPublicUrl(objectPath);
  if (!data || typeof data.publicUrl !== "string" || !data.publicUrl.trim()) {
    throw new Error("Storage did not return a public URL");
  }
  const publicBase = process.env.SUPABASE_PUBLIC_URL;
  if (!publicBase) return data.publicUrl;
  const internalUrl = new URL(data.publicUrl);
  const externalBase = new URL(publicBase);
  if (externalBase.protocol !== "https:" && process.env.NODE_ENV === "production") {
    throw new Error("SUPABASE_PUBLIC_URL must use HTTPS in production");
  }
  return new URL(`${internalUrl.pathname}${internalUrl.search}`, externalBase.origin).toString();
}

async function rehostImage(sourceUrl, options = {}) {
  if (options.idempotencyKey) {
    let existingPath;
    try {
      existingPath = await findCompletedManagedPinImageUpload({ supabase, bucket: BUCKET, idempotencyKey: options.idempotencyKey });
    } catch (error) {
      // Without a successful lookup we cannot know whether this idempotency key
      // already owns a completed object. Do not download/re-upload blindly:
      // preserve the journaled provider result and let the same request retry.
      logWarning("storage.event_002");
      throw imageAlreadyStoredError("Не удалось проверить ранее сохранённое изображение. Повторите восстановление позже");
    }
    // A completed object must never fall through to a new upload just because
    // URL construction is temporarily unavailable.
    if (existingPath) return getManagedPinImagePublicUrl(existingPath);
  }
  const axios = require("axios");
  let validated;
  try {
    validated = await assertPublicUrl(sourceUrl);
    if (!validated.url.startsWith("https://")) {
      throw httpError(422, "Источник изображения должен использовать HTTPS");
    }
  } catch (e) {
    if (e && e.httpStatus) throw e;
    throw httpError(422, "Провайдер вернул некорректную ссылку на изображение");
  }

  const lookup = createPinnedLookup(validated.host, validated.addresses);
  const httpAgent = new http.Agent({ lookup });
  const httpsAgent = new https.Agent({ lookup });
  let downloadedImage;
  try {
    const response = await axios.get(validated.url, {
      responseType: "arraybuffer",
      timeout: 30000,
      maxContentLength: MAX_IMAGE_BYTES,
      httpAgent,
      httpsAgent,
      proxy: false,
      maxRedirects: 0,
      validateStatus: (status) => status >= 200 && status < 300,
    });
    downloadedImage = {
      buffer: Buffer.from(response.data),
      mimetype: String(response.headers["content-type"] || "").split(";")[0].trim().toLowerCase(),
    };
  } catch (e) {
    if (e && e.httpStatus) throw e;
    logError("storage.event_003");
    throw httpError(502, "Не удалось безопасно получить изображение от провайдера");
  } finally {
    httpAgent.destroy();
    httpsAgent.destroy();
  }

  // Keep the provider-download error boundary separate from the durable
  // Storage/lifecycle write. A failed upload finalization is not a provider
  // download failure; preserve its 409/503/500 status for safe recovery.
  try {
    return await uploadPinImage(downloadedImage, options);
  } catch (primaryError) {
    if (!options.idempotencyKey || !primaryError ||
        !["path_quarantined", "already_deleted"].includes(primaryError.code)) {
      throw primaryError;
    }
    // A quarantined or already-deleted deterministic path is permanently retired.
    // Retry on bounded, deterministic
    // recovery paths derived from the original provider key. The same retry
    // key is reused after process restarts, so a completed fallback is found
    // rather than uploaded again. Never skip an in-progress or referenced path.
    for (let attempt = 1; attempt <= 3; attempt += 1) {
      const recoveryKey = `${options.idempotencyKey}:storage-recovery:${attempt}`;
      try {
        const existingPath = await findCompletedManagedPinImageUpload({
          supabase, bucket: BUCKET, idempotencyKey: recoveryKey,
        });
        if (existingPath) return getManagedPinImagePublicUrl(existingPath);
        return await uploadPinImage(downloadedImage, {
          ...options,
          idempotencyKey: recoveryKey,
        });
      } catch (recoveryError) {
        if (!recoveryError || !["path_quarantined", "already_deleted"].includes(recoveryError.code)) {
          throw recoveryError;
        }
        // This exact recovery path is also permanently retired; advance to
        // the next stable slot. Other conflicts remain hard stops.
      }
    }
    throw httpError(409, "Не удалось восстановить изображение: все безопасные адреса загрузки исчерпаны");
  }
}
