// Yürüyüş ve bisiklet yolu geçidi: uygulama OpenRouteService'e doğrudan değil, buradan
// gider. Anahtar yalnız sunucuda durur (Gemini raporu, 28 Aralık 2026).
// Yalnız oturum açmış (misafir dahil) kullanıcılar, günde sınırlı sayıda
// ve yalnız Türkiye içindeki yollar için çağırabilir.

// Servis Kasım 2026'da bu adrese taşındı; eskisi artık 410 veriyor.
const ORS = "https://api.heigit.org/openrouteservice/v2/directions";
const PROFILLER = new Set([
  "foot-walking",
  "wheelchair",
  // Mapbox'ın bisiklet yolu Üsküdar'dan Ankara'ya bile vapura bindiriyordu
  // (1 Ocak 2027'de ölçüldü); scooter da bu yolu kullanır.
  "cycling-regular",
]);
const GUNLUK_SINIR = 300;
// Edirne'den Hakkâri'ye kuş uçuşu 1600 km; bundan uzağı ülke içinde yoktur.
const EN_COK_METRE = 1700000;
// Seçenekli yol ve vapursuz ikinci deneme yalnız yakın yerler için istenir;
// servis uzun yolda seçenek vermiyor.
const YAKIN_METRE = 40000;
const CORS = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

function metre(a: number[], b: number[]): number {
  const r = (x: number) => (x * Math.PI) / 180;
  const [boy1, en1] = a, [boy2, en2] = b;
  const d1 = r(en2 - en1), d2 = r(boy2 - boy1);
  const h = Math.sin(d1 / 2) ** 2 +
    Math.cos(r(en1)) * Math.cos(r(en2)) * Math.sin(d2 / 2) ** 2;
  return 2 * 6371000 * Math.asin(Math.sqrt(Math.min(1, Math.max(0, h))));
}

function cevap(durum: number, govde: unknown): Response {
  return new Response(JSON.stringify(govde), {
    status: durum,
    headers: { "Content-Type": "application/json", ...CORS },
  });
}

// Boğaz'ın ortası, güneyden kuzeye (enlem, boylam); uygulamadaki
// vapur_hatlari.dart ile aynı.
const BOGAZ = [
  [40.90, 28.95],
  [41.00, 28.995],
  [41.03, 29.012],
  [41.05, 29.040],
  [41.085, 29.060],
  [41.12, 29.075],
  [41.15, 29.060],
  [41.18, 29.085],
  [41.23, 29.130],
];

/// 0 Avrupa, 1 Anadolu, 2 Adalar. Yalnız yakın yollar için sorulur.
function kara([boy, en]: number[]): number {
  if (en > 40.84 && en < 40.917 && boy > 29.036 && boy < 29.16) return 2;
  for (let i = 1; i < BOGAZ.length; i++) {
    const [e1, b1] = BOGAZ[i - 1], [e2, b2] = BOGAZ[i];
    if (en >= e1 && en <= e2) {
      return boy > b1 + (b2 - b1) * (en - e1) / (e2 - e1) ? 1 : 0;
    }
  }
  return 1;
}

/// Yanıttaki bütün yollar vapura biniyor mu? (waytype 9)
function hepsiVapurlu(metin: string): boolean {
  try {
    const yollar = JSON.parse(metin).features;
    return Array.isArray(yollar) && yollar.length > 0 &&
      yollar.every((y) =>
        (y?.properties?.extras?.waytype?.values ?? []).some(
          (v: number[]) => v[2] === 9,
        )
      );
  } catch {
    return false;
  }
}

