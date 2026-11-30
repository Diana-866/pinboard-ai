-- 168_pinterest_account_api_environment.sql
-- Bind each stored Pinterest credential pair to the API environment that issued it.
-- Existing rows are production credentials; changing PINTEREST_ENV to sandbox
-- therefore requires a fresh OAuth connection before those tokens can be used.

alter table public.pinterest_accounts
  add column if not exists api_environment text not null default 'production';

do $$
begin
  if not exists (
    select 1
      from pg_constraint
     where conname = 'pinterest_accounts_api_environment_check'
       and conrelid = 'public.pinterest_accounts'::regclass
  ) then
    alter table public.pinterest_accounts
      add constraint pinterest_accounts_api_environment_check
      check (api_environment in ('production', 'sandbox'));
  end if;
end
$$;

comment on column public.pinterest_accounts.api_environment is
  'Pinterest API environment that issued this account token pair: production or sandbox.';
