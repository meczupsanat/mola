-- Uygulama hata kaydı (Müslüm, 1 Ocak 2027: "Üçünü de yap, sonra APK").
-- Kim olduğu, hesap numarası ve konum yazılmaz; kayıt hesapla eşleştirilmez.
-- Yalnız hatanın türü, kodda nerede olduğu, uygulama ve Android sürümü durur.
-- 30 günü geçen kayıt her gün silinir.

create table if not exists public.hata_kayitlari (
  id bigint generated always as identity primary key,
  gun date not null default (now() at time zone 'Europe/Istanbul')::date,
  surum text not null check (char_length(surum) <= 20),
  sistem text not null check (char_length(sistem) <= 30),
  tur text not null check (char_length(tur) between 1 and 80),
  mesaj text not null check (char_length(mesaj) <= 200),
  yer text not null check (char_length(yer) <= 1500),
  adet integer not null check (adet between 1 and 100000)
);
create index if not exists hata_kayitlari_gun on public.hata_kayitlari (gun);
alter table public.hata_kayitlari enable row level security;
revoke all on public.hata_kayitlari from anon, authenticated;

-- Bir çağrıda en çok 20, bütün MOLA'da günde en çok 2000 kayıt.
create or replace function public.hata_yaz(p_kayitlar jsonb)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  bugun date := (now() at time zone 'Europe/Istanbul')::date;
  toplam integer;
begin
  if auth.uid() is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;
  if p_kayitlar is null or jsonb_typeof(p_kayitlar) <> 'array'
     or jsonb_array_length(p_kayitlar) > 20 then
    raise exception 'Geçersiz kayıt' using errcode = '22023';
  end if;
  select count(*) into toplam from public.hata_kayitlari where gun = bugun;
  if toplam >= 2000 then
    return;
  end if;
  insert into public.hata_kayitlari (gun, surum, sistem, tur, mesaj, yer, adet)
  select bugun,
         left(coalesce(k->>'surum', ''), 20),
         left(coalesce(k->>'sistem', ''), 30),
         left(k->>'tur', 80),
         left(coalesce(k->>'mesaj', ''), 200),
         left(coalesce(k->>'yer', ''), 1500),
         case when k->>'adet' ~ '^[0-9]{1,5}$'
              then greatest((k->>'adet')::integer, 1) else 1 end
    from jsonb_array_elements(p_kayitlar) as k
   where coalesce(k->>'tur', '') <> '';
end;
$$;
revoke all on function public.hata_yaz(jsonb) from public, anon;
grant execute on function public.hata_yaz(jsonb) to authenticated;

-- Aynı hatalar bir arada; yalnız yönetici görür.
create or replace function public.hata_ozeti()
returns table (
  tur text, mesaj text, yer text, surum text, sistem text,
  adet bigint, son date
)
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if public.yonetici_mi() is not true then
    raise exception 'Yetki yok' using errcode = '42501';
  end if;
  return query
    select h.tur, h.mesaj, h.yer, h.surum,
           string_agg(distinct h.sistem, ', '), sum(h.adet)::bigint, max(h.gun)
      from public.hata_kayitlari h
     group by h.tur, h.mesaj, h.yer, h.surum
     order by max(h.gun) desc, sum(h.adet) desc
     limit 50;
end;
$$;
revoke all on function public.hata_ozeti() from public, anon;
grant execute on function public.hata_ozeti() to authenticated;

create or replace function public.gunluk_temizlik()
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  bugun date := (now() at time zone 'Europe/Istanbul')::date;
begin
  delete from public.anlik_notlar where olusturma < now() - interval '3 days';
  delete from public.ziyaretler where gun < bugun - 7;
  delete from public.yol_istekleri where gun < bugun - 7;
  delete from public.gunluk_sayaclar where gun < bugun - 7;
  delete from public.hata_kayitlari where gun < bugun - 30;
  delete from public.yonetici_denemeleri where zaman < now() - interval '1 day';
  update public.koruma_ayari a
     set yayinda = true, zaman = now()
   where a.tek and not a.yayinda and not a.elle_kapatildi
     and (select count(*) from public.kullanicilar) >= a.otomatik_hesap;
end;
$$;
revoke all on function public.gunluk_temizlik() from public, anon, authenticated;