Deno.serve(async (istek: Request) => {
  if (istek.method === "OPTIONS") return new Response("ok", { headers: CORS });
  if (istek.method !== "POST") return cevap(405, { hata: "yalnız POST" });
  const anahtar = Deno.env.get("ORS_KEY");
  if (!anahtar) return cevap(503, { hata: "yol servisi kurulmadı" });
  const yetki = istek.headers.get("Authorization") ?? "";
  let govde: Record<string, unknown>;
  try {
    govde = await istek.json();
  } catch {
    return cevap(400, { hata: "gövde okunamadı" });
  }
  const profil = String(govde.profil ?? "");
  const noktalar = govde.coordinates;
  if (!PROFILLER.has(profil)) return cevap(400, { hata: "profil" });
  if (
    !Array.isArray(noktalar) || noktalar.length !== 2 ||
    !noktalar.every((n) =>
      Array.isArray(n) && n.length === 2 &&
      n.every((x) => typeof x === "number" && Number.isFinite(x)) &&
      n[0] >= -180 && n[0] <= 180 && n[1] >= -90 && n[1] <= 90
    )
  ) {
    return cevap(400, { hata: "noktalar" });
  }
  // MOLA yalnız Türkiye'de çalışır; küresel rota kotası sömürülmesin.
  if (
    !noktalar.every(([boy, en]) =>
      en >= 35.0 && en <= 43.0 && boy >= 25.0 && boy <= 46.0
    )
  ) {
    return cevap(400, { hata: "bölge dışı" });
  }
  const uzaklik = metre(noktalar[0], noktalar[1]);
  const yakin = uzaklik <= YAKIN_METRE;
  const vapursuzIstendi = govde.vapursuz === true;
  if (uzaklik > EN_COK_METRE) {
    return cevap(400, { hata: "çok uzak" });
  }
  // Günlük sayaç kullanıcının kendi oturumuyla sayılır.
  let sayac: Response;
  try {
    sayac = await fetch(
      `${Deno.env.get("SUPABASE_URL")}/rest/v1/rpc/yol_istegi_say`,
      {
        method: "POST",
        headers: {
          apikey: Deno.env.get("SUPABASE_ANON_KEY") ?? "",
          Authorization: yetki,
          "Content-Type": "application/json",
        },
        body: "{}",
        signal: AbortSignal.timeout(12_000),
      },
    );
  } catch {
    return cevap(502, { hata: "yol servisi yanıt vermedi" });
  }
  if (!sayac.ok) return cevap(401, { hata: "oturum" });
  const sayi = Number(await sayac.json());
  if (!(sayi <= GUNLUK_SINIR)) return cevap(429, { hata: "günlük sınır" });
  const dil = govde.language === "tr" ? "tr" : "en";
  const sor = (vapursuz: boolean, sure: number): Promise<Response> =>
    fetch(`${ORS}/${profil}/geojson`, {
      method: "POST",
      headers: { Authorization: anahtar, "Content-Type": "application/json" },
      body: JSON.stringify({
        coordinates: noktalar,
        extra_info: ["waytype", "surface"],
        // Yokuş, yolun kendi yüksekliğinden hesaplanır.
        elevation: true,
        instructions: true,
        language: dil,
        ...(yakin && profil !== "wheelchair"
          ? { alternative_routes: { target_count: 3 } }
          : {}),
        ...(vapursuz ? { options: { avoid_features: ["ferries"] } } : {}),
      }),
      signal: AbortSignal.timeout(sure),
    });
  let ors: Response;
  try {
    ors = await sor(vapursuzIstendi, yakin ? 12_000 : 20_000);
  } catch {
    return cevap(502, { hata: "yol servisi yanıt vermedi" });
  }
  if (!ors.ok) {
    // Servis taşınır ya da anahtar düşerse uygulama sessizce Mapbox'a
    // geçiyor; neden günlükte görünsün.
    console.error("ORS", ors.status);
    return cevap(ors.status === 429 ? 429 : 502, { hata: "yol bulunamadı" });
  }
  let metin = await ors.text();
  // Karadan yol varsa o verilir. Karşı yakaya ve Adalar'a böyle yol yoktur:
  // servis 5 saniye boşuna arıyordu (2 Ocak 2027), orada hiç sorulmaz.
  const ayniKara = kara(noktalar[0]) === kara(noktalar[1]);
  if (yakin && ayniKara && !vapursuzIstendi && hepsiVapurlu(metin)) {
    try {
      const kara = await sor(true, 5_000);
      if (kara.ok) metin = await kara.text();
    } catch { /* vapurlu yol kalır */ }
  }
  return new Response(metin, {
    status: 200,
    headers: { "Content-Type": "application/json", ...CORS },
  });
});
