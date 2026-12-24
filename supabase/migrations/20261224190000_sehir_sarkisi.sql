-- Şehrin şarkısı (Müslüm, 24 Aralık 2026; madde 15). Gezgin ya kendi
-- özgün şarkısını ya da anonim bir eseri kendi seslendirmesiyle gönderir.
-- Gönderen beyan eder: eser ve kayıt kendisine ait ya da eser anonim;
-- başkasının düzenlemesi ya da kaydı kullanılmadı; MOLA'ya ücretsiz ve
-- süresiz yayın izni verir. Yönetici onaylayınca şehrin sayfasında oylamaya
-- açılır; en çok oy alan "şehrin şarkısı" olur. Telif bildirimi 2 kişiye
-- ulaşınca şarkı gizlenir ve yeniden yöneticiye düşer.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('sehir-sarkilari', 'sehir-sarkilari', false, 8388608,
        array['audio/mpeg', 'audio/mp4', 'audio/m4a', 'audio/x-m4a', 'audio/aac'])
on conflict (id) do update
  set file_size_limit = excluded.file_size_limit,
      allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "sarki yukle" on storage.objects;
create policy "sarki yukle"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'sehir-sarkilari'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "sarki kendi okur" on storage.objects;
create policy "sarki kendi okur"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'sehir-sarkilari'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

drop policy if exists "sarki kendi siler" on storage.objects;
create policy "sarki kendi siler"
  on storage.objects for delete to authenticated
  using (
    bucket_id = 'sehir-sarkilari'
    and (storage.foldername(name))[1] = auth.uid()::text
  );

create table if not exists public.sehir_sarkilari (
  id bigint generated always as identity primary key,
  kullanici uuid references auth.users (id) on delete cascade,
  sehir text not null check (char_length(sehir) <= 40),
  eser_adi text not null check (char_length(eser_adi) between 2 and 80),
  gorunen_ad text not null check (char_length(gorunen_ad) between 2 and 40),
  tur text not null check (tur in ('ozgun', 'anonim')),
  yol text not null unique check (char_length(yol) <= 200),
  durum text not null default 'bekliyor'
    check (durum in ('bekliyor', 'oylamada', 'reddedildi', 'gizli')),
  zaman timestamptz not null default now()
);
create index if not exists sehir_sarkilari_sehir on public.sehir_sarkilari (sehir, durum);
alter table public.sehir_sarkilari enable row level security;
revoke all on public.sehir_sarkilari from anon, authenticated;

create table if not exists public.sarki_oylari (
  sarki bigint not null references public.sehir_sarkilari (id) on delete cascade,
  kullanici uuid not null references auth.users (id) on delete cascade,
  primary key (sarki, kullanici)
);
alter table public.sarki_oylari enable row level security;
revoke all on public.sarki_oylari from anon, authenticated;

create table if not exists public.sarki_telif_bildirimleri (
  sarki bigint not null references public.sehir_sarkilari (id) on delete cascade,
  kullanici uuid not null references auth.users (id) on delete cascade,
  primary key (sarki, kullanici)
);
alter table public.sarki_telif_bildirimleri enable row level security;
revoke all on public.sarki_telif_bildirimleri from anon, authenticated;

drop policy if exists "sarki yonetici okur" on storage.objects;
create policy "sarki yonetici okur"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'sehir-sarkilari'
    and exists (select 1 from public.yoneticiler y where y.kullanici = auth.uid())
  );

drop policy if exists "oylamadaki sarki herkes okur" on storage.objects;
create policy "oylamadaki sarki herkes okur"
  on storage.objects for select to anon, authenticated
  using (
    bucket_id = 'sehir-sarkilari'
    and exists (select 1 from public.sehir_sarkilari s
                 where s.yol = name and s.durum = 'oylamada')
  );

