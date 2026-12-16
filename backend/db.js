const { Pool } = require("pg");
const { createClient } = require("@supabase/supabase-js");
const { buildTimedFetch, readSupabaseTimeoutMs } = require("./supabaseTimeout");

const isLocalEnv = ["development", "test"]
  .includes(String(process.env.NODE_ENV || "").trim().toLowerCase());

const databaseUrl = process.env.DATABASE_URL;
const supabaseUrl = process.env.SUPABASE_URL;
const serviceRoleKey = process.env.SUPABASE_SERVICE_ROLE_KEY;
const fallbackKey = process.env.SUPABASE_ANON_KEY;

if (!isLocalEnv && !serviceRoleKey && !databaseUrl) {
  const error = new Error("DATABASE_URL or SUPABASE_SERVICE_ROLE_KEY is required outside local development or test");
  error.code = "config_database_missing";
  throw error;
}

if (!databaseUrl && !supabaseUrl) {
  const error = new Error("DATABASE_URL or SUPABASE_URL is required");
  error.code = "config_database_url_missing";
  throw error;
}

const usePostgres = !!databaseUrl;

let pool;
let supabaseClient;
let mockClient = null;

function setMockClient(client) {
  mockClient = client;
}

function resetMockClient() {
  mockClient = null;
}

function getSupabaseClient() {
  if (mockClient) return mockClient;
  if (supabaseClient) return supabaseClient;
  if (usePostgres) return null;
  supabaseClient = createClient(
    supabaseUrl,
    serviceRoleKey || fallbackKey,
    {
      global: { fetch: buildTimedFetch(globalThis.fetch, readSupabaseTimeoutMs()) },
    }
  );
  return supabaseClient;
}

function getPool() {
  if (mockClient) return null;
  if (pool) return pool;
  if (!usePostgres) return null;
  pool = new Pool({
    connectionString: databaseUrl,
    max: 20,
    idleTimeoutMillis: 30000,
    connectionTimeoutMillis: 10000,
  });

  pool.on("error", (err) => {
    console.error("Unexpected PostgreSQL pool error:", err);
  });
  return pool;
}

function resetForTesting() {
  mockClient = null;
  if (pool) {
    pool.end().catch(() => {});
    pool = null;
  }
  supabaseClient = null;
}

function createQueryBuilder(table) {
  const conditions = [];
  let singleRow = false;
  let limitCount = null;
  let orderByClause = null;
  let rangeStart = null;
  let rangeEnd = null;
  let selectOptions = null;

  function addCondition(column, operator, value) {
    conditions.push({ column, operator, value });
    return builder;
  }

  const builder = {
    select(columns = "*", options = {}) {
      this._selectColumns = columns;
      if (options && (options.count || options.head)) {
        selectOptions = { count: options.count, head: options.head };
      }
      return this;
    },
    eq(column, value) {
      return addCondition(column, "=", value);
    },
    neq(column, value) {
      return addCondition(column, "!=", value);
    },
    gt(column, value) {
      return addCondition(column, ">", value);
    },
    gte(column, value) {
      return addCondition(column, ">=", value);
    },
    lt(column, value) {
      return addCondition(column, "<", value);
    },
    lte(column, value) {
      return addCondition(column, "<=", value);
    },
    in(column, values) {
      return addCondition(column, "IN", values);
    },
    notIn(column, values) {
      return addCondition(column, "NOT IN", values);
    },
    is(column, value) {
      return addCondition(column, "IS", value);
    },
    not(column, operator, value) {
      return addCondition(column, `NOT ${operator}`, value);
    },
    like(column, pattern) {
      return addCondition(column, "LIKE", pattern);
    },
    ilike(column, pattern) {
      return addCondition(column, "ILIKE", pattern);
    },
    order(column, { ascending = true } = {}) {
      orderByClause = `${column} ${ascending ? "ASC" : "DESC"}`;
      return this;
    },
    limit(count) {
      limitCount = count;
      return this;
    },
    range(from, to) {
      rangeStart = from;
      rangeEnd = to;
      return this;
    },
    single() {
      singleRow = true;
      return this;
    },
    maybeSingle() {
      singleRow = 'maybe';
      return this;
    },
    async then(resolve, reject) {
      try {
        const result = await this.execute();
        resolve(result);
      } catch (err) {
        reject(err);
      }
    },
    async execute() {
      if (usePostgres) {
        return executePostgresSelect(table, conditions, this._selectColumns || "*", singleRow, limitCount, orderByClause, rangeStart, rangeEnd);
      } else {
        return executeSupabaseSelect(table, conditions, this._selectColumns || "*", singleRow, limitCount, orderByClause, rangeStart, rangeEnd, selectOptions);
      }
    },
    insert(rows, options = {}) {
      return usePostgres
        ? executePostgresInsert(table, rows, options)
        : executeSupabaseInsert(table, rows, options);
    },
    update(values) {
      return usePostgres
        ? executePostgresUpdate(table, conditions, values)
        : executeSupabaseUpdate(table, conditions, values);
    },
    delete() {
      return usePostgres
        ? executePostgresDelete(table, conditions)
        : executeSupabaseDelete(table, conditions);
    },
    upsert(rows, options = {}) {
      return usePostgres
        ? executePostgresUpsert(table, rows, options)
        : executeSupabaseUpsert(table, rows, options);
    },
  };

  return builder;
}

