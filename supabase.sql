-- AS Swim : réglages, plan et nages (une ligne par compte). L'XP passe par as_events (app « swim »).
create table if not exists public.as_swim_profils (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.as_swim_profils enable row level security;
drop policy if exists "mon profil swim" on public.as_swim_profils;
create policy "mon profil swim" on public.as_swim_profils for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update, delete on public.as_swim_profils to authenticated;
