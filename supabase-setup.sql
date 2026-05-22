-- ============================================================
--  STUDENT COURSE REGISTRATION SYSTEM — Supabase backend setup
--  Run this in:  Supabase Dashboard → SQL Editor → New query
-- ============================================================

-- 1. Registrations table (stores every submitted enrollment request)
create table if not exists public.registrations (
  id             bigint generated always as identity primary key,
  student_id     text        not null,
  full_name      text        not null,
  email          text        not null,
  phone          text,
  program        text        not null,
  level          text        not null,
  semester       text        not null,
  mode_pref      text        not null,
  newsletter     boolean     default false,
  advising_note  text,
  courses        text        not null,
  total_credits  integer     not null,
  created_at     timestamptz default now()
);

-- 2. Enable Row Level Security
alter table public.registrations enable row level security;

-- 3. Policies — allow the public (anon) frontend to insert + read.
--    (For a class project this is fine; tighten for production.)
create policy "anyone can insert a registration"
  on public.registrations for insert
  to anon
  with check (true);

create policy "anyone can read registrations"
  on public.registrations for select
  to anon
  using (true);

-- Done. The frontend now talks to this table via the anon key.
