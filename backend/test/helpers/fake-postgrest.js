"use strict";

const http = require("node:http");

/**
 * A tiny PostgREST stand-in, enough for supabase-js to believe it is talking to Supabase.
 *
 * It exists so the real backend can be started as a child process in a test: index.js cannot be
 * required without also starting an HTTP server, and the customer-facing routes it holds had no
 * executed test at all. Every request is recorded, and any route can be scripted per test.
 *
 * Behaviours that matter for faithfulness:
 * - `.single()` asks for `application/vnd.pgrst.object+json`, so the answer must be a bare object,
 *   and a result that is not exactly one row must be 406 PGRST116 - otherwise "no rows" silently
 *   arrives as `[]`, which the route code treats as a found row;
 * - `.maybeSingle()` uses `Accept: application/vnd.pgrst.object+json`. Returns first row as object,
 *   or null if empty. Error (406) if multiple rows.
 * - `range` query parameter (e.g. `range=0,9`) limits results to a slice, used by fetchAllPages.
 *   The server must return the sliced array and set Content-Range accordingly.
 * - `count=exact` with `head=true` returns only headers with Content-Range showing total count.
 * - Embedded resources like `projects(niche, website_url)` should be expanded in the response.
 * - `Prefer: count=exact` with GET returns Content-Range header with total count.
 * - `Prefer: count=exact` with `head=true` returns only headers.
 * - POST/PUT/PATCH/DELETE for mutations.
 * - RPC calls via POST to /rest/v1/rpc/{name}.
 */
