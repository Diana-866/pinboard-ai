# PinPosy — план доведения до первых пользователей

**Дата:** 2026-12-01  
**Репозиторий:** https://github.com/Diana-866/pinboard-ai  
**Основная ветка:** `main`  
**Рабочий принцип:** один небольшой проверяемый diff за раз; после каждого пункта — тесты, журнал, commit SHA.

> Это рабочий execution-план, а не сертификат готовности. Статусы ниже отражают только доказательства, доступные на момент создания. Полный runtime-аудит фронтенда, backend, внешних интеграций и production-сайта ещё не завершён.

## 1. Цель и критерий запуска

Первый внешний пользователь должен суметь без помощи разработчика:
1. зарегистрироваться, подтвердить адрес (если включено), войти и восстановить доступ;
2. создать проект, добавить сайт и получить сохранённый результат анализа;
3. создать/настроить доски;
4. сгенерировать текст и изображения, увидеть цену до запуска, не потерять результат и не получить двойное списание;
5. отредактировать пины и сохранить их;
6. отправить их в личную очередь проверки, утвердить/отклонить;
7. подключить Pinterest через официальный OAuth, выбрать свой аккаунт и доску;
8. запланировать публикацию, видеть достоверный статус, результат и понятную ошибку;
9. безопасно отключить Pinterest, экспортировать и запросить удаление аккаунта;
10. оплатить тариф/кредиты только после отдельной проверки live-платежей; до этого платёжный интерфейс должен честно показывать, что покупка недоступна/тестовая.

**Definition of Ready for first invited user:** все P0-критерии ниже закрыты; критические пользовательские сценарии пройдены на staging с отдельными тестовыми учётными записями; нет известных P0/P1 дефектов; проверено восстановление резервной копии; юридические страницы доступны; Pinterest Trial ограничения явно соблюдаются; есть мониторинг, контакт поддержки и rollback-процедура. Pinterest Standard approval и production-платежи — отдельные внешние/бизнес-гейты, не подменять ими внутреннюю готовность.

## 2. Фактическая отправная точка (проверено в GitHub 2026-12-01)

- Репозиторий найден через подключённый GitHub: `Diana-866/pinboard-ai`, public, default branch `main`, у интеграции права admin/maintain/push.
- Проверенный последний commit из выдачи GitHub: `d1b9231ea172901ea87b92288b367a5526b1bd64` (24.11.2026), сообщение: автоматическая замена снятой GPTunnel image-модели. Перед каждым следующим изменением заново проверить HEAD, не считать SHA актуальным без повторной проверки.
- README указывает сайт https://pinposy.com, backend https://pinboard-ai-backend.onrender.com; это ссылки из документации, не доказательство текущей доступности.
- Стек по README: React 19/Vite/TypeScript/Tailwind 4; Express/Node; Supabase Postgres/Storage; GPTunnel; Pinterest API; Prodamus.
- README описывает отдельные workers: Pinterest scheduler и account-deletion worker.
- `docs/PROJECT_STATE.md` содержит правило: не менять production SQL, не удалять данные, не менять DNS и не делать production deployment без отдельного явного согласования; секреты не запрашивать/не публиковать; результаты не заявлять без выполнения.
- В PROJECT_STATE на момент чтения написано, что полный file-by-file/runtime audit ещё не завершён. Там же зафиксированы 73 прямых Express routes, карта API, статические аудиты backend и миграций, и чистый replay canonical baseline + migrations 010–148 на disposable PostgreSQL 18.6. Это не доказывает runtime-интеграцию с production.
- `docs/MASTER_REQUIREMENTS.md` прямо отмечает, что исторические PASS и статусы старых commit нельзя переносить на текущий HEAD. Много требований остаются [ ] или [~], в том числе auth recovery/email, tenant isolation E2E, project/board lifecycle, persistent review queue, AI recovery, real Pinterest OAuth/publish, analytics, billing readiness и end-to-end acceptance.
- В репозитории найдено много открытых PR, включая Trial sandbox, CI/Windows runner, генератор GPTunnel, Pinterest diagnostics, AdminVPS/Supabase setup, billing, scheduler и storage/review queue fixes. Нельзя автоматически считать PR частью main или сливать их без сравнения diff и актуального HEAD. Вопросы дублирующих PR и их баз нужно разобрать отдельно.
- README говорит, что Actions runs ранее завершались до первого шага (runner_id=0); это не доказательство прохождения тестов. На момент создания этого документа актуальные команды verify ещё не запускались в этой сессии.

