-- MEDREVISION Production Schema (Supabase PostgreSQL + RLS)
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text not null,
  email text not null,
  university text,
  daily_target integer default 40,
  updated_at timestamptz default now()
);
create table if not exists public.mcq_attempts (
  id bigserial primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  mcq_id text not null,
  chosen_index smallint not null,
  is_correct boolean not null,
  attempted_at timestamptz default now(),
  unique (user_id, mcq_id)
);
alter table public.profiles enable row level security;
alter table public.mcq_attempts enable row level security;
create policy "Users own profile" on public.profiles for all using (auth.uid() = id);
create policy "Users own attempts" on public.mcq_attempts for all using (auth.uid() = user_id);
