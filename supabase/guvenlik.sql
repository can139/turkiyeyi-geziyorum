-- Türkiye'yi Geziyorum: provinces tablosu için güvenlik kuralları
-- Herkes okuyabilir; sadece giriş yapmış hesap yazabilir/silebilir.
-- Supabase > SQL Editor'de bir kez çalıştırılır.

alter table public.provinces enable row level security;

-- Tablodaki eski kuralların hepsini kaldır (herkese yazma izni veren varsa onu da)
do $$
declare p record;
begin
  for p in select policyname from pg_policies where schemaname = 'public' and tablename = 'provinces' loop
    execute format('drop policy %I on public.provinces', p.policyname);
  end loop;
end $$;

create policy "Herkes okuyabilir" on public.provinces
  for select using (true);

create policy "Sadece giris yapan ekler" on public.provinces
  for insert to authenticated with check (true);

create policy "Sadece giris yapan gunceller" on public.provinces
  for update to authenticated using (true) with check (true);

create policy "Sadece giris yapan siler" on public.provinces
  for delete to authenticated using (true);
