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
 */
function startFakePostgrest() {
  const requests = [];
  const routes = new Map();
  const matchers = [];

  const send = (res, status, payload, extraHeaders, headOnly) => {
    const isArray = Array.isArray(payload);
    const totalCount = isArray ? payload.length : (payload === null || payload === undefined ? 0 : 1);
    res.writeHead(status, {
      "Content-Type": "application/json",
      // supabase-js reads a count from this header when the request asked for one.
      "Content-Range": isArray ? `0-${Math.max(totalCount - 1, 0)}/${totalCount}` : "*/*",
      ...(extraHeaders || {}),
    });
    // A HEAD request is a preflight for a count: the body is empty and only headers matter.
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
    // In a real implementation, this would join with the embedded table.
    // For testing, we just add the embedded object if the foreign key exists.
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

  const applyCountExact = (payload, req, res, customContentRange) => {
    // Check for count=exact in Prefer header (used by supabase-js for .select("id", { count: "exact" }))
    const prefer = String(req.headers.prefer || "");
    if (prefer.includes("count=exact")) {
      let totalCount = 0;
      if (customContentRange) {
        // Use the custom Content-Range from the test (e.g., "*/2")
        totalCount = parseInt(customContentRange.split("/").pop() || "0", 10);
      } else if (Array.isArray(payload)) {
        totalCount = payload.length;
      }
      // Check if head=true is also requested
      if (prefer.includes("head=true")) {
        res.writeHead(200, {
          "Content-Type": "application/json",
          "Content-Range": customContentRange || `*/*/${totalCount}`,
        });
        res.end("");
        return true;
      }
      // Otherwise, just add the Content-Range header (handled by send)
      return false;
    }
    // Also check query parameters as fallback
    const url = new URL(req.url, "http://127.0.0.1");
    const query = Object.fromEntries(url.searchParams);
    if (query.count === "exact" && query.head === "true") {
      let totalCount = 0;
      if (customContentRange) {
        totalCount = parseInt(customContentRange.split("/").pop() || "0", 10);
      } else if (Array.isArray(payload)) {
        totalCount = payload.length;
      }
      res.writeHead(200, {
        "Content-Type": "application/json",
        "Content-Range": customContentRange || `*/*/${totalCount}`,
      });
      res.end("");
      return true;
    }
    return false;
  };

  const server = http.createServer((req, res) => {
    let body = "";
    req.on("data", (chunk) => { body += chunk; });
    req.on("end", () => {
      const url = new URL(req.url, "http://127.0.0.1");
      const path = url.pathname;
      const query = Object.fromEntries(url.searchParams);
      // HEAD (used for count-only reads) answers like GET without a body, so it routes the same way.
      const lookupMethod = req.method === "HEAD" ? "GET" : req.method;
      const key = `${lookupMethod} ${path}`;
      requests.push({ method: req.method, path, query, body, headers: req.headers });

      let scripted = routes.get(key) || routes.get(`${lookupMethod} ${path.replace(/^\/rest\/v1\//, "")}`);
      // DEBUG
      if (!scripted) {
        console.error(`[MOCK] No scripted route found for: ${key}`);
        console.error(`[MOCK] Available routes:`, Array.from(routes.keys()));
      } else {
        console.error(`[MOCK] Found scripted route for: ${key}`);
      }
      if (!scripted && matchers.length) {
        // Last registered wins, like the exact routes: a test that scripts a bucket override must be
        // able to replace the default one registered by a helper.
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
      // If a test has scripted a specific response, apply PostgREST conventions (range, embedded, count)
      // but respect custom headers from the test (e.g., custom Content-Range for count=exact)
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

        // Handle count=exact with head=true (returns only headers)
        // Check if the test provided a custom Content-Range header
        const customContentRange = answer && answer.headers && answer.headers["Content-Range"];
        if (applyCountExact(payload, req, res, customContentRange)) return;

        const wantsObject = String(req.headers.accept || "").includes("vnd.pgrst.object+json");
        const isMaybeSingle = wantsObject && String(req.headers.prefer || "").includes("count=exact");
        if (wantsObject && Array.isArray(payload)) {
          if (isMaybeSingle) {
            // maybeSingle: return first row as object, or null if empty
            payload = payload[0] ?? null;
          } else {
            // single: must be exactly one row
            if (payload.length !== 1) {
              send(res, 406, {
                code: "PGRST116",
                message: "JSON object requested, multiple (or no) rows returned",
                details: `Results contain ${payload.length} rows`,
                hint: null,
              });
              return;
            }
            payload = payload[0];
          }
        }

        send(res, status, payload, answer && answer.headers, req.method === "HEAD");
        return;
      }

      // PostgREST projects the requested columns: a route that trusts the selection (it does not strip
      // anything itself) would otherwise look safe against a double that echoes every stored field.
      // Only a plain column list is projected; `*` and embedded resources are left for the script.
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

      // Handle count=exact with head=true (returns only headers)
      if (applyCountExact(payload, req, res)) return;

      const wantsObject = String(req.headers.accept || "").includes("vnd.pgrst.object+json");
      const isMaybeSingle = wantsObject && String(req.headers.prefer || "").includes("count=exact");
      if (wantsObject && Array.isArray(payload)) {
        if (isMaybeSingle) {
          // maybeSingle: return first row as object, or null if empty
          payload = payload[0] ?? null;
        } else {
          // single: must be exactly one row
          if (payload.length !== 1) {
            send(res, 406, {
              code: "PGRST116",
              message: "JSON object requested, multiple (or no) rows returned",
              details: `Results contain ${payload.length} rows`,
              hint: null,
            });
            return;
          }
          payload = payload[0];
        }
      }

      send(res, status, payload, answer && answer.headers, req.method === "HEAD");
    });
  });

  return {
    requests,
    /**
     * Answers any request a predicate accepts. Storage objects are addressed by an unpredictable name
     * (`pins/<timestamp>-<random>.png`), so an exact route key cannot script them.
     */
    routeMatching(test, answer) { matchers.push({ test, answer }); return this; },
    /** Set when a test needs the ownership check to see another account's row. */
    ownedBy: null,
    route(key, answer) { routes.set(key, answer); return this; },
    rpc(name, answer) { routes.set(`POST /rest/v1/rpc/${name}`, answer); return this; },
    table(method, name, answer) {
      routes.set(`${method} /rest/v1/${name}`, answer);
      // Some helpers address tables through the RPC-shaped key; keep both in step.
      routes.set(`${method} ${name}`, answer);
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