## 3. Жёсткие правила безопасной работы

- [ ] Перед каждым этапом получить актуальный main SHA, ветки, open PR, статус CI и свежий PROJECT_STATE.
- [ ] Не создавать альтернативные worktree. Пользователь работает в основном workspace `X:\!PROGECT\pinboard-ai`; не предлагать отдельные worktree.
- [ ] Не перезаписывать чужие локальные изменения; сначала проверить clean/dirty status локально.
- [ ] Не читать реальные `.env`, ключи, токены, пароли, service-role credentials; работать только с названиями переменных и redacted диагностикой.
- [ ] Не запускать production SQL/migrations, production writes, deploy, DNS cutover, реальные платежи/refunds или реальные публикации без отдельного явного согласия.
- [ ] DB-проверки — только disposable verification cluster / staging, никогда не трогать существующий локальный cluster, PIN_TRIAL или production без отдельного согласования. Не оставлять временные SQL/psql файлы вне отслеживаемой папки.
- [ ] Не удалять/переписывать старые migration, audit, dump или документацию ради чистоты.
- [ ] Не включать параллельно два scheduler/deletion poller.
- [ ] Не повышать статус [~] до [x] только потому, что код присутствует.
- [ ] Каждый commit — небольшой и логичный. Обновлять PROJECT_STATE, журнал и соответствующий реестр требований.
- [ ] Перед любым рискованным изменением записать способ rollback.

## 4. Приоритетный execution checklist

### Этап A — зафиксировать точное состояние и воспроизводимость (P0)
- [ ] A1. Проверить актуальный `main` HEAD, ветки, open PR, последние commits и CI. Записать SHA и время.
- [ ] A2. Сверить `docs/PROJECT_STATE.md`, `docs/MASTER_REQUIREMENTS.md`, `docs/INFRASTRUCTURE_REQUIREMENTS.md`, `docs/LAUNCH_CONTROL.md`, `docs/PLAN_14_DAYS.md`, `planning.md`; выявить противоречия и устаревшие бюджеты (в частности старые 4 000 ₽ против нового лимита 3 000 ₽).
- [ ] A3. Проверить локальный workspace на Windows 11 без альтернативного worktree: branch, HEAD, git status, remote tracking; сохранить локальные изменения.
- [ ] A4. Запустить документированные безопасные проверки: `powershell -ExecutionPolicy Bypass -File .\scripts\verify.ps1` или `./scripts/verify.sh`; отдельно backend tests, frontend tests, typecheck, build. Сохранить полный лог и exit code.
- [ ] A5. Запустить `./scripts/verify.sh --migrations` только на disposable PostgreSQL 18.6 verification cluster, предварительно сверив server identity `127.0.0.1:55439` и каталог `X:\PinPosy-verify-pg18`. Не подключаться к PIN_TRIAL/production.
- [ ] A6. Разобрать CI runner failure и открытые PR: для каждого PR определить base/head, commits, changed files, конфликты, актуальность и тесты; закрывать/сливать только после отдельного согласования.
- [ ] A7. Собрать реестр файлов/модулей и соответствующих тестов; отмечать неиспользуемые файлы только после repo-wide reference scan.

**Приёмка:** точный SHA, чистый/грязный статус, воспроизводимые команды, логи, CI state, перечень PR с решением; никаких production writes.

