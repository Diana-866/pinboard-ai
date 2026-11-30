-- 169_pinterest_oauth_environment_atomicity.sql
-- Store Pinterest credentials and the environment that issued them in one transaction.
-- The v2 RPC remains the source of OAuth fencing, entitlement checks and account limits.
-- This wrapper makes the environment marker part of the same transaction: if the marker
-- cannot be persisted, the credential insert/update is rolled back as well.

create or replace function public.commit_pinterest_oauth_attempt_v3(
  p_user_id text,
  p_attempt_id uuid,
  p_generation bigint,
  p_token_version bigint,
  p_pinterest_user_id text,
  p_username text,
  p_access_token text,
  p_refresh_token text,
  p_scopes text,
  p_expires_at timestamptz,
  p_api_environment text
) returns jsonb
language plpgsql
security definer
set search_path = pg_catalog, public
as $$
declare
  v_result jsonb;
  v_account_id uuid;
begin
  if p_api_environment not in ('production', 'sandbox') then
    return jsonb_build_object('ok', false, 'reason', 'invalid_api_environment');
  end if;

  v_result := public.commit_pinterest_oauth_attempt_v2(
    p_user_id,
    p_attempt_id,
    p_generation,
    p_token_version,
    p_pinterest_user_id,
    p_username,
    p_access_token,
    p_refresh_token,
    p_scopes,
    p_expires_at
  );

  if coalesce((v_result ->> 'ok')::boolean, false) is not true then
    return v_result;
  end if;

  v_account_id := (v_result ->> 'account_id')::uuid;

  update public.pinterest_accounts
     set api_environment = p_api_environment,
         updated_at = now()
   where id = v_account_id
     and user_id = p_user_id;

  if not found then
    raise exception 'Pinterest OAuth account environment could not be committed';
  end if;

  return v_result;
end;
$$;

revoke all on function public.commit_pinterest_oauth_attempt_v3(text,uuid,bigint,bigint,text,text,text,text,text,timestamptz,text)
  from public, anon, authenticated;
grant execute on function public.commit_pinterest_oauth_attempt_v3(text,uuid,bigint,bigint,text,text,text,text,text,timestamptz,text)
  to service_role;
