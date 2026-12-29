// Yürüyüş yolu geçidi: uygulama OpenRouteService'e doğrudan değil, buradan
// gider. Anahtar yalnız sunucuda durur (Gemini raporu, 28 Aralık 2026).
// Yalnız oturum açmış (misafir dahil) kullanıcılar, günde sınırlı sayıda
// ve yalnız kısa yürüyüş yolları için çağırabilir.

const ORS = "https://api.openrouteservice.org/v2/directions";
const PROFILLER = new Set(["foot-walking", "wheelchair"]);
const GUNLUK_SINIR = 300;
// İki nokta arası en çok 40 km (uygulama 8 km'den uzununu zaten istemez).
const EN_COK_METRE = 40000;

function metre(a: number[], b: number[]): number {
  const r = (x: number) => (x * Math.PI) / 180;
  const [boy1, en1] = a, [boy2, en2] = b;
  const d1 = r(en2 - en1), d2 = r(boy2 - boy1);
  const h = Math.sin(d1 / 2) ** 2 +
    Math.cos(r(en1)) * Math.cos(r(en2)) * Math.sin(d2 / 2) ** 2;
  return 2 * 6371000 * Math.asin(Math.sqrt(h));
}

function cevap(durum: number, govde: unknown): Response {
  return new Response(JSON.stringify(govde), {
    status: durum,
    headers: { "Content-Type": "application/json" },
  });
}

Deno.serve(async (istek: Request) => {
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
      n.every((x) => typeof x === "number" && Number.isFinite(x))
    )
  ) {
    return cevap(400, { hata: "noktalar" });
  }
  if (metre(noktalar[0], noktalar[1]) > EN_COK_METRE) {
    return cevap(400, { hata: "çok uzak" });
  }
  // Günlük sayaç kullanıcının kendi oturumuyla sayılır.
  const sayac = await fetch(
    `${Deno.env.get("SUPABASE_URL")}/rest/v1/rpc/yol_istegi_say`,
    {
      method: "POST",
      headers: {
        apikey: Deno.env.get("SUPABASE_ANON_KEY") ?? "",
        Authorization: yetki,
        "Content-Type": "application/json",
      },
      body: "{}",
    },
  );
  if (!sayac.ok) return cevap(401, { hata: "oturum" });
  const sayi = Number(await sayac.json());
  if (!(sayi <= GUNLUK_SINIR)) return cevap(429, { hata: "günlük sınır" });
  const dil = govde.language === "tr" ? "tr" : "en";
  const ors = await fetch(`${ORS}/${profil}/geojson`, {
    method: "POST",
    headers: { Authorization: anahtar, "Content-Type": "application/json" },
    body: JSON.stringify({
      coordinates: noktalar,
      extra_info: ["waytype", "surface"],
      instructions: true,
      language: dil,
      ...(profil === "foot-walking"
        ? { alternative_routes: { target_count: 3 } }
        : {}),
    }),
  });
  return new Response(await ors.text(), {
    status: ors.status,
    headers: { "Content-Type": "application/json" },
  });
});