### Этап B — критические дефекты и сквозные сценарии (P0/P1)
- [ ] B1. Регистрация/вход/logout/session expiry; email confirmation, forgot/reset password; rate limits и защита от перебора.
- [ ] B2. Tenant isolation: пользователь A не читает/меняет проекты, пины, Pinterest аккаунты, медиа, платежи или очереди пользователя B. Проверить API, RLS/Storage и worker ownership.
- [ ] B3. Проекты/сайты/доски: server persistence, edit/delete, empty/error/loading states, повтор запроса, медленная сеть.
- [ ] B4. SSRF hardening анализа сайта: DNS/IP resolution, private/reserved IP, redirect revalidation, DNS rebinding, size/time/content-type limits.
- [ ] B5. AI generation: цена до запуска; idempotency; reservation/settlement/refund; unknown outcome fail-closed; recovery после рестарта; provider model list и aspect-ratio contract; Storage persistence; пользователь не платит повторно из-за retry.
- [ ] B6. Редактор и ручная очередь: очередь хранится серверно по user_id, не в общей памяти/localStorage; A/B isolation; approve/reject/edit/regenerate idempotent; multi-tab race.
- [ ] B7. Pinterest OAuth: state/PKCE/redirect validation, token encryption, refresh lease, revoke, multiple accounts, reconnect, expiry и корректная обработка scopes.
- [ ] B8. Pinterest publish/scheduler: корректные board/account ownership, UTC+timezone/DST, one-worker fencing, retries/rate limit, duplicate prevention, stale job recovery, unknown publish outcome, понятные статусы UI и polling/refresh. Отдельно проверить реальный Trial sandbox путь и ограничения.
- [ ] B9. Analytics: не показывать фиктивные значения; явно обозначать отсутствие API permissions/данных.
- [ ] B10. Billing: Prodamus webhook signature, idempotency, atomic fulfillment, duplicate/out-of-order events, refunds/chargebacks, reconciliation, тарифы/цены и ограничения; live payment readiness отдельно доказать. До доказательства отключить реальные покупки.
- [ ] B11. Account export/deletion: export allowlist; lifecycle state; durable deletion worker; Storage manifest; сохранение обязательных финансовых записей; повторный запуск после сбоя; staging end-to-end.
- [ ] B12. UX: адаптивность, ошибки на русском/английском, доступность, загрузки, пустые состояния, предупреждение о Trial, понятный онбординг и help/support.

**Приёмка:** автоматические unit/integration tests + staging E2E на двух независимых тестовых аккаунтах; каждый критический сценарий повторён после logout/login и обновления страницы; отсутствие необъяснимого mock/demo data.

### Этап C — безопасность, приватность и эксплуатация (P0)
- [ ] C1. Проверить security headers, CORS, CSRF если применимо, cookie/token storage, JWT rotation/revocation, password hashing, rate limits, input validation.
- [ ] C2. Проверить RLS, grants, SECURITY DEFINER/search_path, service role boundaries, Storage policies и signed URLs.
- [ ] C3. Проверить секреты в истории Git, frontend bundle, logs, source maps и CI; если найден секрет — не копировать его в отчёт, выполнить план ротации после согласования.
- [ ] C4. Проверить retention, privacy policy, terms, cookie/analytics consent, user data export/deletion, incident contact.
- [ ] C5. Добавить structured redacted logs, request/correlation IDs, health/readiness/liveness, worker heartbeat, queue lag, provider failure counters.
- [ ] C6. Настроить алерты на backend down, worker down, queue backlog, failed Pinterest publish, GPTunnel balance/error, payment webhook failure, DB storage/backup failure.
- [ ] C7. Проверить backup + restore: PostgreSQL logical dump, storage objects, encryption, retention, restore drill. Автоматическая выгрузка на компьютер пользователя — через локальный scheduled task/agent с pull из защищённого backup endpoint либо зашифрованный backup destination; не открывать DB наружу и не хранить service-role key на ПК в открытом виде.
- [ ] C8. Описать RPO/RTO, runbooks, incident response и rollback.

**Приёмка:** восстановление staging из backup реально выполнено; логирование не содержит credentials/PII сверх необходимости; alert test доказан.

