-- Answers only 'fresh' or 'stale': was there a heartbeat in the last 9 hours?
-- Called by the Worker's /health endpoint. Run once in the Supabase SQL editor.
create or replace function public.heartbeat_status()
returns text
language sql
security definer
set search_path = public
as $$
  select case when max(last_ping) > now() - interval '9 hours' then 'fresh' else 'stale' end
  from heartbeat;
$$;

revoke execute on function public.heartbeat_status() from public;
grant execute on function public.heartbeat_status() to anon;
