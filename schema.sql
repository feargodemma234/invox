-- Run once in Supabase SQL Editor

create table if not exists public.backups (
  user_id uuid primary key references auth.users(id) on delete cascade,
  encrypted_blob text not null default '',
  iv text not null default '',
  kdf_salt text not null,
  kdf_iterations int not null default 600000,
  version int not null default 1,
  updated_at timestamptz not null default now()
);

alter table public.backups enable row level security;

drop policy if exists "own_select" on public.backups;
drop policy if exists "own_insert" on public.backups;
drop policy if exists "own_update" on public.backups;
drop policy if exists "own_delete" on public.backups;

create policy "own_select" on public.backups for select
  using (auth.uid() = user_id);
create policy "own_insert" on public.backups for insert
  with check (auth.uid() = user_id);
create policy "own_update" on public.backups for update
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own_delete" on public.backups for delete
  using (auth.uid() = user_id);

create or replace function public.touch_updated_at()
returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end $$;

drop trigger if exists backups_updated_at on public.backups;
create trigger backups_updated_at before update on public.backups
  for each row execute function public.touch_updated_at();