### Этап D — Pinterest Trial demo и заявка на Standard (P0 внешняя зависимость)
- [ ] D1. Проверить актуальную официальную документацию Pinterest Access Tiers, Trial/Standard eligibility, permissions/scopes, rate limits, app review and demo requirements.
- [ ] D2. Сопоставить каждый requested scope с конкретной видимой функцией и API call; удалить ненужные scopes из заявки.
- [ ] D3. Проверить публичные страницы `https://pinposy.com/privacy`, `/terms`, описание продукта, контакт поддержки и app domain.
- [ ] D4. Подготовить чистый тестовый Pinterest account/board и тестовый контент; исключить чужие/личные данные.
- [ ] D5. Сценарий видео: (1) открыть pinposy.com и показать продукт; (2) войти как test user; (3) создать проект; (4) AI generation с показом цены/статуса; (5) редактировать и вручную утвердить пин; (6) connect Pinterest через официальный consent screen; (7) выбрать доску; (8) запланировать публикацию; (9) показать реальный API publish outcome/Pin URL и календарный статус; (10) показать disconnect/настройки и privacy/terms. Не монтировать так, чтобы скрыть ошибки или создать ложное впечатление.
- [ ] D6. Уточнить, разрешает ли Trial именно тот publish workflow, который нужен для демонстрации; проверить sandbox/test pin semantics и видео требования из официальной актуальной инструкции.
- [ ] D7. Записать видео без секретов/личных данных; приложить текстовое описание, test account details только через форму Pinterest, requested scopes justification, links to privacy/terms.
- [ ] D8. Владелец проверяет и отправляет заявку; сохранить дату, текст, requested scopes, ticket/reference и ответ Pinterest.
- [ ] D9. После ответа Pinterest отдельно протестировать Standard quotas/scopes и обновить rate-limit configuration. Не считать Standard granted до письменного подтверждения.

**Приёмка:** видео отражает работающий реальный Trial сценарий; каждый scope обоснован; публичные legal URLs работают; отправка/одобрение фиксируются отдельно. Не публиковать выдуманные лимиты.

### Этап E — российская инфраструктура ≤ 3 000 ₽/мес (после staging)
- [ ] E1. Зафиксировать домен и почту у Beget; DNS zone/records/export; определить, какие DNS записи нельзя затронуть (MX/SPF/DKIM/DMARC).
- [ ] E2. Составить BOM с актуальными российскими ценами: VPS, backup storage, object storage, DB, DNS/CDN, SMTP, monitoring, VAT, traffic, IPv4, snapshots, domain/mail renewals. Порог — ≤3 000 ₽/мес; если не укладывается, показать варианты/компромиссы, не скрывать расходы.
- [ ] E3. Сравнить один VPS (Docker Compose: API + workers + PostgreSQL + Caddy + static frontend) против managed PostgreSQL/object storage. Учитывать, что single VPS — SPOF и требует owner-managed updates/backups/monitoring.
- [ ] E4. Проверить применимость российского законодательства о локализации персональных данных и трансграничной передаче к целевой аудитории/данным; не делать юридических выводов без источников/консультации.
- [ ] E5. Подготовить Dockerfile/compose, reverse proxy TLS, health checks, non-root containers, resource limits, log rotation, firewall, SSH hardening, automatic security updates.
- [ ] E6. Подготовить staging в РФ и перенести тестовую копию DB + Storage; не трогать production.
- [ ] E7. Проверить миграции Supabase/PostgREST/Auth/Storage. Простая замена Supabase URL на обычный PostgreSQL не работает: SDK/RPC/Auth/Storage contract требует либо self-hosted Supabase, либо совместимый API layer.
- [ ] E8. Проверить backup to local PC: encrypted snapshots, incremental/full schedule, retention, checksum, restore test, offsite copy. Клиентский ПК не должен быть единственной копией.
- [ ] E9. Прогнать full E2E на российском staging; проверить Pinterest/GPTunnel/Prodamus reachability from Russian host.
- [ ] E10. Репетиция cutover/rollback: DNS TTL, DB freeze/replication or maintenance window, final backup, object sync, OAuth callback URLs, webhook URLs, CORS, mail DNS preservation.
- [ ] E11. Получить явное согласие владельца на дату cutover. До этого production остаётся на текущей площадке.
- [ ] E12. После cutover — smoke test, monitoring, rollback window, compare record counts and object counts.

