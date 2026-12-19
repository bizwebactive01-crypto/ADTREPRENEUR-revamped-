-- ADTREPRENEUR storage and staff access. Run once in Supabase: SQL Editor > New query > paste > Run.

create table if not exists public.submissions (
  id         uuid primary key default gen_random_uuid(),
  ref        text unique not null,
  created_at timestamptz not null default now(),
  entry      jsonb not null,
  status     text not null default 'new',
  notes      text not null default '',
  constraint entry_size check (pg_column_size(entry) < 20000),
  constraint status_ok  check (status in ('new','contacted','in pilot','done','not a fit'))
);

create table if not exists public.swots (
  ref         text primary key,
  client_name text not null default '',
  data        jsonb not null,
  updated_at  timestamptz not null default now(),
  updated_by  text
);

create table if not exists public.staff (
  email text primary key
);

-- Who counts as staff: a signed-in user whose email is in the staff table.
create or replace function public.is_staff() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.staff where lower(email) = lower(coalesce(auth.jwt()->>'email','')));
$$;

alter table public.submissions enable row level security;
alter table public.swots       enable row level security;
alter table public.staff       enable row level security;   -- no policies: nobody can read it directly

-- Public visitors may ONLY add a new submission (they can never read, change or delete anything).
create policy "visitors can submit" on public.submissions
  for insert to anon, authenticated
  with check (status = 'new' and notes = '');

-- Staff only
create policy "staff read submissions"   on public.submissions for select to authenticated using (public.is_staff());
create policy "staff update submissions" on public.submissions for update to authenticated using (public.is_staff()) with check (public.is_staff());
create policy "staff delete submissions" on public.submissions for delete to authenticated using (public.is_staff());

create policy "staff read swots"   on public.swots for select to authenticated using (public.is_staff());
create policy "staff insert swots" on public.swots for insert to authenticated with check (public.is_staff());
create policy "staff update swots" on public.swots for update to authenticated using (public.is_staff()) with check (public.is_staff());
create policy "staff delete swots" on public.swots for delete to authenticated using (public.is_staff());

-- Add yourself and your team here (use the same emails you create users for). Edit, then run.
insert into public.staff (email) values
  ('adtrepreneur01@gmail.com')
on conflict do nothing;
