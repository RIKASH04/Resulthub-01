-- ============================================================
-- Run this in Supabase SQL Editor (Dashboard → SQL Editor)
-- This recreates policies to allow public read and admin-only writes
-- ============================================================

-- Drop old restrictive policies on result_summary
drop policy if exists "Admin full access result_summary" on public.result_summary;
drop policy if exists "Public read result_summary" on public.result_summary;

-- Drop old restrictive policies on marks (also re-create robustly)
drop policy if exists "Admin full access marks" on public.marks;
drop policy if exists "Public read marks" on public.marks;

-- Drop old restrictive policies on students
drop policy if exists "Admin full access students" on public.students;
drop policy if exists "Public read students" on public.students;

-- ── result_summary: public read + admin-only write ──
create policy "Public read result_summary"
  on public.result_summary for select
  using (true);

create policy "Admin insert result_summary"
  on public.result_summary for insert
  with check (auth.jwt() ->> 'email' = 'ADMIN_EMAIL_HERE');

create policy "Admin update result_summary"
  on public.result_summary for update
  using (auth.jwt() ->> 'email' = 'ADMIN_EMAIL_HERE');

create policy "Admin delete result_summary"
  on public.result_summary for delete
  using (auth.jwt() ->> 'email' = 'ADMIN_EMAIL_HERE');

-- ── marks: public read + admin-only write ──
create policy "Public read marks"
  on public.marks for select
  using (true);

create policy "Admin insert marks"
  on public.marks for insert
  with check (auth.jwt() ->> 'email' = 'ADMIN_EMAIL_HERE');

create policy "Admin update marks"
  on public.marks for update
  using (auth.jwt() ->> 'email' = 'ADMIN_EMAIL_HERE');

create policy "Admin delete marks"
  on public.marks for delete
  using (auth.jwt() ->> 'email' = 'ADMIN_EMAIL_HERE');

-- ── students: public read + admin-only write ──
create policy "Public read students"
  on public.students for select
  using (true);

create policy "Admin insert students"
  on public.students for insert
  with check (auth.jwt() ->> 'email' = 'ADMIN_EMAIL_HERE');

create policy "Admin update students"
  on public.students for update
  using (auth.jwt() ->> 'email' = 'ADMIN_EMAIL_HERE');

create policy "Admin delete students"
  on public.students for delete
  using (auth.jwt() ->> 'email' = 'ADMIN_EMAIL_HERE');
