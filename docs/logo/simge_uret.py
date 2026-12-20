import cairosvg,io
from PIL import Image
NAVY='#13233F'; GOLD='#C9A24B'; EMER='#10B981'
R='/home/claude/mola/android/app/src/main/res'
DEFS='''<defs>
<linearGradient id="altin" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#F0D08A"/><stop offset="0.5" stop-color="#C9A24B"/><stop offset="1" stop-color="#9A7430"/></linearGradient>
<linearGradient id="altinY" x1="0" y1="0" x2="1" y2="0"><stop offset="0" stop-color="#9A7430"/><stop offset="0.55" stop-color="#E6C27A"/><stop offset="1" stop-color="#B8903F"/></linearGradient>
<radialGradient id="zem" cx="50%" cy="40%" r="70%"><stop offset="0" stop-color="#173A40"/><stop offset="1" stop-color="#0F1E36"/></radialGradient>
</defs>'''
def pin(cx,cy,s):
    return f'''<g transform="translate({cx+9},{cy+12}) scale({s})" opacity="0.5"><path d="M0 440 C -102 295, -230 170, -230 0 A 230 230 0 1 1 230 0 C 230 170, 102 295, 0 440 Z" fill="#050C18"/></g>
<g transform="translate({cx},{cy}) scale({s})">
<path d="M0 440 C -102 295, -230 170, -230 0 A 230 230 0 1 1 230 0 C 230 170, 102 295, 0 440 Z" fill="url(#altin)"/>
<circle cx="0" cy="0" r="140" fill="{NAVY}"/>
<rect x="-65" y="-68" width="46" height="136" rx="23" fill="{EMER}"/><rect x="19" y="-68" width="46" height="136" rx="23" fill="{EMER}"/></g>'''
d="M190 860 Q 300 720 420 790 Q 530 850 560 700"
cizim=DEFS+f'<path d="{d}" transform="translate(7,9)" fill="none" stroke="#050C18" stroke-opacity="0.5" stroke-width="50" stroke-linecap="round"/><path d="{d}" fill="none" stroke="url(#altinY)" stroke-width="50" stroke-linecap="round" stroke-linejoin="round"/><path d="{d}" fill="none" stroke="{NAVY}" stroke-width="9" stroke-dasharray="26 32" stroke-linecap="round"/>'+pin(560,350,0.74)
# çizimin sınırları yaklaşık x 165-730, y 130-885 → merkez (447,507)
def tam(boy):
    v=f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024"><rect width="1024" height="1024" rx="224" fill="url(#zem)"/>{cizim}</svg>'
    return cairosvg.svg2png(bytestring=v.encode(),output_width=boy,output_height=boy)
def on(boy):
    # 108 birimlik tuval; güvenli alan 66 birim. Çizim 755 yüksekliğinde → 0.58 tuvale sığdır
    s=1024*0.58/755
    tx=512-447*s; ty=512-507*s
    v=f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024"><g transform="translate({tx},{ty}) scale({s})">{cizim}</g></svg>'
    return cairosvg.svg2png(bytestring=v.encode(),output_width=boy,output_height=boy)
for dpi,(a,b) in {'mdpi':(48,108),'hdpi':(72,162),'xhdpi':(96,216),'xxhdpi':(144,324),'xxxhdpi':(192,432)}.items():
    open(f'{R}/mipmap-{dpi}/ic_launcher.png','wb').write(tam(a))
    open(f'{R}/mipmap-{dpi}/ic_launcher_foreground.png','wb').write(on(b))
open('/home/claude/logo/simge-512.png','wb').write(tam(512))
# önizleme: yuvarlak maske ile adaptive
fg=Image.open(io.BytesIO(on(432))).convert('RGBA'); bg=Image.new('RGBA',(432,432),NAVY)
bg.alpha_composite(fg); m=Image.new('L',(432,432),0)
from PIL import ImageDraw; ImageDraw.Draw(m).ellipse((54,54,378,378),fill=255)
out=Image.new('RGBA',(432,432),(242,234,219,255)); out.paste(bg,(0,0),m); out.save('/home/claude/logo/adaptive-onizleme.png')
print('ok')
