"""Cuts the sound of each place, the wildlife around it, the rifles and the rabbits. Run from the folder holding
raw/, wf/, w3/ and ap/ (the downloaded recordings); adds to audio/ without touching what the other two scripts made."""
import os,time;START=time.time()-1
here=os.path.dirname(os.path.abspath(__file__))
src=open(os.path.join(here,'build_audio.py'),encoding='utf8').read().split('# birds')[0]
exec('\n'.join(l for l in src.splitlines() if 'os.remove' not in l))
from concurrent.futures import ThreadPoolExecutor
nz=lambda x:x/(abs(x).max()+1e-9)
def R(folder,n,a=0,b=None,st=False):
    p=[f for f in glob.glob(f'{folder}/{n}.*') if not f.endswith('.json')][0];sr=sf.info(p).samplerate
    x,_=sf.read(p,start=int(a*sr),frames=int((b-a)*sr) if b else -1,always_2d=True)
    if not st:x=x.mean(1,keepdims=True)
    elif x.shape[1]==1:x=np.repeat(x,2,1)
    if sr!=SR:g=gcd(sr,SR);x=resample_poly(x,SR//g,sr//g,axis=0)
    return x
def speed(x,f):
    n=int(len(x)/f);return np.interp(np.arange(n)*f,np.arange(len(x)),x[:,0])[:,None]
def after(a,b,g,at):
    n=max(len(a),len(b)+int(at*SR));y=np.zeros((n,1));y[:len(a)]+=a;i=int(at*SR);y[i:i+len(b)]+=b*g;return y
def level(x,db):
    # by the usual loudness, so one loud moment does not pull the rest down, then soften what sticks out
    w=SR//5;m=np.sqrt(np.median((x[:len(x)//w*w].mean(1).reshape(-1,w)**2).mean(1)))+1e-9
    x=x/m;x=np.where(abs(x)>5,np.sign(x)*(5+3*np.tanh((abs(x)-5)/3)),x);return x*10**(db/20)
def bed(name,*layers,db=-28):
    # each layer: folder, file, start, end, level, high pass, low pass. Short ones repeat under the longest.
    P=[]
    for d,n,a,b,g,hp,lp in layers:P.append(level(loop(cut(R(d,n,a,b,True),hp=hp,lp=lp),3),g))
    n=max(map(len,P));y=sum(np.resize(p,(n,2)) if len(p)==n else np.tile(p,(n//len(p)+1,1))[:n] for p in P)
    if any(len(p)!=n for p in P):y=loop(y,3)
    m=np.sqrt((y**2).mean());y=y*10**(db/20)/m;y=np.clip(y,-.95,.95)
    with sf.SoundFile(OUT+name+'.ogg','w',SR,2,format='OGG',subtype='VORBIS') as f:
        for i in range(0,len(y),SR):f.write(y[i:i+SR])
BEDS=[
 # water at night
 ('night_pond',('ap','owlduck',26,112,0,140,0),('ap','fen',62,128,-3,150,0)),
 ('night_reservoir',('ap','mull',26,94,0,110,0),('ap','waves',72,104,-6,200,0),('ap','storm',100,180,-3,90,0)),
 ('night_lake',('ap','roost',345,440,-1,90,0),('ap','storm',280,370,1,80,0)),
 # pheasant drives in winter
 ('wood',('ap','fenjan',1,57,0,120,0),('ap','woodjan',2,116,-2,110,0)),
 ('carr',('ap','drip',4,215,3,300,0),('ap','fenjan',300,345,-4,110,0)),
 ('oaks',('ap','oakleaf',2,98,0,90,0),('ap','woodjan',2,116,-6,110,0)),
 ('hedge',('ap','hedge',2,84,-1,220,0),('ap','sparrow',330,455,-9,900,0),('ap','heather',55,140,0,150,0)),
 ('valley',('ap','strooks',4,130,0,90,0),('ap','storm',200,290,-1,90,0)),
 # rabbits on a summer evening
 ('hill',('ap','sheepgraze',4,205,0,100,0),('ap','gate',50,95,-3,250,0)),
 ('barley',('ap','quail',2,96,0,250,0),('ap','oakleaf',90,148,0,700,7000),('ap','lark',2,80,-9,900,0)),
 ('edge',('ap','valley',150,268,-2,300,0),('ap','bbdusk',150,200,-5,250,0)),
 ('dunes',('ap','dunes',12,95,0,60,0),('ap','heather',55,140,-9,400,0))]
W=lambda n,a,b:R('w3',n,a,b)
def spot(kind,*parts,hp=500,lp=0,rms=-19):
    for i,(n,a,b) in enumerate(parts):save(f'life_{kind}_{i+1}',cut(W(n,max(0,a-.05),b+.1),hp=hp,lp=lp,fi=.04,fo=.12),rms)
def spots():
    spot('robin',('robin_3',11.0,12.7),('robin_4',13.45,15.6),('robin_4',50.7,53.95),('robin_3',2.6,5.6),hp=1500)
    spot('gtit',('gtit_4',16,18),('gtit_3',7.7,8.9),('gtit_2',17.7,18.8),hp=2000)
    spot('wren',('wren_4',22.25,26.55),('wren_3',16.5,18.3),('wren_3',38.55,42.2),hp=2000)
    spot('jay',('jay_3',2.45,3.55),('jay_3',4.1,5.2),('jay_4',.9,2.1),hp=700)
    spot('woodpecker',('gswood_1',45.3,46.1),('gswood_1',61.65,62.5),('gswood_2',21.7,22.6),hp=700)
    spot('nuthatch',('nuthatch_6',.25,1.95),('nuthatch_3',7.6,8.7),hp=1300)
    spot('buzzard',('buzzard_6',1.45,2.25),hp=1300,lp=5500);spot('kite',('kite_4',.45,2.55),('kite_3',2.7,4.65),hp=1500,lp=6000)
    spot('raven',('raven_2',4.45,7.15),('raven_2',1.55,4.05),hp=400);spot('fieldfare',('fieldfare_1',1.25,1.9),hp=1200)
    spot('redwing',('redwing_5',2.35,3.4),('redwing_1',1.0,1.6),hp=3000);spot('blackbird',('blackbird_6',.95,2.95),('blackbird_3',5.95,7.45),('blackbird_3',1.0,2.7),hp=1300)
    spot('yellowhammer',('yhammer_3',31.2,32.6),('yhammer_3',2.95,4.25),hp=2500);spot('skylark',('skylark_5',21.05,25.35),('skylark_5',14.0,21.2),hp=1700)
    spot('pipit',('mpipit_4',21.15,22.0),hp=2500);spot('goldcrest',('goldcrest_3',21.3,22.55),('goldcrest_4',10.8,11.95),hp=4500)
    spot('barnowl',('barnowl_5',2.5,4.0),hp=900);spot('littleowl',('littleowl_6',29.1,29.75),('littleowl_3',3.95,4.6),('littleowl_3',8.3,9.0),hp=700)
    spot('fox',('fox_4',.15,1.65),('fox_4',2.05,3.45),('fox_1',2.4,3.65),hp=450);spot('lapwing',('lapwing_4',15.0,17.2),('lapwing_4',28.1,29.85),hp=1800)
    spot('redshank',('redshank_6',5.8,6.45),('redshank_4',4.3,6.5),hp=1300);spot('plover',('gplover_4',2.4,3.5),hp=1300)
    spot('oystercatcher',('oyster_5',8.2,11.4),('oyster_6',7.8,10.9),hp=1300,lp=7500);spot('waterrail',('waterrail_6',2.95,6.05),hp=1200,lp=6000)
    spot('snipe',('snipe_4',37.05,37.8),('snipe_4',37.9,38.6),hp=1700);spot('heron',('heron_5',.6,1.35),hp=700)
    spot('cornbunting',('cbunting_6',1.2,3.3),('cbunting_3',.4,2.8),('cbunting_5',3.7,5.55),hp=2500);spot('gull',('hgull_1',7.35,8.3),('hgull_1',4.5,6.75),('hgull_3',2.0,3.65),('hgull_2',4.9,6.3),hp=500)
    spot('swallow',('swallow_4',3.7,6.05),('swallow_3',1.25,3.9),hp=1500);spot('goldfinch',('goldfinch_2',14.55,15.6),('goldfinch_1',8.9,9.95),hp=2200);spot('grebe',('lgrebe_3',2.4,5.6),hp=1300)
    for i,(a,b) in enumerate([(352,354.5),(372,374.2),(402,404.6)]):save(f'life_sparrows_{i+1}',cut(R('ap','sparrow',a,b),hp=1800,fi=.2,fo=.4),-20)
    for i,(a,b) in enumerate([(3.0,4.9),(17.3,19.5),(26.2,28.6),(31.9,34)]):save(f'life_sheep_{i+1}',cut(R('raw','sheep',a,b),hp=350,fi=.1,fo=.3),-19)
    for i,(a,b) in enumerate([(3.0,6.3),(44.6,48),(63,66.6)]):save(f'life_quail_{i+1}',cut(R('ap','quail',a,b),hp=1400,lp=6500,fi=.1,fo=.2),-20)
    save('waves_stone',loop(cut(R('ap','waves',73,104),hp=180),2),-24);save('waves_lake',loop(cut(R('ap','waves',24,69),hp=90),2),-21)
    for i,(a,b) in enumerate([(.41,1.1),(2.11,2.8)]):save(f'life_fish_{i+1}',cut(R('raw','splash1',a,b),hp=200,lp=5000,fi=.002,fo=.3),-22)
def guns():
    G=lambda n,a,b,**k:cut(R('raw',n,a,b),fi=.001,**k)
    small=nz(G('r_der22',.105,1.3,hp=60,fo=.5));small2=nz(G('r_der22',3.375,4.5,hp=60,fo=.5));pin=nz(G('r_dry',1.52,1.75,hp=400,fo=.08))
    # a sound moderator takes away the blast and leaves a short puff and the click of the rifle
    for i,s in enumerate([small,small2]):save(f'rifle_quiet_{i+1}',after(nz(cut(s,0,.2,hp=170,lp=2600,fi=.001,fo=.15)),pin,.35,.0),pk=.62)
    save('rifle_22_1',G('r_sharp',.0,1.5,hp=60,fo=.6),-15);save('rifle_22_2',G('r_sharp',2.055,3.9,hp=60,fo=.8),-15)
    for i,a in enumerate([2.3,4.25,6.18]):save(f'rifle_hmr_{i+1}',G('r_crack',a,a+1.35,hp=90,fo=.5),-13)
    save('rifle_mag_1',G('r_low',1.36,3.4,hp=50,fo=.6),-13);save('rifle_mag_2',G('r_low',3.63,5.7,hp=50,fo=.6),-13)
    save('rifle_hornet_1',G('r_rev',.0,3.4,hp=40,fo=1.2),-12);save('rifle_hornet_2',G('r_shots',.02,3.6,hp=40,fo=1),-12)
    save('rifle_air_1',G('r_supr',.02,.2,hp=250,fo=.06),pk=.55);save('rifle_air_2',G('r_supr2',.02,.3,hp=300,fo=.2),pk=.5)
    save('rifle_bolt_1',G('r_bolt',.15,1.1,hp=150,fo=.15),pk=.6);save('rifle_bolt_2',G('r_bolt',2.3,3.0,hp=150,fo=.1),pk=.6)
    save('rifle_lever_1',G('r_lever',15.05,15.9,hp=150,fo=.1),pk=.6);save('rifle_lever_2',G('r_lever',6.8,7.75,hp=150,fo=.1),pk=.6)
    save('rifle_side',G('r_reload',.0,1.0,hp=250,fo=.15),pk=.45)
    save('mag_out',G('r_clip',1.3,1.62,hp=150,fo=.1),pk=.5);save('mag_in_1',G('r_clip',4.55,5.1,hp=150,fo=.1),pk=.6);save('mag_in_2',G('r_clip',5.62,6.1,hp=150,fo=.1),pk=.6)
    save('round_in_1',G('r_load',12.0,12.45,hp=200,fo=.08),pk=.45);save('round_in_2',G('r_load',1.8,2.15,hp=200,fo=.08),pk=.45)
    for i,(a,b) in enumerate([(4.62,5.0),(8.28,8.65),(11.2,11.6)]):save(f'bullet_ground_{i+1}',G('fall',a,b,hp=70,fo=.25),pk=.7)
    # a softer, duller click for birds that are still too far
    k=cut(L('loadsg'),.128,.175,hp=350,lp=2300,fi=.001,fo=.02);save('guide_far',k,pk=.6)
def rabbits():
    for i,(d,a,b) in enumerate([('rabeat1',64,71.5),('rabeat1',73.2,77.2),('rabeat2',60.5,68),('rabeat2',21.6,26.2)]):save(f'rabbit_eat_{i+1}',loop(cut(R('ap',d,a,b),hp=450,lp=9500),.3),-18)
    tall=hits(R('raw','hgrass',2.4,8.2),10,.28,.03,.2,150);soft=[ken(f'impactSoft_medium_00{i}') for i in range(5)];heavy=[ken(f'impactSoft_heavy_00{i}') for i in range(5)];g=[ken(f'footstep_grass_00{i}') for i in range(5)]
    for i in range(5):
        save(f'rabbit_hop_{i+1}',after(nz(speed(cut(g[i],0,None,hp=200),1.35)),nz(cut(tall[i],hp=700,fo=.1)),.5,.02),pk=.55)
        save(f'rabbit_run_{i+1}',after(nz(cut(soft[i],lp=1500))*.9,nz(speed(cut(tall[i+5],hp=400,fo=.1),1.25)),.8,.0),pk=.75)
        if i<3:save(f'rabbit_thump_{i+1}',after(nz(cut(heavy[i],lp=420,fo=.15)),nz(cut(soft[i],lp=900)),.3,.004),pk=.95)
        if i<3:save(f'rabbit_land_{i+1}',after(nz(cut(soft[i],lp=800)),nz(cut(tall[i],hp=300,fo=.12)),.7,.01),pk=.8)
        if i<3:save(f'rabbit_leap_{i+1}',nz(speed(cut(tall[i+3],hp=500,fo=.1),1.5)),pk=.6)
    save('rabbit_burrow_1',cut(R('raw','fall',4.7,5.6),hp=250,lp=3500,fo=.4),-20);save('rabbit_burrow_2',cut(R('raw','fall',8.3,9.1),hp=250,lp=3500,fo=.4),-20)
    for i,x in enumerate(tall[:6]):save(f'step_straw_{i+1}',after(nz(cut(x,hp=300,fo=.1)),nz(cut(L('dirt'),.95+.42*i,1.25+.42*i,hp=100,fo=.1)),.35,.01),pk=.7)
    wet=hits(L('wade'),6,.45,.05,.3,100,2,26);dry=hits(L('dirt'),6,.45,.06,.34,80,0,8)
    for i in range(6):save(f'step_mud_{i+1}',after(nz(cut(wet[i],lp=1700,fo=.15)),nz(dry[i]),.55,.02),pk=.7)
    for i,x in enumerate(dry):save(f'step_sand_{i+1}',cut(x,hp=300,lp=4200,fi=.02,fo=.15),pk=.4)
    save('stance_1',cut(L('hgrass'),3.4,4.5,hp=200,fi=.1,fo=.4),-22);save('stance_2',cut(L('hgrass'),5.0,6.0,hp=200,fi=.1,fo=.4),-22)
L=load
with ThreadPoolExecutor(4) as p:
    J=[p.submit(bed,'amb_'+b[0],*b[1:]) for b in BEDS]+[p.submit(f) for f in (spots,guns,rabbits)]
    for j in J:j.result()
new=[f for f in sorted(glob.glob(OUT+'*.ogg')) if os.path.getmtime(f)>START];print(len(new),'made',sum(map(os.path.getsize,new))//1024,'KB')
for f in new:
    x,_=sf.read(f,always_2d=True);r=20*np.log10(np.sqrt((x**2).mean())+1e-9);w=SR//5;e=np.sqrt((x[:len(x)//w*w].mean(1).reshape(-1,w)**2).mean(1)) if len(x)>5*SR else np.ones(2)
    seam=abs(x[0]-x[-1]).max()
    print('%-22s %.1fs pk %.2f rms %.0f var %.0f%s'%(os.path.basename(f)[:-4],len(x)/SR,abs(x).max(),r,20*np.log10(e.max()/np.median(e)),' BAD' if abs(x).max()<.05 or len(x)<800 or not np.isfinite(x).all() else ''))
