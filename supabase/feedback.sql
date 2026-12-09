-- MK Itinerary Maker: agent feedback (run once in the Supabase SQL Editor, after admin.sql)

-- one row each time an agent sends feedback from the tool
create table if not exists public.feedback (
  id bigint generated always as identity primary key,
  agent_id uuid not null default auth.uid() references public.agents(id) on delete cascade,
  kind text not null default 'Idea' check (kind in ('Idea', 'Problem', 'Other')),
  message text not null check (char_length(message) between 3 and 2000),
  app_version text,
  created_at timestamptz not null default now()
);
create index if not exists feedback_created_idx on public.feedback(created_at desc);
alter table public.feedback enable row level security;
drop policy if exists "agent sends own feedback" on public.feedback;
create policy "agent sends own feedback" on public.feedback for insert to authenticated with check ((select auth.uid()) = agent_id);
revoke all on public.feedback from anon, authenticated;
grant insert (agent_id, kind, message, app_version) on public.feedback to authenticated;

-- the admin page's feedback list. Refuses anyone who is not in public.admins.
create or replace function public.admin_feedback()
returns jsonb language plpgsql stable security definer set search_path = '' as $$
begin
  if not public.is_admin() then
    raise exception 'Only the MK Solutions admin can open this page.' using errcode = '42501';
  end if;
  return coalesce((
    select jsonb_agg(row_to_json(r) order by r.at desc) from (
      select f.created_at as at, a.agent_code, a.company, a.name, a.phone, a.email, f.kind, f.message, f.app_version
      from public.feedback f join public.agents a on a.id = f.agent_id
      order by f.created_at desc limit 500
    ) r), '[]'::jsonb);
end $$;
revoke execute on function public.admin_feedback() from public, anon;
grant execute on function public.admin_feedback() to authenticated;
