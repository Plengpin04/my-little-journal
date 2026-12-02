-- My Little Journal: optional Supabase persistence schema
-- Run in Supabase SQL Editor. Keep service_role keys off the client.
create extension if not exists pgcrypto;
create table if not exists public.journal_books (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 name text not null,
 description text default '',
 cover_color text default '#783b43',
 created_at timestamptz not null default now()
);
create table if not exists public.journal_entries (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 book_id uuid references public.journal_books(id) on delete set null,
 title text default '',
 body text default '',
 mood text default '',
 entry_date date not null default current_date,
 image_path text,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
create table if not exists public.journal_tasks (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 task_text text not null,
 is_done boolean not null default false,
 created_at timestamptz not null default now()
);
alter table public.journal_books enable row level security;
alter table public.journal_entries enable row level security;
alter table public.journal_tasks enable row level security;
create policy "Users manage own books" on public.journal_books for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage own entries" on public.journal_entries for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users manage own tasks" on public.journal_tasks for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
