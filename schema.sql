-- My Little Journal — Supabase schema
-- This schema is already applied to the hosted project.
-- Uses Supabase Auth user IDs, private image storage, and per-user RLS.

create extension if not exists pgcrypto;

create table if not exists public.journal_books (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  description text not null default '',
  cover_color text not null default '#783b43',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (id, user_id)
);

create table if not exists public.journal_entries (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  book_id uuid not null,
  title text not null default '',
  body text not null default '',
  mood text not null default '',
  entry_date date not null default current_date,
  image_path text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint journal_entries_book_owner_fkey
    foreign key (book_id, user_id)
    references public.journal_books (id, user_id)
    on delete cascade
);

create table if not exists public.journal_tasks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  task_text text not null,
  is_done boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists journal_books_user_id_idx on public.journal_books(user_id);
create index if not exists journal_entries_user_date_idx on public.journal_entries(user_id, entry_date desc);
create index if not exists journal_entries_book_id_idx on public.journal_entries(book_id);
create index if not exists journal_tasks_user_created_idx on public.journal_tasks(user_id, created_at desc);

alter table public.journal_books enable row level security;
alter table public.journal_entries enable row level security;
alter table public.journal_tasks enable row level security;

create policy "Users can manage their own journal books"
on public.journal_books for all to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

create policy "Users can manage their own journal entries"
on public.journal_entries for all to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

create policy "Users can manage their own journal tasks"
on public.journal_tasks for all to authenticated
using ((select auth.uid()) = user_id)
with check ((select auth.uid()) = user_id);

grant usage on schema public to authenticated;
revoke all on table public.journal_books, public.journal_entries, public.journal_tasks from public, anon, authenticated;
grant select, insert, update, delete on table public.journal_books, public.journal_entries, public.journal_tasks to authenticated;

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('journal-images', 'journal-images', false, 8388608, array['image/jpeg','image/png','image/webp','image/gif'])
on conflict (id) do update
set public = excluded.public,
    file_size_limit = excluded.file_size_limit,
    allowed_mime_types = excluded.allowed_mime_types;

create policy "Users can view their own journal images"
on storage.objects for select to authenticated
using (bucket_id = 'journal-images' and (storage.foldername(name))[1] = (select auth.uid())::text);

create policy "Users can upload their own journal images"
on storage.objects for insert to authenticated
with check (bucket_id = 'journal-images' and (storage.foldername(name))[1] = (select auth.uid())::text);

create policy "Users can update their own journal images"
on storage.objects for update to authenticated
using (bucket_id = 'journal-images' and (storage.foldername(name))[1] = (select auth.uid())::text)
with check (bucket_id = 'journal-images' and (storage.foldername(name))[1] = (select auth.uid())::text);

create policy "Users can delete their own journal images"
on storage.objects for delete to authenticated
using (bucket_id = 'journal-images' and (storage.foldername(name))[1] = (select auth.uid())::text);