async function executePostgresSelect(table, conditions, columns, singleRow, limitCount, orderByClause, rangeStart, rangeEnd) {
  const client = await getPool().connect();
  try {
    let sql = `SELECT ${columns} FROM ${table}`;
    const params = [];
    let paramIndex = 1;

    if (conditions.length > 0) {
      const whereClauses = conditions.map((cond) => {
        if (cond.operator === "IN" || cond.operator === "NOT IN") {
          const placeholders = cond.value.map(() => `$${paramIndex++}`).join(", ");
          params.push(...cond.value);
          return `${cond.column} ${cond.operator} (${placeholders})`;
        }
        if (cond.operator === "IS") {
          return `${cond.column} IS ${cond.value === null ? "NULL" : `$${paramIndex++}`}`;
        }
        params.push(cond.value);
        return `${cond.column} ${cond.operator} $${paramIndex++}`;
      });
      sql += ` WHERE ${whereClauses.join(" AND ")}`;
    }

    if (orderByClause) {
      sql += ` ORDER BY ${orderByClause}`;
    }

    if (rangeStart !== null && rangeEnd !== null) {
      const offset = rangeStart;
      const limit = rangeEnd - rangeStart + 1;
      sql += ` LIMIT ${limit} OFFSET ${offset}`;
    } else if (limitCount) {
      sql += ` LIMIT ${limitCount}`;
    }

    const result = await client.query(sql, params);

    if (singleRow === true) {
      if (result.rows.length === 0) {
        return { data: null, error: { message: "Row not found", code: "PGRST116" } };
      }
      if (result.rows.length > 1) {
        return { data: null, error: { message: "Multiple rows returned", code: "PGRST117" } };
      }
      return { data: result.rows[0], error: null };
    }

    if (singleRow === 'maybe') {
      return { data: result.rows[0] || null, error: null };
    }

    return { data: result.rows, error: null };
  } catch (err) {
    return { data: null, error: { message: err.message, code: err.code } };
  } finally {
    client.release();
  }
}

