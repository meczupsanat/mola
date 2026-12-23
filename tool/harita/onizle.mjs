// MOLA harita stilinin önizleme resimleri: stil dosyalarını doğrular,
// MapLibre ile başsız tarayıcıda çizer ve PNG olarak kaydeder.
// Kullanım: node tool/harita/onizle.mjs <stil-klasörü> <çıktı-klasörü>
import { chromium } from 'playwright';
import { createServer } from 'node:http';
import { readFileSync, writeFileSync, mkdirSync, readdirSync } from 'node:fs';
import { join, resolve } from 'node:path';
import { validateStyleMin } from '@maplibre/maplibre-gl-style-spec';

const [stilKlasoru, cikti] = process.argv.slice(2);
mkdirSync(cikti, { recursive: true });

const rapor = [];
for (const ad of readdirSync(stilKlasoru).filter((d) => d.endsWith('.json'))) {
  const hatalar = validateStyleMin(JSON.parse(readFileSync(join(stilKlasoru, ad), 'utf8')));
  rapor.push(`${ad}: ${hatalar.length ? hatalar.map((h) => h.message).join(' | ') : 'geçerli'}`);
}
writeFileSync(join(cikti, 'dogrulama.txt'), rapor.join('\n') + '\n');
console.log(rapor.join('\n'));

const maplibre = resolve('node_modules/maplibre-gl/dist');
const sunucu = createServer((istek, yanit) => {
  const yol = decodeURIComponent(istek.url.split('?')[0]);
  try {
    if (yol === '/') {
      yanit.setHeader('content-type', 'text/html; charset=utf-8');
      yanit.end(`<!doctype html><html><head>
<link rel="stylesheet" href="/ml/maplibre-gl.css">
<style>html,body,#h{margin:0;width:100%;height:100%}</style></head>
<body><div id="h"></div><script src="/ml/maplibre-gl.js"></script></body></html>`);
    } else if (yol.startsWith('/ml/')) {
      yanit.setHeader('content-type', yol.endsWith('.css') ? 'text/css' : 'text/javascript');
      yanit.end(readFileSync(join(maplibre, yol.slice(4))));
    } else if (yol.startsWith('/stil/')) {
      yanit.setHeader('content-type', 'application/json');
      yanit.end(readFileSync(join(stilKlasoru, yol.slice(6))));
    } else {
      yanit.statusCode = 404;
      yanit.end();
    }
  } catch {
    yanit.statusCode = 404;
    yanit.end();
  }
});
await new Promise((r) => sunucu.listen(8765, r));

const yerler = [
  { ad: 'sultanahmet', merkez: [28.9790, 41.0075], yakinlik: 16, egim: 55, yon: -20 },
  { ad: 'gaziantep-kale', merkez: [37.3832, 37.0660], yakinlik: 16, egim: 55, yon: 15 },
  { ad: 'istanbul-genel', merkez: [28.98, 41.03], yakinlik: 12, egim: 0, yon: 0 },
];
const tarayici = await chromium.launch({
  args: ['--use-gl=angle', '--use-angle=swiftshader', '--enable-unsafe-swiftshader', '--ignore-gpu-blocklist'],
});
const sayfa = await tarayici.newPage({ viewport: { width: 540, height: 960 }, deviceScaleFactor: 2 });
sayfa.on('console', (m) => console.log('tarayıcı:', m.text()));
await sayfa.goto('http://localhost:8765/');
for (const isik of ['gece', 'gunduz', 'aksam', 'safak']) {
  for (const y of yerler) {
    if (y.ad === 'istanbul-genel' && isik !== 'gece' && isik !== 'gunduz') continue;
    const tamam = await sayfa.evaluate(async ({ isik, y }) => {
      if (window.harita) window.harita.remove();
      const h = new maplibregl.Map({
        container: 'h',
        style: `/stil/mola_${isik}.json`,
        center: y.merkez,
        zoom: y.yakinlik,
        pitch: y.egim,
        bearing: y.yon,
        attributionControl: { compact: false },
        canvasContextAttributes: { preserveDrawingBuffer: true },
      });
      window.harita = h;
      return await new Promise((cevap) => {
        const zaman = setTimeout(() => cevap('zaman aşımı'), 45000);
        h.once('idle', () => { clearTimeout(zaman); cevap('tamam'); });
        h.on('error', (e) => console.log('hata: ' + (e.error && e.error.message)));
      });
    }, { isik, y });
    await sayfa.waitForTimeout(800);
    await sayfa.screenshot({ path: join(cikti, `${y.ad}_${isik}.png`) });
    console.log(`${y.ad} ${isik}: ${tamam}`);
  }
}
await tarayici.close();
sunucu.close();
