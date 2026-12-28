"""Cuts the animals, birds and places of Africa, the quad bike, the petrol cans and the big rifles. Run from the folder
holding raw/ and saf/w/ (the downloaded recordings); adds to audio/ without touching the rest."""
import os,time
here=os.path.dirname(os.path.abspath(__file__))
exec(open(os.path.join(here,'build_deer_audio.py'),encoding='utf8').read().split("BEDS=[('oakwood'")[0].split('def voices')[0])
START=time.time()-1
D=lambda n,a,b:R('saf/w',n,a,b)
def pit(kind,parts,hp,lp,rms,f=1.0,fi=.03,fo=.12):
    for i,(n,a,b) in enumerate(parts):save(f'{kind}_{i+1}',speed(cut(D(n,a,b),hp=hp,lp=lp,fi=fi,fo=fo),f),rms)
def cats():
    put('af_lion',[('z_lion',30,33.6),('ltwo',5.4,9.9),('ltwo',10.4,14.6),('lroar1',7.7,10.9)],55,5000,-13,.1,.4)
    put('af_lion_growl',[('lroar2',7.2,9.3),('lroar2',20.8,22.9),('lroar3',.25,2.6),('lroar1',16.4,19.0)],60,7000,-12,.02,.25)
    put('af_leopard',[('pboar',.4,4.1),('pboar',6.6,10.3)],70,3500,-15,.1,.3)
    pit('af_leopard_growl',[('tl29',5.2,6.6),('tl30',17.5,19.3),('tl30',35.1,36.5)],90,6500,-14,1.12)
    pit('af_cheetah_growl',[('tl30',.9,2.4),('tl30',8.7,10.2),('tl29',22.2,23.8)],140,7000,-15,1.4)
    put('af_hyena',[('hyena_7',1.0,3.5),('hyena_1',11.4,13.4),('hyena_1',7.0,8.8),('hyena_7',4.9,6.9)],220,1900,-15,.08,.25)
    put('af_hyena_bark',[('lhy',6,7.6),('bhy',12,13.5)],250,6500,-15,.03,.2)
def giants():
    put('af_elephant',[('eltr2',3.5,6.1),('eltr2',7.3,9.0),('z_ele',8.1,10.4),('eltr2',12.6,14.3)],90,8000,-13,.03,.25)
    put('af_elephant_rumble',[('z_ele',30,34.4),('z_ele',38.4,43.4)],22,900,-15,.3,.6)
    put('af_elephant_roar',[('elroar',2.2,4.3),('eltr',8.0,9.4),('eltr2',18.4,20.7)],60,8000,-11,.02,.25)
    put('af_buffalo',[('z_buf',.9,3.7),('z_buf',6.1,8.5),('z_buf',15.7,18.5)],50,4500,-14,.05,.25)
    put('af_buffalo_snort',[('z_buf',21.1,23.5),('z_buf',27.6,29.2),('z_buf',29.8,32.9)],50,5500,-13,.02,.2)
    put('af_rhino',[('z_rhi',.6,1.6),('z_rhi',5.7,6.6),('z_rhi',10.6,11.5)],50,6500,-14,.02,.15)
    put('af_rhino_snort',[('z_rhi',40.0,42.3),('z_rhi',46.3,48.4),('z_rhi',49.8,51.6)],50,8000,-12,.02,.2)
    put('af_hippo',[('z_hip',3.4,7.8),('z_hip',9.2,14.2),('z_hip',16.8,22.0)],40,6000,-14,.03,.25)
    put('af_hippo_roar',[('z_hip',34.4,36.6),('z_hip',41.0,43.0),('z_hip',46.0,48.2)],40,7000,-12,.02,.2)
    put('af_croc',[('z_croc',10.5,14.0),('z_croc',23.9,27.4),('gator',15.0,18.0)],35,4000,-14,.08,.4)
    put('af_croc_hiss',[('z_croc',29.5,31.7),('gatorh',2.2,4.6),('z_croc',42.0,44.0)],150,9000,-16,.05,.3)