async function executeSupabaseSelect(table, conditions, columns, singleRow, limitCount, orderByClause, rangeStart, rangeEnd, selectOptions) {
  const client = getSupabaseClient();
  let query = client.from(table).select(columns, selectOptions);

  for (const cond of conditions) {
    switch (cond.operator) {
      case "=":
        query = query.eq(cond.column, cond.value);
        break;
      case "!=":
        query = query.neq(cond.column, cond.value);
        break;
      case ">":
        query = query.gt(cond.column, cond.value);
        break;
      case ">=":
        query = query.gte(cond.column, cond.value);
        break;
      case "<":
        query = query.lt(cond.column, cond.value);
        break;
      case "<=":
        query = query.lte(cond.column, cond.value);
        break;
      case "IN":
        query = query.in(cond.column, cond.value);
        break;
      case "NOT IN":
        query = query.not(cond.column, "in", `(${cond.value.join(",")})`);
        break;
      case "IS":
        query = query.is(cond.column, cond.value);
        break;
      case "NOT IS":
        query = query.not(cond.column, "is", cond.value);
        break;
      case "LIKE":
        query = query.like(cond.column, cond.value);
        break;
      case "ILIKE":
        query = query.ilike(cond.column, cond.value);
        break;
    }
  }

  if (orderByClause) {
    const [column, direction] = orderByClause.split(" ");
    query = query.order(column, { ascending: direction === "ASC" });
  }

  if (limitCount) {
    query = query.limit(limitCount);
  }

  if (rangeStart !== null && rangeEnd !== null) {
    query = query.range(rangeStart, rangeEnd);
  }

  if (singleRow === true) {
    query = query.single();
  } else if (singleRow === 'maybe') {
    query = query.maybeSingle();
  }

  return query;
}

async function executePostgresInsert(table, rows, options = {}) {
  const client = await getPool().connect();
  try {
    const rowArray = Array.isArray(rows) ? rows : [rows];
    if (rowArray.length === 0) {
      return { data: [], error: null };
    }

    const columns = Object.keys(rowArray[0]);
    const placeholders = rowArray.map((_, rowIdx) =>
      `(${columns.map((_, colIdx) => `$${rowIdx * columns.length + colIdx + 1}`).join(", ")})`
    ).join(", ");

    const values = rowArray.flatMap(row => columns.map(col => row[col]));

    let sql = `INSERT INTO ${table} (${columns.join(", ")}) VALUES ${placeholders}`;
    if (options.returning !== false) {
      sql += " RETURNING *";
    }

    const result = await client.query(sql, values);
    return { data: result.rows, error: null };
  } catch (err) {
    return { data: null, error: { message: err.message, code: err.code } };
  } finally {
    client.release();
  }
}

function executeSupabaseInsert(table, rows, options = {}) {
  const client = getSupabaseClient();
  let query = client.from(table).insert(rows);
  if (options.returning !== false) {
    query = query.select();
  }
  return query;
}

async function executePostgresUpdate(table, conditions, values) {
  const client = await getPool().connect();
  try {
    const setClauses = [];
    const params = [];
    let paramIndex = 1;

    for (const [column, value] of Object.entries(values)) {
      setClauses.push(`${column} = $${paramIndex++}`);
      params.push(value);
    }

    let sql;
    if (conditions.length > 0) {
      const whereClauses = conditions.map((cond) => {
        if (cond.operator === "IN" || cond.operator === "NOT IN") {
          const placeholders = cond.value.map(() => `$${paramIndex++}`).join(", ");
          params.push(...cond.value);
          return `${cond.column} ${cond.operator} (${placeholders})`;
        }
        if (cond.operator === "IS") {
          return `${cond.column} IS ${cond.value === null ? "NULL" : `$${paramIndex++}`}`;
        }
        params.push(cond.value);
        return `${cond.column} ${cond.operator} $${paramIndex++}`;
      });
      sql = `UPDATE ${table} SET ${setClauses.join(", ")} WHERE ${whereClauses.join(" AND ")}`;
    } else {
      sql = `UPDATE ${table} SET ${setClauses.join(", ")}`;
    }

    sql += " RETURNING *";
    const result = await client.query(sql, params);
    return { data: result.rows, error: null };
  } catch (err) {
    return { data: null, error: { message: err.message, code: err.code } };
  } finally {
    client.release();
  }
}

function executeSupabaseUpdate(table, conditions, values) {
  const client = getSupabaseClient();
  let query = client.from(table).update(values);
  for (const cond of conditions) {
    query = query.eq(cond.column, cond.value);
  }
  return query.select();
}