create or replace function public.sarki_gonder(
  p_sehir text, p_eser_adi text, p_gorunen_ad text, p_tur text,
  p_yol text, p_beyan boolean, p_izin boolean
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  if not (coalesce(p_beyan, false) and coalesce(p_izin, false)) then
    raise exception 'Beyan ve izin gerekli' using errcode = '22023';
  end if;
  if p_yol not like k::text || '/%' then
    raise exception 'Geçersiz kayıt' using errcode = '22023';
  end if;
  if public.uygunsuz_mu(p_eser_adi) or public.uygunsuz_mu(p_gorunen_ad) then
    raise exception 'Uygunsuz söz var' using errcode = '22023';
  end if;
  if (select count(*) from public.sehir_sarkilari s
       where s.kullanici = k and s.zaman > now() - interval '7 days') >= 3 then
    raise exception 'Bu hafta için sınır doldu' using errcode = '22023';
  end if;
  insert into public.sehir_sarkilari (kullanici, sehir, eser_adi, gorunen_ad, tur, yol)
  values (k, p_sehir, btrim(p_eser_adi), btrim(p_gorunen_ad), p_tur, p_yol);
end;
$$;
revoke all on function public.sarki_gonder(text, text, text, text, text, boolean, boolean) from public, anon;
grant execute on function public.sarki_gonder(text, text, text, text, text, boolean, boolean) to authenticated;

-- Şehrin oylamadaki şarkıları; en çok oy alan önce. İlk sıradaki "şehrin
-- şarkısı"dır.
create or replace function public.sehir_sarkilari_listesi(p_sehir text)
returns table (
  id bigint, eser_adi text, gorunen_ad text, tur text, yol text,
  oy integer, oyladim boolean, benim boolean
)
language sql
stable
security definer
set search_path = ''
as $$
  select s.id, s.eser_adi, s.gorunen_ad, s.tur, s.yol,
         (select count(*) from public.sarki_oylari o where o.sarki = s.id)::integer as oy,
         exists (select 1 from public.sarki_oylari o
                  where o.sarki = s.id and o.kullanici = auth.uid()),
         s.kullanici = auth.uid()
    from public.sehir_sarkilari s
   where s.sehir = p_sehir and s.durum = 'oylamada'
   order by oy desc, s.zaman
   limit 30;
$$;
revoke all on function public.sehir_sarkilari_listesi(text) from public, anon;
grant execute on function public.sehir_sarkilari_listesi(text) to authenticated;

create or replace function public.sarki_oyla(p_id bigint, p_oy boolean)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  if p_oy then
    if exists (select 1 from public.sehir_sarkilari s
                where s.id = p_id and s.durum = 'oylamada' and s.kullanici is distinct from k) then
      insert into public.sarki_oylari (sarki, kullanici) values (p_id, k)
      on conflict do nothing;
    end if;
  else
    delete from public.sarki_oylari where sarki = p_id and kullanici = k;
  end if;
end;
$$;
revoke all on function public.sarki_oyla(bigint, boolean) from public, anon;
grant execute on function public.sarki_oyla(bigint, boolean) to authenticated;

create or replace function public.sarki_telif_bildir(p_id bigint)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  insert into public.sarki_telif_bildirimleri (sarki, kullanici) values (p_id, k)
  on conflict do nothing;
  if (select count(*) from public.sarki_telif_bildirimleri t where t.sarki = p_id) >= 2 then
    update public.sehir_sarkilari set durum = 'gizli' where id = p_id and durum = 'oylamada';
  end if;
end;
$$;
revoke all on function public.sarki_telif_bildir(bigint) from public, anon;
grant execute on function public.sarki_telif_bildir(bigint) to authenticated;

create or replace function public.onay_bekleyen_sarkilar()
returns table (
  id bigint, sehir text, eser_adi text, gorunen_ad text, tur text, yol text,
  durum text, telif integer
)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  return query
    select s.id, s.sehir, s.eser_adi, s.gorunen_ad, s.tur, s.yol, s.durum,
           (select count(*) from public.sarki_telif_bildirimleri t where t.sarki = s.id)::integer
      from public.sehir_sarkilari s
     where s.durum in ('bekliyor', 'gizli')
     order by s.zaman limit 50;
end;
$$;
revoke all on function public.onay_bekleyen_sarkilar() from public, anon;
grant execute on function public.onay_bekleyen_sarkilar() to authenticated;

create or replace function public.sarki_karar(p_id bigint, p_onay boolean)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  s public.sehir_sarkilari%rowtype;
begin
  if not public.yonetici_mi() then
    raise exception 'Yalnız yönetici' using errcode = '42501';
  end if;
  select * into s from public.sehir_sarkilari where id = p_id for update;
  if s.id is null or s.durum not in ('bekliyor', 'gizli') then
    return;
  end if;
  if not p_onay then
    update public.sehir_sarkilari set durum = 'reddedildi' where id = p_id;
    return;
  end if;
  update public.sehir_sarkilari set durum = 'oylamada' where id = p_id;
  delete from public.sarki_telif_bildirimleri where sarki = p_id;
  -- Puan yalnız ilk onayda.
  if s.durum = 'bekliyor' and s.kullanici is not null then
    insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id)
    values (s.kullanici, 'katki', 100, 'sarki-' || p_id);
  end if;
end;
$$;
revoke all on function public.sarki_karar(bigint, boolean) from public, anon;
grant execute on function public.sarki_karar(bigint, boolean) to authenticated;

create or replace function public.sarki_kayitlarim()
returns text[]
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(array_agg(o.name), '{}')
    from storage.objects o
   where o.bucket_id = 'sehir-sarkilari'
     and o.name like auth.uid()::text || '/%';
$$;
revoke all on function public.sarki_kayitlarim() from public, anon;
grant execute on function public.sarki_kayitlarim() to authenticated;
