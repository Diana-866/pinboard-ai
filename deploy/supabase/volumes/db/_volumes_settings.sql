-- Supabase PostgreSQL volume initialization settings
-- This file is mounted read-only and executed during container initialization
-- It runs as the postgres superuser before any user connections

-- ─── Enable required extensions ──────────────────────────────────────────────
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";
CREATE EXTENSION IF NOT EXISTS "pg_stat_statements";
CREATE EXTENSION IF NOT EXISTS "pg_cron";

-- ─── Create Supabase-specific roles ──────────────────────────────────────────
-- These roles are required by Supabase components (PostgREST, GoTrue, Storage)

-- anon role for PostgREST anonymous access
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'anon') THEN
        CREATE ROLE anon NOINHERIT NOLOGIN NOREPLICATION;
    END IF;
END $$;

-- authenticated role for PostgREST authenticated access
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'authenticated') THEN
        CREATE ROLE authenticated NOINHERIT NOLOGIN NOREPLICATION;
    END IF;
END $$;

-- service_role for PostgREST service access (bypasses RLS)
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'service_role') THEN
        CREATE ROLE service_role NOINHERIT NOLOGIN NOREPLICATION BYPASSRLS;
    END IF;
END $$;

-- Supabase admin roles for internal services
DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'supabase_auth_admin') THEN
        CREATE ROLE supabase_auth_admin WITH LOGIN CREATEDB CREATEROLE REPLICATION BYPASSRLS;
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'supabase_storage_admin') THEN
        CREATE ROLE supabase_storage_admin WITH LOGIN CREATEDB CREATEROLE REPLICATION BYPASSRLS;
    END IF;
END $$;

DO $$
BEGIN
    IF NOT EXISTS (SELECT FROM pg_catalog.pg_roles WHERE rolname = 'supabase_realtime_admin') THEN
        CREATE ROLE supabase_realtime_admin WITH LOGIN CREATEDB CREATEROLE REPLICATION BYPASSRLS;
    END IF;
END $$;

-- ─── Grant permissions to Supabase roles ─────────────────────────────────────
GRANT USAGE ON SCHEMA public TO anon, authenticated, service_role;
GRANT ALL ON ALL TABLES IN SCHEMA public TO anon, authenticated, service_role;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO anon, authenticated, service_role;
GRANT ALL ON ALL FUNCTIONS IN SCHEMA public TO anon, authenticated, service_role;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO anon, authenticated, service_role;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON SEQUENCES TO anon, authenticated, service_role;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON FUNCTIONS TO anon, authenticated, service_role;

-- ─── Storage schema ──────────────────────────────────────────────────────────
CREATE SCHEMA IF NOT EXISTS storage;
GRANT USAGE ON SCHEMA storage TO anon, authenticated, service_role;
GRANT ALL ON ALL TABLES IN SCHEMA storage TO anon, authenticated, service_role;
GRANT ALL ON ALL SEQUENCES IN SCHEMA storage TO anon, authenticated, service_role;
GRANT ALL ON ALL FUNCTIONS IN SCHEMA storage TO anon, authenticated, service_role;

ALTER DEFAULT PRIVILEGES IN SCHEMA storage GRANT ALL ON TABLES TO anon, authenticated, service_role;
ALTER DEFAULT PRIVILEGES IN SCHEMA storage GRANT ALL ON SEQUENCES TO anon, authenticated, service_role;
ALTER DEFAULT PRIVILEGES IN SCHEMA storage GRANT ALL ON FUNCTIONS TO anon, authenticated, service_role;

-- ─── Realtime schema (for future use) ────────────────────────────────────────
CREATE SCHEMA IF NOT EXISTS realtime;
GRANT USAGE ON SCHEMA realtime TO anon, authenticated, service_role;
GRANT ALL ON ALL TABLES IN SCHEMA realtime TO anon, authenticated, service_role;
GRANT ALL ON ALL SEQUENCES IN SCHEMA realtime TO anon, authenticated, service_role;
GRANT ALL ON ALL FUNCTIONS IN SCHEMA realtime TO anon, authenticated, service_role;

ALTER DEFAULT PRIVILEGES IN SCHEMA realtime GRANT ALL ON TABLES TO anon, authenticated, service_role;
ALTER DEFAULT PRIVILEGES IN SCHEMA realtime GRANT ALL ON SEQUENCES TO anon, authenticated, service_role;
ALTER DEFAULT PRIVILEGES IN SCHEMA realtime GRANT ALL ON FUNCTIONS TO anon, authenticated, service_role;

-- ─── pg_cron setup ───────────────────────────────────────────────────────────
-- pg_cron jobs run as the postgres superuser by default
-- For production, consider creating a dedicated cron user with limited permissions

-- ─── PinPosy-specific setup ──────────────────────────────────────────────────
-- Create the pinposy_staging database for the application
-- The application will connect to this database using DATABASE_URL
-- The Supabase components (PostgREST, GoTrue, Storage) connect to 'postgres' database

-- Note: The actual PinPosy schema (tables, functions, RLS policies)
-- is created by the migration scripts (scripts/staging-db-setup.ps1)
-- which run against the pinposy_staging database, not this initialization.

-- ─── Performance hints ───────────────────────────────────────────────────────
-- These settings are handled by postgresql.conf but documented here for reference:
-- shared_buffers = 1GB (25% of 8GB RAM)
-- work_mem = 16MB
-- maintenance_work_mem = 256MB
-- effective_cache_size = 4GB
-- max_connections = 100