async function executePostgresDelete(table, conditions) {
  const client = await getPool().connect();
  try {
    let sql = `DELETE FROM ${table}`;
    const params = [];
    let paramIndex = 1;

    if (conditions.length > 0) {
      const whereClauses = conditions.map((cond) => {
        if (cond.operator === "IN" || cond.operator === "NOT IN") {
          const placeholders = cond.value.map(() => `$${paramIndex++}`).join(", ");
          params.push(...cond.value);
          return `${cond.column} ${cond.operator} (${placeholders})`;
        }
        if (cond.operator === "IS") {
          return `${cond.column} IS ${cond.value === null ? "NULL" : `$${paramIndex++}`}`;
        }
        params.push(cond.value);
        return `${cond.column} ${cond.operator} $${paramIndex++}`;
      });
      sql += ` WHERE ${whereClauses.join(" AND ")}`;
    }

    sql += " RETURNING *";
    const result = await client.query(sql, params);
    return { data: result.rows, error: null };
  } catch (err) {
    return { data: null, error: { message: err.message, code: err.code } };
  } finally {
    client.release();
  }
}

function executeSupabaseDelete(table, conditions) {
  const client = getSupabaseClient();
  let query = client.from(table).delete();
  for (const cond of conditions) {
    query = query.eq(cond.column, cond.value);
  }
  return query.select();
}

async function executePostgresUpsert(table, rows, options = {}) {
  const client = await getPool().connect();
  try {
    const rowArray = Array.isArray(rows) ? rows : [rows];
    if (rowArray.length === 0) {
      return { data: [], error: null };
    }

    const columns = Object.keys(rowArray[0]);
    const onConflict = options.onConflict || columns[0];

    const placeholders = rowArray.map((_, rowIdx) =>
      `(${columns.map((_, colIdx) => `$${rowIdx * columns.length + colIdx + 1}`).join(", ")})`
    ).join(", ");

    const values = rowArray.flatMap(row => columns.map(col => row[col]));

    const updateColumns = columns.filter(c => c !== onConflict);
    const updateClause = updateColumns.map(c => `${c} = EXCLUDED.${c}`).join(", ");

    let sql = `INSERT INTO ${table} (${columns.join(", ")}) VALUES ${placeholders}`;
    sql += ` ON CONFLICT (${onConflict}) DO UPDATE SET ${updateClause}`;
    if (options.returning !== false) {
      sql += " RETURNING *";
    }

    const result = await client.query(sql, values);
    return { data: result.rows, error: null };
  } catch (err) {
    return { data: null, error: { message: err.message, code: err.code } };
  } finally {
    client.release();
  }
}

function executeSupabaseUpsert(table, rows, options = {}) {
  const client = getSupabaseClient();
  let query = client.from(table).upsert(rows, { onConflict: options.onConflict });
  if (options.returning !== false) {
    query = query.select();
  }
  return query;
}

async function rpc(functionName, params = {}) {
  if (usePostgres) {
    return executePostgresRpc(functionName, params);
  } else {
    const client = getSupabaseClient();
    return client.rpc(functionName, params);
  }
}

async function executePostgresRpc(functionName, params) {
  const client = await getPool().connect();
  try {
    const paramNames = Object.keys(params);
    const paramValues = Object.values(params);
    const placeholders = paramNames.map((_, i) => `$${i + 1}`).join(", ");
    const sql = `SELECT * FROM ${functionName}(${placeholders})`;

    const result = await client.query(sql, paramValues);
    return { data: result.rows[0]?.result ?? result.rows, error: null };
  } catch (err) {
    return { data: null, error: { message: err.message, code: err.code } };
  } finally {
    client.release();
  }
}

const storage = {
  from(bucket) {
    if (usePostgres) {
      return createPostgresStorage(bucket);
    } else {
      const client = getSupabaseClient();
      return client.storage.from(bucket);
    }
  },
  listBuckets() {
    if (usePostgres) {
      return Promise.resolve({ data: [], error: { message: "Storage not available in PostgreSQL mode", code: "STORAGE_UNAVAILABLE" } });
    } else {
      const client = getSupabaseClient();
      return client.storage.listBuckets();
    }
  },
  createBucket(name, options) {
    if (usePostgres) {
      return Promise.resolve({ data: null, error: { message: "Storage not available in PostgreSQL mode", code: "STORAGE_UNAVAILABLE" } });
    } else {
      const client = getSupabaseClient();
      return client.storage.createBucket(name, options);
    }
  },
};