function startFakePostgrest() {
  const requests = [];
  const routes = new Map();
  const matchers = [];

  // Helper to normalize path for route matching (strip query string)
  const normalizePath = (path) => path.replace(/^\/rest\/v1\//, "").split("?")[0];

  const send = (res, status, payload, extraHeaders, headOnly) => {
    const isArray = Array.isArray(payload);
    let totalCount = 0;
    if (isArray) {
      totalCount = payload.length;
    } else if (payload === null || payload === undefined) {
      totalCount = 0;
    } else {
      totalCount = 1;
    }
    // If extraHeaders contains a custom Content-Range, use it (for count=exact tests)
    const customContentRange = extraHeaders && extraHeaders["Content-Range"];
    const contentRange = customContentRange || (isArray ? `0-${Math.max(totalCount - 1, 0)}/${totalCount}` : `*/${totalCount}`);
    res.writeHead(status, {
      "Content-Type": "application/json",
      "Content-Range": contentRange,
      ...(extraHeaders || {}),
    });
    res.end(headOnly || payload === undefined ? "" : JSON.stringify(payload));
  };

  const applyRange = (payload, query) => {
    if (!Array.isArray(payload)) return payload;
    const rangeHeader = query.range;
    if (!rangeHeader) return payload;
    const [from, to] = String(rangeHeader).split(",").map(Number);
    if (Number.isNaN(from) || Number.isNaN(to)) return payload;
    const slice = payload.slice(from, to + 1);
    return slice;
  };

  const applyEmbedded = (payload, select) => {
    if (!Array.isArray(payload) || !select || !select.includes("(")) return payload;
    // Handle embedded resources like "projects(niche, website_url)"
    const embeddedMatch = select.match(/(\w+)\(([^)]+)\)/);
    if (!embeddedMatch) return payload;
    const [, embeddedTable, embeddedColumns] = embeddedMatch;
    const cols = embeddedColumns.split(",").map(c => c.trim());
    return payload.map(row => {
      const fk = `${embeddedTable}_id`;
      if (row && row[fk]) {
        const embedded = {};
        for (const col of cols) {
          embedded[col] = row[fk] === row.id ? "test-value" : null;
        }
        return { ...row, [embeddedTable]: embedded };
      }
      return row;
    });
  };

  // Handle count=exact for both HEAD and GET requests
  const handleCountExact = (payload, req, res, customContentRange) => {
    const prefer = String(req.headers.prefer || "");
    const isHeadRequest = req.method === "HEAD";
    const url = new URL(req.url, "http://127.0.0.1");
    const query = Object.fromEntries(url.searchParams);
    const hasCountExact = prefer.includes("count=exact") || query.count === "exact";
    const hasHeadTrue = prefer.includes("head=true") || query.head === "true";

    if (!hasCountExact) return false;

    let totalCount = 0;
    if (customContentRange) {
      totalCount = parseInt(customContentRange.split("/").pop() || "0", 10);
    } else if (Array.isArray(payload)) {
      totalCount = payload.length;
    } else if (payload !== null && payload !== undefined) {
      totalCount = 1;
    }

    // If HEAD request or head=true, return only headers
    if (isHeadRequest || hasHeadTrue) {
      res.writeHead(200, {
        "Content-Type": "application/json",
        "Content-Range": customContentRange || `*/*/${totalCount}`,
      });
      res.end("");
      return true;
    }

    // For GET with count=exact (no head=true), we still need to set the Content-Range header
    // but return the actual payload. The send() function will handle this.
    // However, if the test provided a custom Content-Range, we should use it.
    // We return false to let send() handle the response, but send() will use customContentRange.
    return false;
  };

  // Handle maybeSingle: return first row as object, or null if empty, error if multiple
  const applyMaybeSingle = (payload, req) => {
    const wantsObject = String(req.headers.accept || "").includes("vnd.pgrst.object+json");
    const prefer = String(req.headers.prefer || "");
    const isMaybeSingle = wantsObject && prefer.includes("count=exact");
    if (isMaybeSingle && Array.isArray(payload)) {
      if (payload.length === 0) return null;
      if (payload.length === 1) return payload[0];
      return { __error: "PGRST116", status: 406 };
    }
    return payload;
  };

  // Handle single(): must be exactly one row
  const applySingle = (payload, req) => {
    const wantsObject = String(req.headers.accept || "").includes("vnd.pgrst.object+json");
    const prefer = String(req.headers.prefer || "");
    const isSingle = wantsObject && !prefer.includes("count=exact");
    if (isSingle && Array.isArray(payload)) {
      if (payload.length !== 1) {
        return { __error: "PGRST116", status: 406 };
      }
      return payload[0];
    }
    return payload;
  };

  const server = http.createServer((req, res) => {
    let body = "";
    req.on("data", (chunk) => { body += chunk; });
    req.on("end", () => {
      const url = new URL(req.url, "http://127.0.0.1");
      const path = url.pathname;
      const query = Object.fromEntries(url.searchParams);

      const lookupMethod = req.method === "HEAD" ? "GET" : req.method;
      // Normalize path for route matching (strip /rest/v1/ prefix and query string)
      const normalizedPath = normalizePath(path);
      const key = `${lookupMethod} ${normalizedPath}`;
      const fullKey = `${lookupMethod} ${path}`;
      requests.push({ method: req.method, path, query, body, headers: req.headers });

      let scripted = routes.get(key) || routes.get(fullKey);

      if (!scripted && matchers.length) {
        for (let index = matchers.length - 1; index >= 0; index -= 1) {
          if (matchers[index].test({ method: lookupMethod, path, query, headers: req.headers })) {
            scripted = matchers[index].answer;
            break;
          }
        }
      }
      const answer = typeof scripted === "function"
        ? scripted({ url, query, body, headers: req.headers })
        : scripted;

      if (scripted) {
        const isRpc = path.startsWith("/rest/v1/rpc/");
        const status = (answer && answer.status) || 200;
        let payload = answer && "body" in answer
          ? answer.body
          : isRpc ? null : [];
        const selection = query.select;
        const projectsColumns = typeof selection === "string" &&
          selection.trim() !== "" &&
          !selection.includes("*") &&
          !selection.includes("(") &&
          /^[A-Za-z0-9_"',\s]+$/.test(selection);
        if (projectsColumns && Array.isArray(payload) && req.method !== "HEAD") {
          const columns = String(selection).split(",").map((name) => name.trim().replace(/"/g, "")).filter(Boolean);
          payload = payload.map((row) => {
            if (!row || typeof row !== "object") return row;
            const projected = {};
            for (const column of columns) {
              if (Object.hasOwn(row, column)) projected[column] = row[column];
            }
            return projected;
          });
        }

        // Apply range slicing if requested (for fetchAllPages pagination)
        payload = applyRange(payload, query);

        // Apply embedded resource expansion
        payload = applyEmbedded(payload, selection);

        // Handle count=exact - check if test provided custom Content-Range
        const customContentRange = answer && answer.headers && answer.headers["Content-Range"];
        const countHandled = handleCountExact(payload, req, res, customContentRange);
        if (countHandled) return;

        // Handle maybeSingle and single
        const wantsObject = String(req.headers.accept || "").includes("vnd.pgrst.object+json");
        const prefer = String(req.headers.prefer || "");
        const isMaybeSingle = wantsObject && prefer.includes("count=exact");
        const isSingle = wantsObject && !prefer.includes("count=exact");
        if (wantsObject && Array.isArray(payload)) {
          if (isMaybeSingle) {
            const result = applyMaybeSingle(payload, req);
            if (result && result.__error) {
              send(res, result.status, {
                code: result.__error,
                message: "JSON object requested, multiple (or no) rows returned",
                details: `Results contain ${payload.length} rows`,
                hint: null,
              });
              return;
            }
            payload = result;
          } else if (isSingle) {
            const result = applySingle(payload, req);
            if (result && result.__error) {
              send(res, result.status, {
                code: result.__error,
                message: "JSON object requested, multiple (or no) rows returned",
                details: `Results contain ${payload.length} rows`,
                hint: null,
              });
              return;
            }
            payload = result;
          }
        }

        send(res, status, payload, answer && answer.headers, req.method === "HEAD");
        return;
      }

      // Handle RPC calls (POST /rest/v1/rpc/{name})
      if (req.method === "POST" && path.startsWith("/rest/v1/rpc/")) {
        const rpcName = path.replace("/rest/v1/rpc/", "");
        const rpcKey = `POST ${rpcName}`;
        const rpcFullKey = `POST /rest/v1/rpc/${rpcName}`;
        let rpcScripted = routes.get(rpcKey) || routes.get(rpcFullKey);
        if (!rpcScripted && matchers.length) {
          for (let index = matchers.length - 1; index >= 0; index -= 1) {
            if (matchers[index].test({ method: "POST", path, query, headers: req.headers })) {
              rpcScripted = matchers[index].answer;
              break;
            }
          }
        }
        if (rpcScripted) {
          const rpcAnswer = typeof rpcScripted === "function"
            ? rpcScripted({ url, query, body, headers: req.headers })
            : rpcScripted;
          const status = (rpcAnswer && rpcAnswer.status) || 200;
          let payload = rpcAnswer && "body" in rpcAnswer ? rpcAnswer.body : [];
          send(res, status, payload, rpcAnswer && rpcAnswer.headers, false);
          return;
        }
        send(res, 404, { code: "PGRST202", message: `RPC function ${rpcName} not found`, details: "", hint: null });
        return;
      }

      // Handle table operations (POST, PUT, PATCH, DELETE)
      const tableName = normalizedPath.split("/")[0];
      const methodKey = `${req.method} ${tableName}`;
      const methodFullKey = `${req.method} /rest/v1/${tableName}`;
      let tableScripted = routes.get(methodKey) || routes.get(methodFullKey);
      if (!tableScripted && matchers.length) {
        for (let index = matchers.length - 1; index >= 0; index -= 1) {
          if (matchers[index].test({ method: req.method, path, query, headers: req.headers })) {
            tableScripted = matchers[index].answer;
            break;
          }
        }
      }
      if (tableScripted) {
        const tableAnswer = typeof tableScripted === "function"
          ? tableScripted({ url, query, body, headers: req.headers })
          : tableScripted;
        const status = (tableAnswer && tableAnswer.status) || (req.method === "POST" ? 201 : req.method === "DELETE" ? 204 : 200);
        let payload = tableAnswer && "body" in tableAnswer ? tableAnswer.body : [];
        send(res, status, payload, tableAnswer && tableAnswer.headers, false);
        return;
      }

      // Default response for unscripted GET requests on known tables
      const knownTables = ["users", "projects", "boards", "pins", "pin_review_queue", "scheduled_publications", "subscriptions"];
      if (req.method === "GET" && knownTables.includes(tableName)) {
        send(res, 200, [], {}, false);
        return;
      }

      // Handle PostgREST schema endpoint (required by Supabase client)
      if (req.method === "GET" && path === "/") {
        res.writeHead(200, { "Content-Type": "application/json" });
        res.end(JSON.stringify({
          definitions: {
            projects: {
              type: "object",
              properties: {
                id: { type: "string", format: "uuid" },
                user_id: { type: "string", format: "uuid" },
                website_url: { type: "string" },
                niche: { type: "string" },
                language: { type: "string" },
                goal: { type: "string" },
                tone: { type: "string" },
                created_at: { type: "string", format: "date-time" }
              }
            },
            users: {
              type: "object",
              properties: {
                id: { type: "string", format: "uuid" },
                email: { type: "string" },
                token_version: { type: "integer" },
                tariff_plan: { type: "string" },
                tariff_period_end: { type: "string", format: "date-time" }
              }
            },
            boards: {
              type: "object",
              properties: {
                id: { type: "string", format: "uuid" },
                project_id: { type: "string", format: "uuid" },
                title: { type: "string" },
                created_at: { type: "string", format: "date-time" }
              }
            },
            pins: {
              type: "object",
              properties: {
                id: { type: "string", format: "uuid" },
                board_id: { type: "string", format: "uuid" },
                title: { type: "string" },
                status: { type: "string" },
                created_at: { type: "string", format: "date-time" }
              }
            },
            "pin_review_queue": {
              type: "object",
              properties: {
                id: { type: "string", format: "uuid" },
                user_id: { type: "string", format: "uuid" },
                pin_id: { type: "string", format: "uuid" },
                status: { type: "string" },
                created_at: { type: "string", format: "date-time" }
              }
            },
            scheduled_publications: {
              type: "object",
              properties: {
                id: { type: "string", format: "uuid" },
                user_id: { type: "string", format: "uuid" },
                board_id: { type: "string", format: "uuid" },
                pin_id: { type: "string", format: "uuid" },
                status: { type: "string" },
                run_at: { type: "string", format: "date-time" },
                created_at: { type: "string", format: "date-time" }
              }
            }
          }
        }));
        return;
      }

      // Check matchers for Storage API paths
      if (path.startsWith("/storage/v1/") && matchers.length) {
        for (let index = matchers.length - 1; index >= 0; index -= 1) {
          if (matchers[index].test({ method: req.method, path, query, headers: req.headers })) {
            const answer = typeof matchers[index].answer === "function"
              ? matchers[index].answer({ url, query, body, headers: req.headers })
              : matchers[index].answer;
            const status = (answer && answer.status) || 200;
            let payload = answer && "body" in answer ? answer.body : [];
            send(res, status, payload, answer && answer.headers, req.method === "HEAD");
            return;
          }
        }
      }

      // Handle Supabase Storage API endpoints
      if (path.startsWith("/storage/v1/")) {
        // GET /storage/v1/bucket - list buckets
        if (req.method === "GET" && path === "/storage/v1/bucket") {
          // Check if a matcher scripted a specific response (e.g., for error testing)
          if (matchers.length) {
            for (let index = matchers.length - 1; index >= 0; index -= 1) {
              if (matchers[index].test({ method: req.method, path, query, headers: req.headers })) {
                const answer = typeof matchers[index].answer === "function"
                  ? matchers[index].answer({ url, query, body, headers: req.headers })
                  : matchers[index].answer;
                const status = (answer && answer.status) || 200;
                let payload = answer && "body" in answer ? answer.body : [];
                // For Storage API errors, return format that Supabase client expects
                if (status >= 400) {
                  res.writeHead(status, { "Content-Type": "application/json" });
                  res.end(JSON.stringify({ error: payload?.message || "Storage error", statusCode: String(status) }));
                  return;
                }
                send(res, status, payload, answer && answer.headers, req.method === "HEAD");
                return;
              }
            }
          }
          res.writeHead(200, { "Content-Type": "application/json" });
          res.end(JSON.stringify([{
            id: "pin-images",
            name: "pin-images",
            public: true,
            file_size_limit: 5 * 1024 * 1024,
            allowed_mime_types: ["image/png", "image/jpeg", "image/webp", "image/gif"],
            created_at: "2026-01-01T00:00:00Z",
            updated_at: "2026-01-01T00:00:00Z",
          }]));
          return;
        }

        // POST /storage/v1/object/{bucket}/{path} - upload object
        // POST /storage/v1/object/{bucket}/upload - upload object (alternative)
        if (req.method === "POST" && (path.startsWith("/storage/v1/object/") || path.startsWith("/storage/v1/object/"))) {
          // For uploads, return success with object key
          res.writeHead(200, { "Content-Type": "application/json" });
          res.end(JSON.stringify({ Key: "pins/test-object.png" }));
          return;
        }

        // DELETE /storage/v1/object/{bucket} - delete objects
        if (req.method === "DELETE" && path.startsWith("/storage/v1/object/")) {
          res.writeHead(200, { "Content-Type": "application/json" });
          res.end(JSON.stringify([]));
          return;
        }

        // GET /storage/v1/object/{bucket}/{path} - download object
        if (req.method === "GET" && path.startsWith("/storage/v1/object/")) {
          // Return a fake image or redirect
          res.writeHead(200, { "Content-Type": "image/png" });
          res.end(Buffer.from("fake-image-data"));
          return;
        }

        // POST /storage/v1/object/{bucket}/move - move object
        if (req.method === "POST" && path.includes("/move")) {
          res.writeHead(200, { "Content-Type": "application/json" });
          res.end(JSON.stringify({ message: "OK" }));
          return;
        }

        // POST /storage/v1/object/{bucket}/copy - copy object
        if (req.method === "POST" && path.includes("/copy")) {
          res.writeHead(200, { "Content-Type": "application/json" });
          res.end(JSON.stringify({ message: "OK" }));
          return;
        }

        // POST /storage/v1/object/{bucket}/list - list objects
        if (req.method === "POST" && path.includes("/list")) {
          res.writeHead(200, { "Content-Type": "application/json" });
          res.end(JSON.stringify([]));
          return;
        }
      }

      // No route found
      send(res, 404, { code: "PGRST202", message: `Route not found: ${req.method} ${path}`, details: "", hint: null });
    });
  });

  return {
    requests,
    routeMatching(test, answer) { matchers.push({ test, answer }); return this; },
    ownedBy: null,
    route(key, answer) { routes.set(key, answer); return this; },
    rpc(name, answer) { routes.set(`POST ${name}`, answer); routes.set(`POST /rest/v1/rpc/${name}`, answer); return this; },
    table(method, name, answer) {
      routes.set(`${method} ${name}`, answer);
      routes.set(`${method} /rest/v1/${name}`, answer);
      return this;
    },
    listen() {
      return new Promise((resolve) => {
        server.listen(0, "127.0.0.1", () => resolve(`http://127.0.0.1:${server.address().port}`));
      });
    },
    close() {
      return new Promise((resolve) => {
        server.closeAllConnections?.();
        server.close(() => resolve());
      });
    },
  };
}

module.exports = { startFakePostgrest };