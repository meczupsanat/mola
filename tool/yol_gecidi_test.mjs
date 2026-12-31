// Yol geçidinin (supabase/functions/yol) denemesi, ağa çıkmadan:
// node --experimental-strip-types tool/yol_gecidi_test.mjs
import { readFileSync, writeFileSync } from 'node:fs';
let isle; const env={ORS_KEY:'k',SUPABASE_URL:'http://s',SUPABASE_ANON_KEY:'a'};
globalThis.Deno={env:{get:k=>env[k]},serve:f=>{isle=f}};
await import(process.argv[2] ?? new URL('../supabase/functions/yol/index.ts', import.meta.url).href);
const yol=(v)=>({properties:{extras:{waytype:{values:v?[[0,5,7],[5,9,9]]:[[0,9,7]]}}},id:v?'vapur':'kara'});
let plan=[],istek=[];
globalThis.fetch=async(u,o)=>{ if(String(u).includes('rpc')) return new Response('1',{status:200});
  istek.push([String(u),JSON.parse(o.body)]); const p=plan.shift(); if(p==='zaman') throw new DOMException('t','TimeoutError'); return new Response(JSON.stringify({features:p.f??[]}),{status:p.s??200}); };
const cagir=async(profil='foot-walking')=>{istek=[];const r=await isle(new Request('http://x',{method:'POST',headers:{Authorization:'Bearer x'},body:JSON.stringify({profil,coordinates:[[28.7,40.98],[28.97,41.0]],language:'tr'})}));return [r.status,JSON.parse(await r.text())]};
const ol=(ad,ok)=>{console.log(ok?'ok  ':'HATA',ad); if(!ok) process.exitCode=1};
plan=[{f:[yol(true),yol(false)]}]; let [s,j]=await cagir(); ol('karadan yol varsa tek istek',s===200&&istek.length===1&&j.features.length===2&&istek[0][0].startsWith('https://api.heigit.org/openrouteservice/v2/directions/foot-walking')&&!istek[0][1].options&&istek[0][1].elevation===true);
plan=[{f:[yol(true)]},{f:[yol(false)]}]; [s,j]=await cagir(); ol('hepsi vapurluysa vapursuz sorulur',s===200&&istek.length===2&&j.features[0].id==='kara'&&istek[1][1].options.avoid_features[0]==='ferries');
plan=[{f:[yol(true)]},'zaman']; [s,j]=await cagir(); ol('vapursuz zaman aşımında vapurlu kalır',s===200&&j.features[0].id==='vapur');
plan=[{f:[yol(true)]},{s:404}]; [s,j]=await cagir('wheelchair'); ol('vapursuz yol yoksa vapurlu kalır',s===200&&j.features[0].id==='vapur'&&!istek[0][1].alternative_routes);
plan=[{s:410}]; [s,j]=await cagir(); ol('servis hatası 502',s===502);
plan=[{f:[]}]; [s,j]=await cagir(); ol('boş yanıt',s===200&&istek.length===1);
