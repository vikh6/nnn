create table if not exists public.submissions (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  chesscom_username text,
  lichess_username text,
  chesscom_games integer,
  lichess_games integer,
  chesscom_hours numeric,
  lichess_hours numeric,
  total_games integer not null,
  total_hours numeric not null,
  submitted_at timestamptz not null default now()
);

grant usage on schema public to anon;

alter table public.submissions enable row level security;

drop policy if exists "Allow anonymous submissions" on public.submissions;
create policy "Allow anonymous submissions"
  on public.submissions
  for insert
  to anon
  with check (true);

grant insert on table public.submissions to anon;

notify pgrst, 'reload schema';