function createPostgresStorage(bucket) {
  return {
    async upload(path, file, options = {}) {
      console.warn(`Storage upload to bucket "${bucket}" not implemented for direct PostgreSQL. Use Supabase Storage or S3-compatible storage.`);
      return { data: null, error: { message: "Storage not available in PostgreSQL mode", code: "STORAGE_UNAVAILABLE" } };
    },
    async download(path) {
      console.warn(`Storage download from bucket "${bucket}" not implemented for direct PostgreSQL.`);
      return { data: null, error: { message: "Storage not available in PostgreSQL mode", code: "STORAGE_UNAVAILABLE" } };
    },
    async remove(paths) {
      console.warn(`Storage remove from bucket "${bucket}" not implemented for direct PostgreSQL.`);
      return { data: null, error: { message: "Storage not available in PostgreSQL mode", code: "STORAGE_UNAVAILABLE" } };
    },
    async list(path, options = {}) {
      console.warn(`Storage list in bucket "${bucket}" not implemented for direct PostgreSQL.`);
      return { data: [], error: { message: "Storage not available in PostgreSQL mode", code: "STORAGE_UNAVAILABLE" } };
    },
    async createSignedUrl(path, expiresIn) {
      console.warn(`Storage signed URL for bucket "${bucket}" not implemented for direct PostgreSQL.`);
      return { data: null, error: { message: "Storage not available in PostgreSQL mode", code: "STORAGE_UNAVAILABLE" } };
    },
    async getPublicUrl(path) {
      console.warn(`Storage public URL for bucket "${bucket}" not implemented for direct PostgreSQL.`);
      return { data: { publicUrl: "" }, error: null };
    },
  };
}

const auth = {
  async signUp(credentials) {
    if (usePostgres) {
      return { data: null, error: { message: "Auth not implemented in PostgreSQL mode", code: "AUTH_UNAVAILABLE" } };
    }
    const client = getSupabaseClient();
    return client.auth.signUp(credentials);
  },
  async signInWithPassword(credentials) {
    if (usePostgres) {
      return { data: null, error: { message: "Auth not implemented in PostgreSQL mode", code: "AUTH_UNAVAILABLE" } };
    }
    const client = getSupabaseClient();
    return client.auth.signInWithPassword(credentials);
  },
  async signOut() {
    if (usePostgres) {
      return { error: null };
    }
    const client = getSupabaseClient();
    return client.auth.signOut();
  },
  async getUser(jwt) {
    if (usePostgres) {
      return { data: { user: null }, error: { message: "Auth not implemented in PostgreSQL mode", code: "AUTH_UNAVAILABLE" } };
    }
    const client = getSupabaseClient();
    return client.auth.getUser(jwt);
  },
  async refreshSession(refreshToken) {
    if (usePostgres) {
      return { data: { session: null }, error: { message: "Auth not implemented in PostgreSQL mode", code: "AUTH_UNAVAILABLE" } };
    }
    const client = getSupabaseClient();
    return client.auth.refreshSession(refreshToken);
  },
  onAuthStateChange(callback) {
    if (usePostgres) {
      return { data: { subscription: { unsubscribe: () => {} } } };
    }
    const client = getSupabaseClient();
    return client.auth.onAuthStateChange(callback);
  },
};

async function close() {
  if (pool) {
    await pool.end();
    pool = null;
  }
  supabaseClient = null;
}

module.exports = {
  from: createQueryBuilder,
  rpc,
  storage,
  auth,
  close,
  isPostgresMode: usePostgres,
  __setMockClient: setMockClient,
  __resetMockClient: resetMockClient,
  __resetForTesting: resetForTesting,
};