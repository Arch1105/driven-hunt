"""Cuts the deer, the forests and hills they live in, the feeders, seats and scanner, and the stalking rifles.
Run from the folder holding raw/, ap/ and dw/ (the downloaded recordings); adds to audio/ without touching the rest."""
import os,time;START=time.time()-1
here=os.path.dirname(os.path.abspath(__file__))
place=open(os.path.join(here,'build_place_audio.py'),encoding='utf8').read().split('BEDS=[')[0].replace('__file__','PLACE_FILE')
PLACE_FILE=os.path.join(here,'build_place_audio.py');exec(place)
def after_all(parts):
    n=max(int(t*SR)+len(x) for t,x,g in parts);y=np.zeros((n,1))
    for t,x,g in parts:i=int(t*SR);y[i:i+len(x)]+=nz(x)*g
    return y
D=lambda n,a,b:R('dw',n,a,b)
def put(kind,parts,hp,lp=0,rms=-15,fi=.03,fo=.12):
    for i,(n,a,b) in enumerate(parts):save(f'{kind}_{i+1}',cut(D(n,a,b),hp=hp,lp=lp,fi=fi,fo=fo),rms)
def voices():
    put('deer_red',[('red_0',55.1,59.0),('red_0',81.2,84.8),('red_0',96.6,100),('red_0',103.3,109.3)],150,5000,-14)
    put('deer_red_bark',[('red_0',114.0,115.0),('red_0',117.3,118.2),('red_0',87.0,87.7)],150,5000,-14)
    put('deer_fallow',[('fallow_5',12.0,15.3),('fallow_5',10.0,11.2),('fallow_5',16.3,18.3)],250,2600,-15)
    put('deer_roe_bark',[('roe_4',43.5,44.7),('roe_4',1.65,2.15),('roe_4',22.3,23.55),('roe_5',.45,1.1),('roe_2',8.25,8.95)],400,5500,-15)
    put('deer_roe',[('roe_4',43.5,43.95),('roe_2',4.3,4.75),('roe_18',.85,1.3)],400,5500,-15)
    put('deer_sika',[('sika_1',31.9,33.8),('sika_1',44.1,46.0),('sika_1',11.9,13.8),('sika_1',5.5,7.3)],350,9500,-15)
    put('deer_sika_bark',[('sika_2',2.85,3.45),('sika_2',6.65,7.15),('sika_2',9.95,10.45)],900,6000,-17)
    put('deer_muntjac',[('muntjac_21',.7,1.55),('muntjac_19',1.2,1.95),('muntjac_4',.35,1.05),('muntjac_2',1.55,2.2)],400,5500,-15)
    for i,(a,b) in enumerate([(.95,1.8),(5.7,6.5),(10.35,11.2)]):save(f'deer_snort_{i+1}',speed(cut(R('raw','h_snort2',a,b),hp=250,fo=.2),1.25),pk=.75)
