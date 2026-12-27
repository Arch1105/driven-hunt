"""Cuts the duck flighting, water and extra gun sounds. Run from the folder holding raw/ and wf/
(the downloaded recordings); adds to audio/ without touching what build_audio.py made."""
import os
import time;START=time.time()-1
here=os.path.dirname(os.path.abspath(__file__))
src=open(os.path.join(here,'build_audio.py'),encoding='utf8').read().split('# birds')[0]
exec('\n'.join(l for l in src.splitlines() if 'os.remove' not in l))
def W(n):
    x,sr=sf.read(glob.glob(f'wf/{n}.*')[0],always_2d=True);x=x.mean(1,keepdims=True)
    if sr!=SR:g=gcd(sr,SR);x=resample_poly(x,SR//g,sr//g,axis=0)
    return x
def speed(x,f):
    n=int(len(x)/f);return np.interp(np.arange(n)*f,np.arange(len(x)),x[:,0])[:,None]
nz=lambda x:x/abs(x).max()
def lay(a,b,g):
    n=min(len(a),len(b));return nz(a[:n])+nz(b[:n])*g
def calls(kind,n,parts,hp,lp=0,rms=-17):
    x=W(n)
    for i,(a,b) in enumerate(parts):save(f'call_{kind}_{calls.c.get(kind,0)+1}',cut(x,a,b,hp=hp,lp=lp,fi=.02,fo=.08),rms);calls.c[kind]=calls.c.get(kind,0)+1
calls.c={}
calls('mallard','mallard_2',[(2.0,3.65),(4.65,7.2)],350);calls('mallard','mallard_4',[(.7,2.9)],600)
save('call_mallard_4',cut(L('redducks'),7.45,9.7,hp=600,fi=.02,fo=.08),-17)
calls('teal','teal_14',[(.18,1.25),(1.35,2.65),(.85,2.65)],1700,7900,-18)
calls('wigeon','wigeon_16',[(1.82,2.45),(3.5,4.45),(12.05,12.65)],1000,0,-16);calls('wigeon','wigeon_13',[(.8,3.7)],900)
calls('pintail','pintail_1',[(8.85,9.65),(12.15,12.95)],1900,5300,-18)
calls('gadwall','gadwall_7',[(5.45,7.2),(5.5,6.2)],1300,3000,-17)
calls('shoveler','shoveler_4',[(.68,1.55),(1.2,2.98)],500,0,-17)
calls('tufted','tufted_9',[(.98,1.75)],500,0,-17);calls('tufted','tufted_6',[(.75,1.35),(5.6,6.15)],500,0,-17)
calls('greylag','greylag_1',[(1.27,1.95),(3.0,3.75),(5.05,5.8)],600,0,-15);calls('greylag','greylag_5',[(5.55,8.9)],700,0,-15)
calls('pinkfoot','pinkfoot_6',[(2.45,3.6),(5.45,6.7)],800,6800,-16);calls('pinkfoot','pinkfoot_4',[(17.9,20.3),(21.4,23.7)],700,6500,-15)
calls('canada','canada_16',[(1.15,2.5),(2.85,4.5),(4.95,6.75)],350,5600,-14)
calls('whitefront','whitefront_10',[(5.15,6.6),(8.4,9.9),(14.0,16.0)],900,0,-16);calls('whitefront','whitefront_1',[(1.3,4.25)],500,0,-16)
# wings: a real mallard's whistling wings and a goldeneye's, over the soft beat of a bird flying close by
whist=cut(W('wing_10'),5.05,7.6,hp=3300,lp=7000);beat=cut(L('flapfol'),4.3,7.2,hp=140,lp=5000)
def duck(kind,f,w,g=1):save('wings_'+kind,loop(speed(lay(beat,whist,w),f)),-17)
duck('mallard',1.0,.9);duck('teal',1.28,.55);duck('wigeon',1.1,.75);duck('pintail',1.05,.6);duck('gadwall',.96,.7);duck('shoveler',.88,.5);duck('tufted',1.2,.95)
save('wings_goldeneye',loop(lay(cut(W('goldeneye_7'),5.7,8.7,hp=1100,lp=5600),cut(L('flapfol'),4.3,7.3,hp=140,lp=3500),.35)),-15)
big=cut(L('rwings'),12.9,16.4,hp=90,lp=3500)
for k,f in [('greylag',.56),('pinkfoot',.64),('canada',.5),('whitefront',.62)]:save('wings_'+k,loop(speed(big,f)),-17)
# off the water, onto the water
sp=[cut(L('splash1'),a,b,hp=80,fi=.002,fo=.3) for a,b in [(.41,1.6),(2.11,3.3),(3.82,4.85)]]
run=cut(L('splash2'),5.3,6.9,hp=150,fo=.3)
def after(a,b,g,at):
    n=max(len(a),len(b)+int(at*SR));y=np.zeros((n,1));y[:len(a)]+=a;i=int(at*SR);y[i:i+len(b)]+=b*g;return y
fl=nz(cut(L('flapmed'),8.3,10,hp=120,fo=.3))
save('lift_duck_1',after(nz(sp[0]),fl,.9,.08),-16);save('lift_duck_2',after(nz(sp[2]),nz(cut(L('flapmed'),3.25,5.05,hp=120,fo=.3)),.9,.08),-16)
save('lift_goose_1',after(nz(run),speed(fl,.7),.9,.1),-15);save('lift_goose_2',after(nz(sp[1]),speed(fl,.62),1,.1),-15)
for i in range(3):save(f'land_duck_{i+1}',after(nz(sp[i])*.8,nz(run)[:int(.9*SR)],.35,.25),-19)
save('land_goose_1',cut(L('splash5'),4.62,6.4,hp=60,fi=.002,fo=.5),-16);save('land_goose_2',cut(L('splash5'),1.03,3.0,hp=60,fi=.002,fo=.6),-16)
save('drop_water_1',cut(L('splash5'),1.03,2.6,hp=50,fi=.001,fo=.5),-13);save('drop_water_2',cut(L('splash5'),4.62,6.2,hp=50,fi=.001,fo=.5),-13);save('drop_water_3',cut(L('splash1'),2.11,3.3,hp=50,fi=.001,fo=.4),-13)
save('dog_swim',loop(cut(L('splash2'),5.3,12.9,hp=120),.4),-19)
save('lapping',loop(cut(L('lap1'),1,42,hp=70),1.5),-22)
# the water at dusk
save('dusk_curlew_1',cut(W('curlew_1'),2.0,2.85,hp=900,fo=.1),-18);save('dusk_curlew_2',cut(W('curlew_1'),9.2,10.0,hp=900,fo=.1),-18);save('dusk_curlew_3',cut(W('curlew_3'),3.25,5.15,hp=1000,fo=.2),-18)
save('dusk_owl_1',cut(W('owl_5'),5.1,6.95,hp=500,lp=1700,fo=.3),-18);save('dusk_owl_2',cut(W('owl_5'),.2,1.05,hp=500,lp=1700,fo=.2),-18);save('dusk_owl_3',cut(W('owl_1'),.95,1.95,hp=500,lp=4000,fo=.2),-18)
save('dusk_coot_1',cut(W('coot_2'),2.95,3.45,hp=1200,fo=.1),-18);save('dusk_coot_2',cut(W('coot_4'),.93,1.65,hp=700,fo=.1),-18);save('dusk_coot_3',cut(W('moorhen_2'),2.77,3.05,hp=700,fo=.08),-18)
# guns
echo=nz(cut(L('shotfire'),.12,2.6,lp=2500,fi=.02,fo=.5))
for i,(a,b) in enumerate([(.71,2.3),(6.11,6.88),(9.15,10.15)]):save(f'semi_{i+1}',after(nz(cut(L('targetside'),a,b,hp=30,fi=.001,fo=.25)),echo,.4,.05),-13)
save('tenbore_1',cut(L('shot02'),0,2.4,hp=25,fi=.001,fo=.8),-12)
save('auto_cycle',cut(L('shotreal'),1.85,2.12,hp=300,fo=.05),pk=.45)
save('pump_1',cut(L('shotreal'),1.83,2.4,hp=150,fo=.05),pk=.6);save('pump_2',cut(L('shotreal'),8.48,9.2,hp=150,fo=.05),pk=.6)
save('bolt_close',cut(L('cock'),2.3,2.85,hp=200,fo=.05),pk=.7)
new=[f for f in sorted(glob.glob(OUT+'*.ogg')) if os.path.getmtime(f)>START]
print(len(new),'made')
for f in new:
    x,_=sf.read(f,always_2d=True);d=np.abs(np.diff(x[:,0])).max()
    print('%-22s %.2fs peak %.2f rms %.0f%s'%(os.path.basename(f),len(x)/SR,abs(x).max(),20*np.log10(np.sqrt((x**2).mean())+1e-9),'  BAD' if abs(x).max()<.05 or len(x)<800 or not np.isfinite(x).all() else ''))
