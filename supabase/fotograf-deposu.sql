-- Türkiye'yi Geziyorum: fotoğraf deposu (Supabase Storage)
-- Fotoğraflar artık veritabanında değil "photos" deposunda tutulur.
-- Supabase > SQL Editor'de BİR KEZ çalıştırılır (tekrar çalıştırmak zarar vermez).

-- 1) Herkese açık "photos" deposunu oluştur (en fazla 5 MB, sadece resim)
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('photos', 'photos', true, 5242880, array['image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do update set public = true;

-- 2) Eski kurallar varsa kaldır
drop policy if exists "photos okuma (giris yapan)" on storage.objects;
drop policy if exists "photos yukleme (giris yapan)" on storage.objects;
drop policy if exists "photos guncelleme (giris yapan)" on storage.objects;
drop policy if exists "photos silme (giris yapan)" on storage.objects;

-- 3) Ziyaretçiler fotoğrafları herkese açık linkten görür.
--    Yükleme, değiştirme ve silme sadece giriş yapmış hesapla yapılabilir.
create policy "photos okuma (giris yapan)" on storage.objects
  for select to authenticated using (bucket_id = 'photos');

create policy "photos yukleme (giris yapan)" on storage.objects
  for insert to authenticated with check (bucket_id = 'photos');

create policy "photos guncelleme (giris yapan)" on storage.objects
  for update to authenticated using (bucket_id = 'photos') with check (bucket_id = 'photos');

create policy "photos silme (giris yapan)" on storage.objects
  for delete to authenticated using (bucket_id = 'photos');