**Приёмка:** полный staging parity, измеренное восстановление, проверенный бюджет ≤3 000 ₽/мес или документированное решение владельца о превышении/сокращении scope; домен и почта Beget не повреждены.

### Этап F — приглашение первых пользователей и контроль
- [ ] F1. Подготовить onboarding guide, support email, FAQ, incident contact.
- [ ] F2. Включить invite-only регистрацию / ограниченный rollout; лимитировать AI spend и concurrent jobs.
- [ ] F3. Провести внутренний dogfooding 3–7 дней с реальными тестовыми сценариями.
- [ ] F4. Пригласить 1–3 согласившихся тестовых пользователей; собирать ошибки и обратную связь.
- [ ] F5. Ежедневно проверять publish success, queue age, AI cost, failed webhooks, DB backups, error rate.
- [ ] F6. Исправлять P0/P1 регрессии до расширения приглашений.
- [ ] F7. После устойчивого периода постепенно расширять лимиты.

**Приёмка:** нет потери данных/кредитов, дублирующих списаний/публикаций, необработанных P0/P1 ошибок; backup restore и support process работают.

## 5. Оценка сроков (первичная, уточнить после runtime audit)

| Поток | Оценка активной работы |
|---|---:|
| Актуализация состояния, CI, полный аудит | 12–24 ч |
| Критические сценарии и дефекты | 30–65 ч |
| Безопасность, backup/restore, monitoring | 12–24 ч |
| Pinterest Trial demo + заявка | 6–12 ч разработки/подготовки + ожидание Pinterest |
| РФ staging, Docker, миграция и репетиция | 20–40 ч |
| Первые пользователи и стабилизация | 12–24 ч |

**Итого:** ориентировочно 92–189 часов инженерной работы, то есть 3–6 недель при 5–6 продуктивных часах в день. Pinterest review может добавить от нескольких дней до нескольких недель и не контролируется разработчиком. Это диапазон до полного аудита; после этапа A/B пересчитать по фактическим дефектам. Не обещать «идеальное состояние» или отсутствие всех багов.

## 6. Риски и решения

| Риск | Защита |
|---|---|
| Trial не позволяет полноценный production publish или нужные scopes | До записи видео проверить sandbox semantics; не демонстрировать несуществующий результат |
| Много открытых PR с похожими исправлениями | Сверить каждый с main, не merge без diff/test |
| Supabase-specific API/Storage/RPC при переносе | Сначала архитектурное решение: self-hosted Supabase vs совместимый слой |
| Бюджет 3 000 ₽ не покрывает HA/managed DB/backup | Начать с single VPS staging, считать все расходы и обозначить SPOF |
| Пользовательский ПК недоступен для backup | Отдельная offsite encrypted copy + локальный pull, алерт о пропуске |
| Pinterest/GPTunnel/Prodamus недоступны с РФ VPS | Проверить egress до cutover; иметь разрешённый fallback |
| Дублирующий worker публикует дважды | Один активный poller, lease/fencing/idempotency, health check |
| Production cutover ломает OAuth/webhooks/mail | Staging rehearsal, сохранить Beget MX/TXT, explicit approval, rollback |

## 7. Обязательный журнал работ

После каждого пункта добавлять запись:
- дата/время UTC;
- актуальный base SHA и новый commit SHA;
- файлы/миграции, изменённые и причина;
- команды и точные exit codes;
- тесты и результаты;
- что осталось непроверенным;
- риск и rollback;
- следующий шаг.

Шаблон:

