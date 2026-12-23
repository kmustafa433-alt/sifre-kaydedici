import sys
from PIL import Image, ImageDraw, ImageFilter
out=sys.argv[1]
def grad(S):
    im=Image.new('RGB',(S,S));px=im.load()
    a=(124,92,255);b=(79,140,255);c=(79,209,197)
    for y in range(S):
        for x in range(S):
            t=(x+y)/(2*S-2)
            if t<.55: u=t/.55;col=tuple(int(a[i]+(b[i]-a[i])*u) for i in range(3))
            else: u=(t-.55)/.45;col=tuple(int(b[i]+(c[i]-b[i])*u) for i in range(3))
            px[x,y]=col
    return im
def glyph(S,scale):
    # white lock with 3 dots, centered; scale = fraction of S used
    k=4;W=S*k;im=Image.new('RGBA',(W,W),(0,0,0,0));d=ImageDraw.Draw(im)
    s=W*scale;cx=W/2;cy=W/2
    bw=s*0.78;bh=s*0.56;top=cy-bh*0.18
    sw=s*0.085;r=bw*0.30
    # shackle
    d.arc([cx-r,top-r*1.55,cx+r,top+r*0.45],180,360,fill=(255,255,255,235),width=int(sw))
    d.line([cx-r+sw/2-1,top-r*0.55,cx-r+sw/2-1,top+2],fill=(255,255,255,235),width=int(sw))
    d.line([cx+r-sw/2,top-r*0.55,cx+r-sw/2,top+2],fill=(255,255,255,235),width=int(sw))
    # body
    d.rounded_rectangle([cx-bw/2,top,cx+bw/2,top+bh],radius=s*0.13,fill=(255,255,255,255))
    # dots
    dr=s*0.055;yy=top+bh/2
    for i in (-1,0,1):
        x=cx+i*bw*0.25;d.ellipse([x-dr,yy-dr,x+dr,yy+dr],fill=(92,84,240,255))
    return im.resize((S,S),Image.LANCZOS)
dens={'mdpi':1,'hdpi':1.5,'xhdpi':2,'xxhdpi':3,'xxxhdpi':4}
import os
for n,f in dens.items():
    # legacy 48dp
    S=int(48*f);k=4
    bg=grad(S*k).resize((S,S),Image.LANCZOS).convert('RGBA')
    mask=Image.new('L',(S*k,S*k),0);ImageDraw.Draw(mask).rounded_rectangle([0,0,S*k-1,S*k-1],radius=S*k*0.28,fill=255)
    bg.putalpha(mask.resize((S,S),Image.LANCZOS))
    g=glyph(S,0.62);bg.alpha_composite(g)
    dd=f'{out}/res/mipmap-{n}';os.makedirs(dd,exist_ok=True);bg.save(f'{dd}/ic_launcher.png')
    # adaptive 108dp
    A=int(108*f)
    grad(A).save(f'{dd}/ic_launcher_bg.png')
    glyph(A,0.40).save(f'{dd}/ic_launcher_fg.png')
# preview
big=grad(512).convert('RGBA');m=Image.new('L',(512,512),0);ImageDraw.Draw(m).rounded_rectangle([0,0,511,511],radius=140,fill=255);big.putalpha(m);big.alpha_composite(glyph(512,0.62));big.save('/home/claude/build/icon_preview.png')
