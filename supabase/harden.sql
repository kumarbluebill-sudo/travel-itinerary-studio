-- MK Itinerary Maker: domain lock on the database. Run once in the Supabase SQL Editor, after feedback.sql. Safe to re-run.
-- Browsers always send the real website address in the Origin header and a page cannot change it, so a copy of the tool on
-- another website cannot use this database. Row level security still decides what each agent may see.
create or replace function public.mk_check_origin() returns void
language plpgsql set search_path = '' as $$
declare o text := coalesce(nullif(current_setting('request.headers', true), '')::json ->> 'origin', '');
begin
  if o = ''
     or o ~ '^https://([a-z0-9-]+\.)*mksolutionsind\.com$'
     or o ~ '^https://mkitinerarymaker(-[a-z0-9-]+-mtb11)?\.vercel\.app$'
     or o ~ '^http://(localhost|127\.0\.0\.1)(:[0-9]+)?$' then return; end if;
  raise exception 'This tool works only on www.mksolutionsind.com' using errcode = '42501';
end $$;
grant execute on function public.mk_check_origin() to anon, authenticated, service_role;
alter role authenticator set pgrst.db_pre_request = 'public.mk_check_origin';
notify pgrst, 'reload config';
