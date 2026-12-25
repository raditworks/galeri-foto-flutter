-- 1. Buat tabel photos
create table if not exists public.photos (
  id uuid default gen_random_uuid() primary key,
  title text not null,
  image_url text not null,
  image_path text,
  description text,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- 2. Aktifkan Row Level Security (RLS)
alter table public.photos enable row level security;

-- 3. Policy akses publik (untuk praktikum/galeri sederhana)
create policy "Public read access"
  on public.photos for select
  using (true);

create policy "Public insert access"
  on public.photos for insert
  with check (true);

create policy "Public update access"
  on public.photos for update
  using (true)
  with check (true);

create policy "Public delete access"
  on public.photos for delete
  using (true);

-- 4. Aktifkan Realtime untuk tabel photos
alter publication supabase_realtime add table public.photos;

-- 5. Buat Storage bucket 'photos' (public)
insert into storage.buckets (id, name, public)
values ('photos', 'photos', true)
on conflict (id) do nothing;

-- 6. Policy Storage untuk bucket 'photos'
create policy "Public read photos bucket"
  on storage.objects for select
  using (bucket_id = 'photos');

create policy "Public upload photos bucket"
  on storage.objects for insert
  with check (bucket_id = 'photos');

create policy "Public update photos bucket"
  on storage.objects for update
  using (bucket_id = 'photos')
  with check (bucket_id = 'photos');

create policy "Public delete photos bucket"
  on storage.objects for delete
  using (bucket_id = 'photos');