def steps():
    b=hits(R('raw','h_brush2',4,60),12,.5,.05,.33,180);s=hits(R('raw','h_muff',.4,7.5),8,.14,.015,.14,90);z=hits(R('raw','h_soft',8,15),6,.2,.03,.2,150);g=[cut(load('gravel'),.4+.55*i,.75+.55*i,hp=250,fo=.1) for i in range(5)]
    for i in range(5):
        save(f'deer_step_wood_{i+1}',after(nz(b[i]),nz(cut(s[i],lp=900)),.45,.03),pk=.6)
        save(f'deer_step_soft_{i+1}',after(nz(cut(s[i],lp=1500)),nz(cut(z[i],hp=500)),.4,.01),pk=.6)
        save(f'deer_step_stone_{i+1}',after(nz(g[i]),nz(cut(s[i],lp=1200)),.6,.02),pk=.6)
        save(f'deer_run_wood_{i+1}',after(nz(s[i])*.9,nz(speed(b[i+6],1.3)),.8,.0),pk=.85)
        save(f'deer_run_soft_{i+1}',after(nz(s[i]),nz(cut(z[i%6],hp=300)),.35,.0),pk=.85)
        save(f'deer_run_stone_{i+1}',after(nz(s[i])*.8,nz(speed(g[(i+2)%5],1.3)),.8,.0),pk=.85)
    for i,(a,c) in enumerate([(5.5,7.1),(9.4,10.8),(14.4,16.0)]):save(f'deer_crash_{i+1}',after(nz(cut(R('raw','crush',a,c),hp=200,fo=.4)),nz(cut(R('raw','twigs',[3.8,9.3,14.0][i],[4.3,9.8,14.5][i]),hp=200,fo=.1)),.8,.15),pk=.8)
    for i,a in enumerate([4.7,8.25,11.15]):save(f'deer_fall_{i+1}',after(nz(cut(R('raw','bfall',a,a+1.1),hp=45,fi=.02,fo=.35)),nz(cut(R('raw','crush',12.6,13.3),hp=300,fo=.3)),.4,.1),pk=.9)
    for i,(a,c) in enumerate([(3.75,4.4),(5.95,6.7),(11.3,12.0)]):save(f'twig_{i+1}',cut(R('raw','twigs',a,c),hp=300,fo=.2),pk=.6)
    save('deer_drink_1',loop(cut(R('raw','drink',3,10),hp=250),.4),-19);save('deer_drink_2',loop(cut(R('raw','drink',10,16),hp=250),.4),-19)
    for i,(d,a,c) in enumerate([('rabeat1',64,71.5),('rabeat2',60.5,68)]):save(f'deer_eat_{i+1}',loop(speed(cut(R('ap',d,a,c),hp=300,lp=9500),.72),.4),-18)
    h=hits(R('raw','brushrat',2,24),6,.6,.08,.42,250)
    for i,x in enumerate(h):save(f'step_heather_{i+1}',after(nz(cut(x,lp=6500,fo=.15)),nz(cut(s[i],lp=700)),.5,.05),pk=.55)
    c=hits(R('raw','snowstep',2,46),6,1.2,.08,.4,120)
    for i,x in enumerate(c):save(f'step_needles_{i+1}',cut(x,hp=150,lp=3000,fi=.03,fo=.18),pk=.4)
def things():
    grain=speed(cut(R('raw','lslide',17,24),hp=1200),1.7);w=np.linspace(0,1,len(grain))[:,None];save('feeder',cut(grain*(1-w)**.6,hp=1500,fi=.08,fo=.8),-17)
    save('scan',cut(R('raw','blips',15.68,16.1),hp=500,fi=.002,fo=.25),pk=.5);save('scan_fresh',after(nz(cut(R('raw','blips',15.68,15.9),hp=500,fi=.002,fo=.1)),nz(speed(cut(R('raw','blips',18.18,18.5),hp=500,fi=.002,fo=.2),1.35)),1,.16),pk=.55)
    w=hits(R('raw','woodstep',2,24),10,.45,.04,.3,70);k=[cut(R('raw','creak2',a,a+.5),hp=300,fo=.1) for a in (13.3,17.1,22.4)]
    for j in range(2):save(f'ladder_{j+1}',after_all([(.42*i,w[(i+4*j)%10],.9) for i in range(5)]+[(.3,k[j],.35),(1.5,k[j+1],.35)]),pk=.7)
    k=[cut(R('raw','sq3',a,c),hp=1500,fi=.015,fo=.08) for a,c in ((10.08,10.36),(33.86,34.22),(16.44,16.8))]
    for i in range(3):save(f'call_squeak_{i+1}',speed(after_all([(.0,k[i],.9),(.75,k[(i+1)%3],1),(1.5,k[i],.8)]),1.0+.06*i),pk=.5)
def life():
    put('life_eagle',[('eagle_0',.5,2.0),('eagle_1',.4,1.7)],1700,7000,-20,.08,.3);put('life_grouse',[('grouse_0',1.1,3.0)],700,5000,-19,.08,.3)
    put('life_blackwp',[('blackwp_0',36.2,37.4),('blackwp_0',43.1,44.0),('blackwp_3',6.6,8.9)],1000,7000,-20,.05,.2);put('life_ouzel',[('ouzel_3',7.4,8.4),('ouzel_3',19.8,20.9),('ouzel_4',.9,2.5)],1500,7000,-20,.05,.2)
    put('life_squirrel',[('squirrel_4',9.3,10.4),('squirrel_4',31.2,32.3)],900,8000,-20,.05,.2);put('life_coaltit',[('coaltit_4',13.5,14.6)],2500,9000,-21,.05,.2);put('life_caper',[('caper_5',62.6,64.6),('caper_5',83.1,85)],1200,6000,-21,.05,.2)
