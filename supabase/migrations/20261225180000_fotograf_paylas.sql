-- Yer sayfasında "Fotoğraf paylaş" (Müslüm, 25 Aralık 2026): fotoğraf
-- oylamasının (Ayın kapağı) beslenmesi için yalnız fotoğraf gönderen
-- bildirim türü. Fotoğraflar yine Onay ekranında onaylanınca görünür.

alter table public.geri_bildirimler
  drop constraint if exists geri_bildirimler_tur_check;
alter table public.geri_bildirimler
  add constraint geri_bildirimler_tur_check
  check (tur in ('eksikYer', 'bilgiYanlis', 'kulturelDegil', 'fotograf'));