```md
### YYYY-MM-DD — краткое название
- Base SHA:
- Commit SHA:
- Изменения:
- Проверки:
- Результат:
- Непроверено/риски:
- Rollback:
- Следующий шаг:
```

## 8. Текущий статус при создании документа

- [x] GitHub repository найден и права чтения/записи подтверждены.
- [x] README и PROJECT_STATE прочитаны; продуктовая и инфраструктурная документация найдена.
- [x] Известно, что сайт в README — https://pinposy.com.
- [ ] Live runtime сайта и backend не проверены в этой сессии.
- [ ] Полный frontend/backend file-by-file audit не завершён.
- [ ] Текущие tests/build на актуальном HEAD не запускались в этой сессии.
- [ ] Pinterest current official requirements и актуальные provider prices не перепроверены.
- [ ] Ни production, ни БД, ни DNS, ни deployment не изменялись.


## 9. Уточнение по Pinterest API (официальная документация, 2026-12-01)

Проверены актуальные страницы Pinterest Developers:
- Access tiers: https://developers.pinterest.com/docs/key-concepts/access-tiers/
- Sandbox: https://developers.pinterest.com/docs/developer-tools/sandbox/
- Rate limits: https://developers.pinterest.com/docs/reference/rate-limits/
- OAuth: https://developers.pinterest.com/docs/getting-started/set-up-authentication-and-authorization/

Подтверждённые положения:
1. Trial подходит для разработки и тестирования. Созданные через Trial Pins и Boards видны только их создателю как sandbox entities; это не полноценная публикация, видимая аудитории.
2. Standard нужен для продукта, который предоставляет Pinterest-возможности пользователям; он даёт более высокие лимиты и production-поведение Pins/Boards.
3. Для заявки на Standard Pinterest прямо требует видео, где приложение выполняет действие через Pinterest API. В видео должны быть видны authentication flow и live Pinterest integration. Ревью проверяет, что приложение корректно направляет пользователя через OAuth и не хранит чувствительные данные ненадлежащим образом. Wireframe/общая демонстрация без интеграции недостаточны.
4. Запрос на повышение подаётся в My apps → Upgrade (если кнопка доступна), затем подтверждаются данные use case/privacy policy, загружается видео и отправляется заявка.
5. Важно различать **Trial** и **Sandbox host**. Документация Sandbox указывает, что Sandbox поддерживает создание обычных Pins, но не создание video Pins. Поэтому для демонстрации Standard upgrade следует показывать реально работающий OAuth и API action, который поддерживается Trial/Sandbox (например, создание image Pin), а не обещать, что Trial позволяет создать video Pin.
6. На странице rate limits указан универсальный лимит Trial 1 000 запросов в день для всех API requests; Standard — 100 запросов в секунду на пользователя/приложение, плюс отдельные лимиты по категориям. Перед настройкой квот сверять актуальные category limits конкретных endpoints.
7. Redirect URI должен точно совпадать с зарегистрированным URI; OAuth Authorization Code — основной flow для доступа к данным пользователя. Не просить у пользователя Pinterest пароль или session cookie.

**Изменение плана демо:** основной ролик — вход в PinPosy → запуск официального Pinterest OAuth consent → возврат в приложение → выбор доски → создание/публикация обычного тестового Pin через поддерживаемый Trial/Sandbox API → отображение результата и настроек disconnect/privacy. Если Pinterest отдельно требует продемонстрировать video Pin именно как функцию продукта, это нужно уточнить у поддержки/в форме ревью: Trial Sandbox не поддерживает создание video Pins, поэтому не подменять его фальшивым/смонтированным результатом.

**Live-сайт:** попытка открыть https://pinposy.com из доступного web preview завершилась ошибкой недоступности инструмента. Это НЕ доказывает, что сайт лежит; runtime доступность сайта пока помечена «не проверено». Требуется проверка из браузера/HTTP smoke test.

## 10. Журнал изменений этого файла