def grazers():
    put('af_zebra',[('zebra_0',.2,3.7),('zebra_0',.2,1.95),('zebra_0',1.65,3.6)],300,2200,-15,.03,.12)
    put('af_wildebeest',[('wildebeest_0',.25,.98),('wildebeest_0',5.1,5.95)],350,6000,-15,.05,.12)
    put('af_kudu_bark',[('tragel_0',4.05,4.7),('tragel_0',.5,1.15),('tragel_0',8.85,9.5)],250,2100,-15,.02,.12)
    put('af_springbok',[('z_spring',9.2,12.8),('z_spring',14.0,18.6),('z_spring',47.0,52.4)],120,6000,-15,.05,.15)
    put('af_warthog',[('pigs2',11.1,13.0),('pigs2',14.1,15.9),('pigs2',16.3,18.1)],110,7000,-16,.03,.15)
    put('af_warthog_squeal',[('pigs3',.85,2.35),('pigs3',2.6,4.0)],300,8000,-15,.02,.15)
    put('call_hurt',[('pigs3',2.6,4.0),('pigs3',7.0,8.3)],450,6000,-14,.03,.15)
    put('af_ostrich',[('thump',20.0,23.2),('thump',28.0,31.0)],45,900,-15,.05,.4)
    for i,(n,a,b) in enumerate([('horsesg',12,16.5),('horseg2',12,16.5),('horsesg',40,44.5)]):save(f'stampede_{i+1}',cut(D(n,a,b),hp=35,lp=5000,fi=.35,fo=1.6),-14)
    # an elephant's foot is wide and soft, so only the weight of it is heard
    h=hits(D('elrun',8.6,16.6),5,.55,.05,.45,30)
    for i,x in enumerate(h):save(f'step_heavy_{i+1}',cut(x,lp=1100,fi=.01,fo=.25),pk=.8)
def life():
    P=lambda k,p,hp,lp,fi=.05,fo=.2,rms=-20:put('life_'+k,p,hp,lp,rms,fi,fo)
    P('fisheagle',[('fisheagle_1',.05,5.95),('fisheagle_3',2.55,5.4)],700,3500);P('groundhornbill',[('ghornbill_1',2.15,3.6),('ghornbill_1',11.95,13.5)],120,800,.08,.3)
    P('guineafowl',[('guineafowl_4',0,2.2)],600,8000);P('hadeda',[('hadeda_0',.2,2.0),('hadeda_0',4.8,6.35),('hadeda_2',.5,2.2)],450,7000);P('goaway',[('goaway_3',.95,1.95),('goaway_3',14.15,15.2)],500,6500)
    P('ringdove',[('ringdove_0',.7,4.6),('ringdove_3',1.75,5.6)],450,1300);P('laughdove',[('laughdove_0',.95,2.0+.2),('laughdove_0',4.0,5.0),('laughdove_0',7.0,8.0)],450,1300);P('spurfowl',[('spurfowl_1',4.25,8.6)],700,7000)
    P('turaco',[('turaco_0',.02,4.9)],500,1500);P('korhaan',[('korhaan_0',5.05,10.7)],1500,6500);P('trumpethornbill',[('thornbill_1',.18,2.95),('thornbill_1',5.1,6.4),('thornbill_0',.95,2.8)],500,8000)
    P('hoopoe',[('hoopoe_0',.75,2.3),('hoopoe_0',2.75,4.3)],350,800,.05,.15);P('egoose',[('egoose_0',7.9,12.4)],500,7500);P('blacksmith',[('lapwing_1',7.4,11.4)],1300,8500)
    P('barbet',[('barbet_1',5.4,7.5)],700,2000);P('owlet',[('owlet_1',1.1,4.2)],1100,2900);P('cuckoo',[('cuckoo_0',.5,1.55),('cuckoo_0',3.1,4.15)],900,3500);P('coucal',[('coucal_0',.6,4.5)],400,900,.05,.3)
    P('robinchat',[('rredstart_1',.2,2.75),('rredstart_1',1.9,4.6)],1000,4200);P('vervet',[('vervet_0',3.1,3.75),('vervet_0',5.6,6.25)],500,8000);P('baboon',[('baboon_4',.95,2.0),('baboon_4',2.8,3.9),('baboon_4',8.8,9.7)],350,5000)
    P('camel',[('camel1',5.9,10.1),('camel1',1.2,4.1)],120,2200,.15,.4)
def machine():
    save('atv_idle',loop(cut(D('moto1',4.0,14.0),hp=45,lp=7000),.5),-17);save('atv_run',loop(cut(D('motosm2',25,55),hp=45,lp=6500),1.0),-16)
    crank=cut(D('starter',12.0,13.3),hp=90,lp=5000,fi=.02,fo=.08);rev=cut(D('moto1',14.25,16.6),hp=45,lp=7000,fi=.02,fo=.7);save('atv_start',after_all([(0,crank,.6),(1.2,rev,1.0)]),-15)
    x=speed(cut(D('moto1',8,10),hp=45,lp=6000,fi=.01,fo=.05),.82);e=np.linspace(1,0,len(x))[:,None]**1.3;save('atv_stop',x*e,-18)
    save('petrol_pour',after_all([(0,cut(D('pourb',3,8.2),hp=300,lp=6000,fi=.3,fo=.6),.5),(.4,cut(D('pour2',9.4,13.2),hp=150,lp=5000,fi=.05,fo=.3),1.0)]),-18)
    for i,(a,b) in enumerate([(4.6,5.7),(8.2,9.3)]):save(f'knocked_{i+1}',cut(D('eldrop',a,b),hp=40,fi=.005,fo=.3),pk=.95)
    for i,(n,a,b) in enumerate([('splash1',2.0,3.6),('splash2',11.4,13.2),('splash1',.3,1.9)]):save(f'splash_big_{i+1}',cut(R('raw',n,a,b),hp=60,fi=.01,fo=.5),pk=.85)
