-- Оценки для «Данетки дня».
-- Supabase → SQL Editor → New query → вставить весь файл → Run.

create table if not exists public.votes (
  device_id  text        not null check (char_length(device_id) between 8 and 64),
  puzzle_id  text        not null check (char_length(puzzle_id) between 1 and 64),
  stars      smallint    not null check (stars between 1 and 5),
  updated_at timestamptz not null default now(),
  primary key (device_id, puzzle_id)
);

alter table public.votes enable row level security;

-- Посетители без регистрации могут читать оценки, ставить и менять свою.
drop policy if exists "votes read"   on public.votes;
drop policy if exists "votes insert" on public.votes;
drop policy if exists "votes update" on public.votes;
create policy "votes read"   on public.votes for select to anon using (true);
create policy "votes insert" on public.votes for insert to anon with check (true);
create policy "votes update" on public.votes for update to anon using (true) with check (true);

grant select, insert, update on public.votes to anon;
