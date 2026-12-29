"""Cuts the animals and places added to the safari in 1.11.0. Run from the folder holding s2/w/ and saf/w/ (the
downloaded recordings); adds to audio/ without touching the rest. Give job names to make only those."""
import os,time
here=os.path.dirname(os.path.abspath(__file__))
exec(open(os.path.join(here,'build_deer_audio.py'),encoding='utf8').read().split('def voices')[0])
START=time.time()-1
D=lambda n,a,b:R('s2/w',n,a,b)
def pit(kind,parts,hp,lp,rms,f=1.0,fi=.03,fo=.12):
    for i,(n,a,b) in enumerate(parts):save(f'{kind}_{i+1}',speed(cut(D(n,a,b),hp=hp,lp=lp,fi=fi,fo=fo),f),rms)
def hunters():
    put('af_jackal',[('nkorho',127.2,130.1),('nkorho',130.15,131.8),('nkorho',134.1,136.0),('nkorho',50.0,51.2)],500,5000,-16,.05,.25)
    put('af_jackal_yap',[('jackal_1',1.22,2.6),('jackal_1',5.2,6.65),('nkorho',29.7,30.45)],600,6000,-15,.02,.15)
    pit('af_wilddog',[('dogw1',3.0,4.9),('dogw1',5.4,7.1),('dogw1',18.65,20.3)],900,8000,-18,.8,.05,.2)
    pit('af_wilddog_bark',[('puppy',.8,1.45),('puppy',13.35,13.95),('puppy',25.85,26.5)],250,5000,-15,.85,.01,.1)
    put('af_caracal',[('lynx4',.1,1.6),('lynx4',2.05,4.55),('lynx4',5.15,6.3)],350,4000,-16,.05,.2)
    put('af_caracal_growl',[('lynx1',27.3,29.3),('lynx3',16.5,18.65),('lynx3',7.9,8.75)],250,6500,-15,.04,.2)
    pit('af_brownhyena',[('snarl2',12.45,15.6),('snarl2',16.9,19.65),('snarl2',47.45,50.6)],90,4500,-16,.92,.1,.3)
    pit('af_brownhyena_snarl',[('snarl2',44.0,45.5),('snarl2',9.1,10.4)],100,6000,-14,.95,.02,.2)
    put('af_baboon',[('pap2',.5,1.3),('pap2',5.05,5.9),('pap2',8.05,9.1)],300,4500,-15,.02,.15)
    put('af_baboon_scream',[('bab',3.45,4.4),('bab',.7,2.65),('bab',8.45,9.4)],300,7500,-14,.02,.2)
def grazers():
    put('af_klip',[('klip',1.55,2.0),('klip',5.92,6.2)],2300,9000,-19,.01,.12)
    pit('af_aoudad',[('goat1',11.55,12.35),('goat1',13.4,14.6),('goat1',15.5,16.6)],180,4000,-17,.78,.03,.15)
    put('af_aoudad_whistle',[('ibex',3.42,3.75),('ibex',15.55,15.95)],2300,6500,-19,.005,.15)
    put('af_rrhog',[('boar1',3.3,5.55),('boar1',5.7,8.0),('boar3',49.5,50.8)],120,7000,-16,.03,.2)
    put('af_rrhog_squeal',[('boar3',67.8,69.5),('boar3',48.8,49.45)],300,8000,-15,.02,.15)
    put('af_big_snort',[('snort4',4.3,4.9),('snort4',6.1,7.05),('snort4',8.45,9.05)],200,5500,-15,.01,.15)
def life():
    put('life_hyrax',[('naromoru',43.2,49.3),('naromoru',120.1,124.6)],900,6500,-20,.05,.4)
BEDS=[('af_miombo',('s2/w','mahale',5,175,0,150,0),('s2/w','soni2',5,80,-7,300,7500)),
 ('af_swamp',('s2/w','kamuli',52,158,0,160,9000),('s2/w','djoudj',4,110,-5,250,0)),
 ('af_highland',('s2/w','naromoru',135,238,0,150,0),('saf/w','tissard',180,270,-5,110,0)),
 ('af_thorn',('s2/w','soni',85,172,0,250,0),('saf/w','tissard',50,140,-4,120,0)),
 ('af_kalahari',('s2/w','boavista',5,195,0,120,0),('s2/w','soni',12,60,-9,1500,7000)),
 ('af_plains',('s2/w','soni2',5,100,0,250,8000),('saf/w','kruger',180,290,-3,150,0))]
if __name__=='__main__':
    want=sys.argv[1:];JOBS=dict(hunters=hunters,grazers=grazers,life=life)
    with ThreadPoolExecutor(5) as p:
        J=[p.submit(f) for k,f in JOBS.items() if not want or k in want]+[p.submit(bed,'amb_'+b[0],*b[1:]) for b in BEDS if not want or 'beds' in want]
        for j in J:j.result()
    for f in sorted(glob.glob(OUT+'*.ogg')):
        if os.path.getmtime(f)<START:continue
        x,_=sf.read(f,always_2d=True);x=x.mean(1);y=x[:SR*20];S=abs(np.fft.rfft(y))**2;fr=np.fft.rfftfreq(len(y),1/SR);first=np.argmax(abs(x)>.2*abs(x).max())/SR
        print('%s %.1fs pk%.2f rms%.0f st%.2f c%d%s'%(os.path.basename(f)[:-4],len(x)/SR,abs(x).max(),20*np.log10(np.sqrt((x**2).mean())+1e-9),first,(S*fr).sum()/S.sum(),' BAD' if abs(x).max()<.05 or len(x)<800 or not np.isfinite(x).all() else ''),end=' | ')