def rifles():
    def bang(name,x,rms):
        x=x[max(0,int(np.argmax(abs(x[:,0])>.3*abs(x).max()))-40):];x=x*(10**(rms/20)/np.sqrt((x**2).mean()));x=np.where(abs(x)>.7,np.sign(x)*(.7+.25*np.tanh((abs(x)-.7)/.25)),x);x=x*min(1,.93/abs(x).max());save(name,x,pk=abs(x).max())
    src=open(os.path.join(here,'build_gun_audio.py'),encoding='utf8').read();ns=globals();exec(src[src.index('def shot('):src.index('def many(')],ns)
    G=lambda n,t,long,f,fo=.8,hp=28:nz(shot2(n,t,long,f,fo,hp))
    def shot2(n,t,long,f,fo,hp):
        x=D(n,max(0,t-.04),t+long);e=abs(x[:,0]);i=int(np.argmax(e>e[:int(.15*SR)].max()*.15));return speed(cut(x[max(0,i-60):],hp=hp,fi=.001,fo=fo),f)
    E=lambda f:nz(shot('elephgun',.02,long=2.2,f=f,fo=.8))
    for i,f in enumerate((.9,.86)):
        bang(f'ds_416_{i+1}',after(G('mtn',.05,3.0,f),nz(cut(E(1.0),lp=400)),.6,0),-11)
        bang(f'ds_458_{i+1}',after(E(f-.06),G('longrev',.06,3.6,f-.05,1.2),.7,0),-10.5)
        bang(f'ds_470_{i+1}',after(G('bigshot',[1.72,12.09][i],1.9,.78),nz(cut(E(.74+.03*i),lp=700)),.9,0),-10)
BEDS=[('af_savanna',('saf/w','kruger',12,170,0,120,0)),('af_bush',('saf/w','kenyam',12,170,0,140,0)),
 ('af_delta',('saf/w','kenyaf',2,108,0,180,0),('saf/w','kruger',180,290,-7,150,0)),('af_forest',('saf/w','ghana1',30,230,0,110,0),('saf/w','ghana2',10,120,-6,250,0)),
 ('af_sahara',('saf/w','tissard',50,175,0,70,0)),('af_oasis',('saf/w','kenyam',180,290,0,200,0),('saf/w','tissard',180,270,-7,100,0)),
 ('af_rocks',('saf/w','tissard',180,275,0,110,0),('saf/w','kenyam',60,170,-9,300,0)),('af_salt',('saf/w','flam',4,76,0,220,0),('saf/w','tissard',50,120,-6,100,0)),
 ('af_pasture',('saf/w','ghana3',20,150,0,200,0),('saf/w','kruger',60,170,-2,150,0))]
if __name__=='__main__':
    want=sys.argv[1:];JOBS=dict(cats=cats,giants=giants,grazers=grazers,life=life,machine=machine,rifles=rifles)
    with ThreadPoolExecutor(6) as p:
        J=[p.submit(f) for k,f in JOBS.items() if not want or k in want]+[p.submit(bed,'amb_'+b[0],*b[1:]) for b in BEDS if not want or 'beds' in want]
        for j in J:j.result()
    for f in sorted(glob.glob(OUT+'*.ogg')):
        if os.path.getmtime(f)<START:continue
        x,_=sf.read(f,always_2d=True);x=x.mean(1);S=abs(np.fft.rfft(x[:SR*20]))**2;fr=np.fft.rfftfreq(len(x[:SR*20]),1/SR);first=np.argmax(abs(x)>.2*abs(x).max())/SR
        print('%s %.1fs pk%.2f rms%.0f st%.2f c%d%s'%(os.path.basename(f)[:-4],len(x)/SR,abs(x).max(),20*np.log10(np.sqrt((x**2).mean())+1e-9),first,(S*fr).sum()/S.sum(),' BAD' if abs(x).max()<.05 or len(x)<800 or not np.isfinite(x).all() else ''),end=' | ')
