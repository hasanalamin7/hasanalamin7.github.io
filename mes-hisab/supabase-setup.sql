-- মাসিক মেসের হিসাব: run once in Supabase SQL Editor (project hasan-alamin-website)
create table if not exists public.mes_entries (
  id bigint generated always as identity primary key,
  date date not null,
  item text default '',
  meals int not null default 1,
  meal_type text not null default 'দুপুরের',
  weekday text default '',
  created_at timestamptz default now()
);
create table if not exists public.mes_payments (
  id bigint generated always as identity primary key,
  date date not null,
  amount numeric not null,
  created_at timestamptz default now()
);
create table if not exists public.mes_settings (
  key text primary key,
  value text default ''
);
alter table public.mes_entries enable row level security;
alter table public.mes_payments enable row level security;
alter table public.mes_settings enable row level security;
-- No login yet (deferred): public read/write for this personal demo site.
create policy "mes_entries public" on public.mes_entries for all using (true) with check (true);
create policy "mes_payments public" on public.mes_payments for all using (true) with check (true);
create policy "mes_settings public" on public.mes_settings for all using (true) with check (true);
