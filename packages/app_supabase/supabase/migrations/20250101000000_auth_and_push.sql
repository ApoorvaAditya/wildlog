-- Database objects the template's Supabase adapters use.
-- Apply with the Supabase CLI (`supabase db push`) or paste into the SQL
-- editor. Review before applying to a project that already has data.

-- ---------------------------------------------------------------------------
-- Push: one row per device token, owned by a user.
-- ---------------------------------------------------------------------------
create table if not exists public.device_tokens (
  token       text primary key,
  user_id     uuid not null references auth.users (id) on delete cascade,
  platform    text not null
              check (platform in ('android', 'ios', 'macos', 'web', 'windows', 'linux')),
  updated_at  timestamptz not null default now()
);

create index if not exists device_tokens_user_id_idx
  on public.device_tokens (user_id);

-- Row Level Security: the app can only read its own tokens. It never writes
-- the table directly, only through the functions below (a device that
-- switches accounts must be able to take its token over, which a row-level
-- policy alone cannot allow safely).
alter table public.device_tokens enable row level security;

drop policy if exists "read own device tokens" on public.device_tokens;
create policy "read own device tokens"
  on public.device_tokens for select
  to authenticated
  using (user_id = (select auth.uid()));

-- Registers (or takes over) this device's token for the signed-in user.
create or replace function public.register_device_token(
  p_token text,
  p_platform text
) returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if (select auth.uid()) is null then
    raise exception 'not signed in' using errcode = '28000';
  end if;
  insert into public.device_tokens (token, user_id, platform, updated_at)
  values (p_token, (select auth.uid()), p_platform, now())
  on conflict (token) do update
    set user_id = excluded.user_id,
        platform = excluded.platform,
        updated_at = now();
end;
$$;

-- Removes this device's token, but only if it belongs to the signed-in user.
create or replace function public.unregister_device_token(
  p_token text
) returns void
language sql
security definer
set search_path = ''
as $$
  delete from public.device_tokens
  where token = p_token and user_id = (select auth.uid());
$$;

revoke all on function public.register_device_token(text, text) from public, anon;
revoke all on function public.unregister_device_token(text) from public, anon;
grant execute on function public.register_device_token(text, text) to authenticated;
grant execute on function public.unregister_device_token(text) to authenticated;

-- ---------------------------------------------------------------------------
-- Account deletion (app_privacy's RemoteAccountDeleter): the signed-in user
-- deletes their own account. Rows that reference auth.users with
-- `on delete cascade` (like device_tokens above) go with it. Add your own
-- tables' cleanup here or give them the same cascade.
-- ---------------------------------------------------------------------------
create or replace function public.delete_my_account() returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if (select auth.uid()) is null then
    raise exception 'not signed in' using errcode = '28000';
  end if;
  delete from auth.users where id = (select auth.uid());
end;
$$;

revoke all on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
