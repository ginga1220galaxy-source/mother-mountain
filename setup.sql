create table if not exists public.mountain_entries (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text not null default 'よっしー',
  entry_date date not null,
  start_time time,
  end_time time,
  mountain text not null,
  prefecture text,
  trailhead text,
  level integer not null default 2 check (level between 1 and 5),
  weather text,
  fatigue text,
  people integer not null default 1,
  memo text,
  image_url text,
  likes integer not null default 0,
  claps integer not null default 0,
  flowers integer not null default 0,
  deleted_at timestamptz
);

create table if not exists public.mountain_comments (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  entry_id bigint not null references public.mountain_entries(id) on delete cascade,
  name text not null,
  body text not null
);

alter table public.mountain_entries enable row level security;
alter table public.mountain_comments enable row level security;

drop policy if exists "anon all mountain entries" on public.mountain_entries;
create policy "anon all mountain entries"
  on public.mountain_entries
  for all
  to anon
  using (true)
  with check (true);

drop policy if exists "anon all mountain comments" on public.mountain_comments;
create policy "anon all mountain comments"
  on public.mountain_comments
  for all
  to anon
  using (true)
  with check (true);
