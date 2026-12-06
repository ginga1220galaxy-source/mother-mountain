alter table public.mountain_entries
  add column if not exists distance_km numeric,
  add column if not exists elevation_gain_m integer;
