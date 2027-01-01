# MOLA sunucusu (Supabase)

21 Aralık 2026'da kuruldu. Müslüm Supabase'te ücretsiz planla, GitHub
hesabıyla bir proje açtı.

## Ne yapıyor

- **Misafir hesap:** Uygulama ilk açılışta e-posta istemeden telefona bağlı
  bir hesap açar. Uygulama sunucusuz da eskisi gibi çalışır.
- **Puanlar sunucuda:** Telefonda kazanılan her puan sunucuya gider; kaç
  puan verileceğine sunucu karar verir (`supabase/migrations/`). Günlük
  sınırlar: yürüyüş 40 km, kalkış 9 kez (arada 20 dk), keşif 10 yer; uğrama
  her yer için bir kez.
- **Eski puanlar:** İlk bağlantıda telefonda biriken toplam bir kez
  aktarılır (en çok 50.000).
- **İnternet yoksa:** Puanlar sırada bekler, bağlantı gelince gider.

## Gizli değerler (GitHub > Settings > Secrets and variables > Actions)

| Ad | Nereden |
| --- | --- |
| `SUPABASE_PROJECT_ID` | Gizli değil; iş akışlarında `rsdgnraigiamxnkqpeqc` olarak yazılı (Mola projesi, Avrupa). Secret eklenirse o kullanılır. |
| `SUPABASE_DB_PASSWORD` | Proje açılırken belirlenen veritabanı şifresi (unutulduysa Database > Settings > Reset database password) |
| `SUPABASE_ACCESS_TOKEN` | supabase.com/dashboard/account/tokens > Generate new token |
| `ORS_KEY` | OpenRouteService API anahtarı; yürüyüş, bisiklet, scooter ve basamaksız yol geçidi (`supabase/functions/yol`) için sunucu sırrı olarak yazılır, uygulamanın içine girmez. |
| `YONETICI_KODU` | Yönetici onay ekranı kodu; sunucu yalnız şifrelenmiş özetini saklar. |

Bu ayarlarla `Sunucu (Supabase)` işi (`.github/workflows/supabase.yml`) tabloları kurar, misafir girişini açar, yönetici kodunu günceller ve `yol` Edge Function'ını yayınlar. Uygulama derlemesi sunucu adresini ve herkese açık anahtarı kendisi alır.

**Canlı durum (30 Aralık 2026):** `20261229200000_guvenlik_ve_storage_rls.sql` migrasyonu, Storage RLS ve yükleme kotaları, `iceriklerimi_kaldir()` (KVKK m.11), yönetici kodu ve `yol` Edge Function canlı Supabase projesinde kurulu ve aktiftir (`a6a5254`, `Sunucu (Supabase)` iş akışı yeşil).

## Bekleyenler

- **E-postayla giriş:** Ücretsiz planda 3 Haziran 2026'dan sonra açılan
  projelerin e-posta şablonları değiştirilemiyor
  ([Supabase](https://supabase.com/docs/guides/auth/auth-email-templates)),
  bu yüzden e-postaya kod gönderilemiyor, yalnız bağlantı gidiyor. Seçenekler:
  bağlantıyla giriş (uygulamaya geri dönen bağlantı ayarı gerekir), Google
  ile giriş (Google Cloud'da bir ayar gerekir) ya da kendi e-posta sunucusu.
- **Puan ekranı:** Sunucudaki toplam henüz ekranda gösterilmiyor.
- **Misafir hesap kötüye kullanımı:** Supabase misafir girişte CAPTCHA
  öneriyor; yayından önce eklenmeli.
