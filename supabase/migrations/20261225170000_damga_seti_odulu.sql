-- Damga seti ödülü (Müslüm, 25 Aralık 2026): şehir damga defterinde bir
-- set tamamlanınca bir kez 200 puan. MOLA dostu yerler gelince puanlar
-- orada indirime dönüşür.

alter table public.puan_hareketleri
  drop constraint if exists puan_hareketleri_tur_check;
alter table public.puan_hareketleri
  add constraint puan_hareketleri_tur_check
  check (tur in ('yuruyus', 'ugrama', 'kalkis', 'hizli_kalkis', 'kesif',
                 'aktarim', 'rota_yuruyus', 'katki', 'dogrulama', 'kapak',
                 'damga_seti'));

create or replace function public.puan_ekle(
  p_tur text,
  p_mekan_id text default null,
  p_metre numeric default null,
  p_puan integer default null
)
returns integer
language plpgsql
security definer
set search_path = ''
as $$
declare
  k uuid := auth.uid();
  bugun date := (now() at time zone 'Europe/Istanbul')::date;
  verilen integer := 0;
  metre numeric := null;
  gunluk numeric;
  sayi integer;
  sayi2 integer;
  son timestamptz;
begin
  if k is null then
    raise exception 'Giriş gerekli' using errcode = '42501';
  end if;

  if p_tur = 'yuruyus' then
    if p_metre is null or p_metre <= 0 then
      return public.puan_toplam();
    end if;
    select coalesce(sum(h.metre), 0) into gunluk
      from public.puan_hareketleri h
     where h.kullanici = k and h.gun = bugun and h.tur = 'yuruyus';
    metre := least(p_metre, 5000, greatest(0, 40000 - gunluk));
    verilen := floor(metre / 10);

  elsif p_tur = 'ugrama' then
    if p_mekan_id is null then
      raise exception 'Yer kimliği gerekli' using errcode = '22023';
    end if;
    verilen := 50;

  elsif p_tur = 'kalkis' then
    select count(*), max(h.zaman) into sayi, son
      from public.puan_hareketleri h
     where h.kullanici = k and h.gun = bugun and h.tur = 'kalkis';
    if sayi < 9 and (son is null or now() - son >= interval '20 minutes') then
      verilen := case when p_puan = 150 then 150 else 100 end;
    end if;

  elsif p_tur = 'hizli_kalkis' then
    select count(*) filter (where h.tur = 'kalkis'),
           count(*) filter (where h.tur = 'hizli_kalkis')
      into sayi, sayi2
      from public.puan_hareketleri h
     where h.kullanici = k and h.gun = bugun;
    if sayi2 < sayi then
      verilen := 50;
    end if;

  elsif p_tur = 'kesif' then
    if p_mekan_id is null then
      raise exception 'Yer kimliği gerekli' using errcode = '22023';
    end if;
    select count(*) into sayi
      from public.puan_hareketleri h
     where h.kullanici = k and h.gun = bugun and h.tur = 'kesif';
    if sayi < 10 then
      verilen := 300;
    end if;

  elsif p_tur = 'damga_seti' then
    -- Şehir damga defterinde bir set tamamlanınca: set başına bir kez,
    -- günde en çok 5 set, en az 3 uğraması olan hesaba.
    if p_mekan_id is null or char_length(p_mekan_id) > 60 then
      raise exception 'Set gerekli' using errcode = '22023';
    end if;
    if not exists (select 1 from public.puan_hareketleri h
                    where h.kullanici = k and h.tur = 'damga_seti'
                      and h.mekan_id = p_mekan_id)
       and (select count(*) from public.puan_hareketleri h
             where h.kullanici = k and h.tur = 'ugrama') >= 3
       and (select count(*) from public.puan_hareketleri h
             where h.kullanici = k and h.gun = bugun and h.tur = 'damga_seti') < 5 then
      verilen := 200;
    end if;

  elsif p_tur = 'aktarim' then
    verilen := least(greatest(coalesce(p_puan, 0), 0), 50000);

  else
    raise exception 'Bilinmeyen puan türü: %', p_tur using errcode = '22023';
  end if;

  if verilen > 0 then
    insert into public.puan_hareketleri (kullanici, tur, puan, mekan_id, metre, gun)
    values (k, p_tur, verilen, p_mekan_id, metre, bugun)
    on conflict do nothing;
  end if;

  return public.puan_toplam();
end;
$$;

revoke all on function public.puan_ekle(text, text, numeric, integer) from public, anon;
grant execute on function public.puan_ekle(text, text, numeric, integer) to authenticated;