BEDS=[('oakwood',('ap','autumn1',5,120,0,100,0),('ap','autumn2',10,110,-4,150,0)),
 ('pines',('ap','pinewind',8,110,0,90,0),('ap','conifer',3,86,-4,110,0)),
 ('glen',('ap','glenrut',5,140,0,70,0),('ap','heather',55,140,-5,150,0)),
 ('corrie',('ap','summit',10,130,0,80,0),('ap','alpstream',3,58,-9,250,0)),
 ('meadows',('ap','morava',4,88,0,120,0),('ap','reeds',20,110,-3,150,0))]
def rifles():
    # the bang must start at once, and must not be louder than the file can hold
    def save(name,x,rms=None,pk=.9):
        x=x[max(0,int(np.argmax(abs(x[:,0])>.3*abs(x).max()))-40):]
        if rms:x=x*(10**(rms/20)/np.sqrt((x**2).mean()));x=np.where(abs(x)>.7,np.sign(x)*(.7+.25*np.tanh((abs(x)-.7)/.25)),x);x=x*min(1,.93/abs(x).max())
        SAVE(name,x,pk=abs(x).max() if rms else pk)
    src=open(os.path.join(here,'build_gun_audio.py'),encoding='utf8').read();ns=globals();exec(src[src.index('def shot('):src.index('# shotguns')],ns);exec(src[src.index('pin='):src.index("quiet('rq_1022'")],ns)
    ns['save']=save
    many('ds_308','r_good',[.12,4.3,8.65],rms=-12,long=3.4,fo=1.2);many('ds_243','r_single',[.35,2.55,6.35],rms=-13,long=1.7,hp=60)
    many('ds_270','r_drawn',[2.5,10.2,17.9],rms=-12,long=3.2,fo=1.2);many('ds_creed','r_nat',[3.6,14.0,24.4],rms=-13,long=2.7,hp=50,fo=.9)
    many('ds_3006','r_boom',[2.85,7.5,12.1],rms=-12,long=2.9,fo=.9);many('ds_magnum','r_old',[1.3,3.85,6.3],rms=-11,long=1.85,fo=.6)
    many('ds_3030','r_3030',[.05,3.1,6.25],rms=-12,long=2.2,fo=.7);many('ds_4570','elephgun',[.02],rms=-11,long=2.2,f=.92,fo=.8);save('ds_4570_2',shot('elephgun',.02,long=2.2,f=.88,fo=.8),-11)
    many('ds_semi','r_red',[.45],rms=-12,long=1.9,fo=.5);save('ds_semi_2',shot('r_red',.45,long=1.9,f=1.04,fo=.5),-12)
    many('ds_7mm','r_holl',[.1,10.7,18.2],rms=-11,long=1.7,fo=.6)
    for k,n,t in [('243','r_single',[.35,2.55]),('308','r_good',[.12,4.3]),('creed','r_nat',[3.6,14.0])]:
        for i,a in enumerate(t):
            x=nz(shot(n,a,long=.9,hp=110,lp={'243':2300,'308':1700,'creed':2000}[k],fo=.6));e=np.exp(-np.arange(len(x))/SR/.16)[:,None];save(f'dq_{k}_{i+1}',x*e,pk=.75)
L=load;SAVE=save
JOBS=dict(voices=voices,steps=steps,things=things,life=life,rifles=rifles)
if __name__=='__main__':
    want=sys.argv[1:]
    with ThreadPoolExecutor(4) as p:
        J=[p.submit(f) for k,f in JOBS.items() if not want or k in want]+[p.submit(bed,'amb_'+b[0],*b[1:]) for b in BEDS if not want or 'beds' in want]
        for j in J:j.result()
    for f in sorted(glob.glob(OUT+'*.ogg')):
        if os.path.getmtime(f)<START:continue
        x,_=sf.read(f,always_2d=True);x=x.mean(1);S=abs(np.fft.rfft(x[:SR*20]))**2;fr=np.fft.rfftfreq(len(x[:SR*20]),1/SR);first=np.argmax(abs(x)>.15*abs(x).max())/SR
        print('%-18s %.2fs pk %.2f rms %.0f start %.2f centre %d%s'%(os.path.basename(f)[:-4],len(x)/SR,abs(x).max(),20*np.log10(np.sqrt((x**2).mean())+1e-9),first,(S*fr).sum()/S.sum(),' BAD' if abs(x).max()<.05 or len(x)<800 or not np.isfinite(x).all() else ''))
