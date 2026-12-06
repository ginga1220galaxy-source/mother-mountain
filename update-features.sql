alter table public.mountain_entries
  add column if not exists summit_status text,
  add column if not exists companions text,
  add column if not exists tags text;

create table if not exists public.mountain_wishlist (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text not null default 'よっしー',
  region text,
  prefecture text,
  mountain text not null,
  trailhead text,
  level integer not null default 2
);

alter table public.mountain_wishlist enable row level security;

drop policy if exists "anon all mountain wishlist" on public.mountain_wishlist;
create policy "anon all mountain wishlist"
  on public.mountain_wishlist
  for all
  to anon
  using (true)
  with check (true);
