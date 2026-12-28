"""Cuts the deer of America and Australia, and the places and birds around them. Run from the folder holding ap/ and
new/w/ (the downloaded recordings); adds to audio/ without touching the rest."""
import os,time
here=os.path.dirname(os.path.abspath(__file__))
exec(open(os.path.join(here,'build_deer_audio.py'),encoding='utf8').read().split("BEDS=[('oakwood'")[0].split('def voices')[0])
START=time.time()-1
D=lambda n,a,b:R('new/w',n,a,b)
def elk():
    put('deer_elk',[('elk_30',.45,4.7),('elk_13',13.2,17.3),('elk_15',25.1,27.4),('elk_19',30.0,33.3)],800,6500,-14,.08,.25)
    put('deer_elk_bark',[('elk_3',1.0,1.9),('elk_3',5.1,5.95),('elk_3',8.6,9.5),('elk_4',.78,1.6)],400,7000,-14)
def whitetail():
    put('deer_whitetail',[('whitetail_1',4.65,5.35),('whitetail_1',17.75,18.45),('whitetail_1',22.2,22.95),('whitetail_1',36.0,36.75)],500,8000,-16)
    put('deer_whitetail_bark',[('whitetail_12',.72,1.3),('whitetail_12',2.98,3.6),('whitetail_12',7.22,7.85),('whitetail_7',1.32,1.85)],300,7500,-15)
def moose():
    put('deer_moose',[('moose_1',2.72,3.5),('moose_1',9.1,10.0),('moose_2',11.95,12.75)],120,4000,-14)
    put('deer_moose_bark',[('moose_2',2.1,2.95),('moose_2',21.95,22.75)],150,4500,-15);put('call_moose',[('moose_4',.85,3.45),('moose_4',8.35,10.9),('moose_4',15.8,17.6)],120,5000,-15)
def others():
    put('deer_mule',[('mule_0',3.3,3.95),('mule_1',6.2,6.8)],800,6000,-17)
    put('deer_chital',[('chital_2',3.65,5.15),('chital_2',6.9,8.4),('chital_2',9.8,11.25),('chital_2',12.95,14.35)],550,3000,-15)
    put('deer_chital_bark',[('chital_4',2.22,2.68),('chital_4',2.78,3.15),('chital_4',3.28,3.7)],650,3500,-16)
    put('deer_sambar',[('sambar_2',4.15,4.95),('sambar_2',7.65,8.35),('sambar_2',30.35,31.7)],400,6000,-15)
    put('deer_sambar_bark',[('sambar_3',.53,1.6),('sambar_4',.44,1.4),('sambar_1',.78,1.45)],300,6500,-14)
def life():
    put('life_loon',[('loon_0',8.9,16.0),('loon_1',.1,3.1),('loon_4',.1,3.6),('loon_4',12.55,15.6)],600,4500,-20,.1,.4)
    put('life_kookaburra',[('kookaburra_0',1.02,6.3),('kookaburra_4',.4,3.6),('kookaburra_2',.35,3.9)],450,6500,-19,.05,.5);put('life_ausmagpie',[('magpie_1',0,1.2),('magpie_1',2.95,4.7),('magpie_4',0,3.2)],500,7000,-20,.05,.3)
    put('life_chickadee',[('chickadee_1',2.05,3.5),('chickadee_0',.7,1.4)],2800,8000,-21,.08,.2);put('life_bluejay',[('bluejay_1',3.0,4.5),('bluejay_1',7.4,8.8),('bluejay_1',16.7,18.6),('bluejay_4',2.05,3.05)],1200,8000,-20,.05,.2)
    put('life_steller',[('steller_3',0,3.2),('steller_3',5.0,8.6)],1500,8000,-20,.05,.2);put('life_nutcracker',[('nutcracker_2',.6,2.5),('nutcracker_3',2.5,3.8)],700,7000,-20,.05,.2)
    put('life_whipbird',[('whipbird_0',2.4,5.1),('whipbird_4',2.85,5.3)],1000,9000,-19,.1,.3);put('life_currawong',[('currawong_3',2.55,3.5),('currawong_3',5.9,7.6),('currawong_2',2.25,4.5)],700,7000,-20,.05,.3)
    put('life_bellbird',[('bellbird_2',4.6,5.4),('bellbird_3',3.95,4.9)],1900,5000,-21,.02,.3);put('life_cockatoo',[('cockatoo_1',3.5,5.1),('cockatoo_2',9.1,10.1),('cockatoo_2',11.0,12.2)],600,8000,-20,.05,.3)
    put('life_barred',[('barred_3',.5,2.9),('barred_3',3.4,6.5)],250,1600,-20,.1,.4)
BEDS=[('aspens',('new/w','aspen',6,130,0,110,0),('ap','pinewind',8,110,-5,90,0)),
 ('northwoods',('new/w','insula',2,64,0,90,0),('ap','conifer',3,86,-3,110,0)),
 ('gumtrees',('new/w','dharawal',26,214,0,150,0),('new/w','halls',62,160,-5,110,0))]
if __name__=='__main__':
    with ThreadPoolExecutor(6) as p:
        J=[p.submit(f) for f in (elk,whitetail,moose,others,life)]+[p.submit(bed,'amb_'+b[0],*b[1:]) for b in BEDS]
        for j in J:j.result()
    for f in sorted(glob.glob(OUT+'*.ogg')):
        if os.path.getmtime(f)<START:continue
        x,_=sf.read(f,always_2d=True);x=x.mean(1);S=abs(np.fft.rfft(x[:SR*20]))**2;fr=np.fft.rfftfreq(len(x[:SR*20]),1/SR)
        print('%s %.1fs pk %.2f rms %.0f c%d%s'%(os.path.basename(f)[:-4],len(x)/SR,abs(x).max(),20*np.log10(np.sqrt((x**2).mean())+1e-9),(S*fr).sum()/S.sum(),' BAD' if abs(x).max()<.05 or len(x)<800 or not np.isfinite(x).all() else ''),end=' | ')
