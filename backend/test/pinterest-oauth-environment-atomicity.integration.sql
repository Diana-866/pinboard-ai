-- Run only after migrations 028, 032, 168 and 169 on a disposable PostgreSQL database.
-- Proves that v3 binds credentials to their issuing API environment atomically.
BEGIN;

CREATE OR REPLACE FUNCTION public.test_fail_pinterest_environment_marker_update()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  IF NEW.username = 'force-environment-update-failure'
     AND NEW.api_environment = 'sandbox' THEN
    RETURN NULL;
  END IF;
  RETURN NEW;
END;
$$;

CREATE TRIGGER test_fail_pinterest_environment_marker_update
BEFORE UPDATE ON public.pinterest_accounts
FOR EACH ROW
EXECUTE FUNCTION public.test_fail_pinterest_environment_marker_update();

DO $test$
DECLARE
  v_production_user uuid := gen_random_uuid();
  v_sandbox_user uuid := gen_random_uuid();
  v_invalid_user uuid := gen_random_uuid();
  v_failure_user uuid := gen_random_uuid();
  v_attempt uuid;
  v_generation bigint;
  v_result jsonb;
  v_account_id uuid;
  v_environment text;
  v_current_attempt uuid;
  v_count integer;
BEGIN
  INSERT INTO public.users(id, email, token_version, tariff_plan)
  VALUES
    (v_production_user, 'pinterest-env-production-' || v_production_user || '@example.invalid', 0, 'pro'),
    (v_sandbox_user, 'pinterest-env-sandbox-' || v_sandbox_user || '@example.invalid', 0, 'pro'),
    (v_invalid_user, 'pinterest-env-invalid-' || v_invalid_user || '@example.invalid', 0, 'pro'),
    (v_failure_user, 'pinterest-env-failure-' || v_failure_user || '@example.invalid', 0, 'pro');

  -- Legacy callers of v2 still receive the migration 168 default: production.
  v_attempt := gen_random_uuid();
  v_generation := public.begin_pinterest_oauth_attempt(v_production_user::text, v_attempt, 0);
  v_result := public.commit_pinterest_oauth_attempt_v2(
    v_production_user::text, v_attempt, v_generation, 0,
    'production-' || v_production_user, 'production-account',
    'enc:production-access', 'enc:production-refresh',
    'boards:read,pins:write', now() + interval '1 hour'
  );
  IF coalesce(v_result ->> 'ok', 'false') <> 'true' THEN
    RAISE EXCEPTION 'legacy v2 OAuth commit failed: %', v_result;
  END IF;
  v_account_id := (v_result ->> 'account_id')::uuid;
  SELECT api_environment INTO v_environment
    FROM public.pinterest_accounts WHERE id = v_account_id;
  IF v_environment IS DISTINCT FROM 'production' THEN
    RAISE EXCEPTION 'legacy v2 OAuth credentials must default to production, got %', v_environment;
  END IF;

  -- v3 stores sandbox credentials and their environment in the same transaction.
  v_attempt := gen_random_uuid();
  v_generation := public.begin_pinterest_oauth_attempt(v_sandbox_user::text, v_attempt, 0);
  v_result := public.commit_pinterest_oauth_attempt_v3(
    v_sandbox_user::text, v_attempt, v_generation, 0,
    'sandbox-' || v_sandbox_user, 'sandbox-account',
    'enc:sandbox-access', 'enc:sandbox-refresh',
    'boards:read,pins:write', now() + interval '1 hour', 'sandbox'
  );
  IF coalesce(v_result ->> 'ok', 'false') <> 'true' THEN
    RAISE EXCEPTION 'sandbox v3 OAuth commit failed: %', v_result;
  END IF;
  v_account_id := (v_result ->> 'account_id')::uuid;
  SELECT api_environment INTO v_environment
    FROM public.pinterest_accounts WHERE id = v_account_id;
  IF v_environment IS DISTINCT FROM 'sandbox' THEN
    RAISE EXCEPTION 'sandbox API environment was not stored atomically, got %', v_environment;
  END IF;

  -- Invalid environments are rejected before v2 can persist any credential.
  v_attempt := gen_random_uuid();
  v_generation := public.begin_pinterest_oauth_attempt(v_invalid_user::text, v_attempt, 0);
  v_result := public.commit_pinterest_oauth_attempt_v3(
    v_invalid_user::text, v_attempt, v_generation, 0,
    'invalid-' || v_invalid_user, 'invalid-account',
    'enc:must-not-persist', 'enc:must-not-persist-refresh',
    'boards:read,pins:write', now() + interval '1 hour', 'staging'
  );
  IF coalesce(v_result ->> 'ok', '') <> 'false' OR coalesce(v_result ->> 'reason', '') <> 'invalid_api_environment' THEN
    RAISE EXCEPTION 'invalid API environment was not rejected: %', v_result;
  END IF;
  SELECT count(*) INTO v_count
    FROM public.pinterest_accounts
   WHERE user_id = v_invalid_user::text;
  IF v_count <> 0 THEN
    RAISE EXCEPTION 'invalid API environment persisted % account rows', v_count;
  END IF;
  SELECT current_attempt_id INTO v_current_attempt
    FROM public.pinterest_oauth_connection_state
   WHERE user_id = v_invalid_user::text;
  IF v_current_attempt IS DISTINCT FROM v_attempt THEN
    RAISE EXCEPTION 'invalid environment unexpectedly consumed the OAuth attempt';
  END IF;

  -- Force the v3 marker UPDATE to affect no row. The raised exception must roll
  -- back the v2 account insert and the consumed OAuth attempt as one transaction.
  v_attempt := gen_random_uuid();
  v_generation := public.begin_pinterest_oauth_attempt(v_failure_user::text, v_attempt, 0);
  BEGIN
    v_result := public.commit_pinterest_oauth_attempt_v3(
      v_failure_user::text, v_attempt, v_generation, 0,
      'failure-' || v_failure_user, 'force-environment-update-failure',
      'enc:must-rollback', 'enc:must-rollback-refresh',
      'boards:read,pins:write', now() + interval '1 hour', 'sandbox'
    );
    RAISE EXCEPTION 'expected v3 to fail when api_environment cannot be persisted';
  EXCEPTION
    WHEN OTHERS THEN
      IF position('Pinterest OAuth account environment could not be committed' IN SQLERRM) = 0 THEN
        RAISE;
      END IF;
  END;

  SELECT count(*) INTO v_count
    FROM public.pinterest_accounts
   WHERE user_id = v_failure_user::text;
  IF v_count <> 0 THEN
    RAISE EXCEPTION 'failed environment commit left % partial account rows', v_count;
  END IF;
  SELECT current_attempt_id INTO v_current_attempt
    FROM public.pinterest_oauth_connection_state
   WHERE user_id = v_failure_user::text;
  IF v_current_attempt IS DISTINCT FROM v_attempt THEN
    RAISE EXCEPTION 'failed environment commit consumed the OAuth attempt despite rollback';
  END IF;
END;
$test$;

DROP TRIGGER test_fail_pinterest_environment_marker_update ON public.pinterest_accounts;
DROP FUNCTION public.test_fail_pinterest_environment_marker_update();
ROLLBACK;