### 2026-12-01 — создан базовый execution plan
- Base SHA: `d1b9231ea172901ea87b92288b367a5526b1bd64` (последний commit, полученный в GitHub выдаче перед изменением).
- Commit SHA: `09efa25f5a0ced738f072aba2510b6e84b0f54d0`.
- Изменения: добавлен `docs/PRODUCTION_READINESS_PLAN.md`; создан единый приоритизированный checklist A–F, критерии приёмки, оценки, риски, правила безопасной работы.
- Проверка: файл повторно прочитан из GitHub; blob SHA `6d4de56f3121fc87c3150f2cc4b9c74950d92880`.
- Проверки приложения: не запускались.
- Runtime сайта: не подтверждён.
- Production/DB/DNS/deploy: не затрагивались.

### 2026-12-01 — подтверждены требования Pinterest Standard
- Источники: официальные страницы Access tiers, Sandbox, Rate limits и OAuth (ссылки в разделе 9).
- Результат: уточнено, что Trial-created Pins/Boards ограничены sandbox creator visibility; Standard повышает лимиты и открывает production behaviour; Standard upgrade требует видео с authentication flow и реальной Pinterest API integration; Sandbox не поддерживает создание video Pins.
- Изменения: добавлено уточнение по сценарию видео и ограничениям Trial.


## 11. Найденный ключевой PR для Trial/Sandbox — PR #106 (не объединять автоматически)

- PR: https://github.com/Diana-866/pinboard-ai/pull/106 — `Add Pinterest API Trial sandbox support`.
- Base: `main` на SHA `d1b9231ea172901ea87b92288b367a5526b1bd64`.
- Head: `fix/pinterest-trial-sandbox` на SHA `9f465410d6331d764ef4c602a7ca001bdc2f4bd3`.
- На момент проверки PR открыт, 67 commits, 40 изменённых файлов, 859 additions / 105 deletions. GitHub вернул `mergeable=false`.
- По сравнению с исходным base PR на 67 commits ahead и 0 behind. После добавления этого плана в main ветки разошлись: относительно нового main SHA `a20d9f8c172d57a7aba5aea1bd15631cfeea22c5` PR ahead на 67 и behind на 2. Это требует аккуратного обновления PR/base и повторной проверки; нельзя просто нажать merge.
- PR включает не только sandbox feature: миграции 168 и 169, атомарную фиксацию Pinterest OAuth credentials + issuing environment, правки backend/frontend, тесты, Windows/Linux verification scripts и CI workflow. Это существенный набор изменений, который нужно ревьюить целиком.
- В PR body автор сообщает о backend suite 1575 tests (1573 passed, 2 skipped), E2E email verification 50/50, disposable PostgreSQL concurrency 10/10 и других PASS; для обновлённого кода commit `b0f1fec271cad5425481a31806db8a48d311dd9b` часть CI была указана как in progress. Эти результаты пока не перепроверены независимо в этой сессии; не переносить их на main.
- Предварительный вывод: PR #106 — вероятно необходимый путь для реального Trial Sandbox demo, потому что README/main не даёт подтверждённого отдельного sandbox environment toggle. Но сначала провести ревью всего diff, проверить migrations 168–169 на disposable PG, проверить OAuth token environment isolation, Trial token/endpoint contract, scheduler/worker configuration, CI result on exact head, затем обновить PR от текущего main. Не применять миграции к PIN_TRIAL/production и не включать sandbox на live без согласования.

### Следующий конкретный инженерный шаг
- [ ] Разобрать PR #106 по группам: Pinterest environment resolver/OAuth/token refresh; атомарная migration 169; frontend settings; migration chain/verification; workflow/fixtures; документация.
- [ ] Проверить, что все 67 commits и 40 files нужны именно для Trial/Sandbox или отделить независимые изменения.
- [ ] Получить полный актуальный CI result для exact head SHA `9f465410d6331d764ef4c602a7ca001bdc2f4bd3` и latest follow-up commit.
- [ ] Провести локальный diff review и disposable PostgreSQL replay на согласованном verification cluster.
- [ ] Только после clean review — обновить PR и подготовить merge; production enablement остаётся отдельным разрешением.
