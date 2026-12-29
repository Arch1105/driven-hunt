"""Cuts the quail, the dog's bell and beeper and the places for quail shooting, added in 1.12.0. Run from the folder
holding quail/w/ (the downloaded recordings); adds to audio/ without touching the rest."""
import os,time
here=os.path.dirname(os.path.abspath(__file__))
exec(open(os.path.join(here,'build_deer_audio.py'),encoding='utf8').read().split('def voices')[0])
START=time.time()-1
Q='quail/w';D=lambda n,a,b:R(Q,n,a,b)
def birds():
    put('quail_bobwhite',[('bw1',1.15,2.4),('bw4',11.0,12.3),('bw6',1.6,3.25)],1200,6000,-18,.05,.2)
    put('quail_scaled',[('sc5',4.6,5.1),('sc5',16.8,18.9),('sc6',16.55,17.0)],900,7000,-18,.02,.12)
    put('quail_gambel',[('ga2',1.85,2.45),('ga2',8.1,8.65),('ga4',4.65,5.6)],700,6500,-18,.05,.15)
    put('quail_montezuma',[('mz5',8.35,11.5),('mz5',17.75,21.15)],1150,2600,-18,.08,.25)
    put('quail_california',[('ca3',.36,1.18),('ca1',1.55,2.25),('ca1',2.38,3.1)],700,6000,-18,.02,.1)
    put('quail_mountain',[('mt2',1.4,2.05),('mt2',6.45,7.15)],1100,2600,-18,.05,.2)
def wings():
    up=[nz(speed(cut(D('wq',a,b),hp=160,fi=.01,fo=.45),1.35)) for a,b in ((.45,1.65),(3.25,4.8),(5.85,7.2),(8.35,9.9))]
    for i,x in enumerate(up):save(f'takeoff_quail_{i+1}',x,-17)
    save('wings_quail',loop(speed(cut(D('wq',16.05,17.75),hp=250),1.35),.12),-16)
    roar=nz(cut(D('cov',18.0,20.45),hp=170,fi=.08,fo=.6))
    for i in range(2):save(f'quail_covey_{i+1}',after_all([(0,roar,.9)]+[(.12+.17*j,up[(i+j)%4],.42) for j in range(6)]),-13)
def dog():
    save('quail_bell',loop(speed(cut(D('cow',11.4,29.6),hp=400,lp=8000),1.6),.1),-20)
    save('quail_beeper',cut(D('radio',6.6,7.75),hp=600,lp=6000,fi=.005,fo=.03),-15)
    for i,(a,b) in enumerate([(11.4,12.95),(19.4,20.9),(4.9,6.4)]):save(f'quail_brush_{i+1}',cut(D('brush2',a,b),hp=180,fi=.02,fo=.3),-15)
BEDS=[('q_pines',(Q,'nc',18,140,0,600,8000),('ap','pinewind',8,110,-3,90,0)),
 ('q_prairie',(Q,'prairie',20,160,0,140,0)),
 ('q_desert',(Q,'arroyo',58,128,-3,300,8500),(Q,'thistle',50,150,0,120,0)),
 ('q_canyon',(Q,'syc',25,180,0,200,0)),
 ('q_hills',(Q,'thistle',5,95,0,120,0),(Q,'syc',100,185,-7,1500,0))]
if __name__=='__main__':
    with ThreadPoolExecutor(4) as p:
        for j in [p.submit(f) for f in (birds,wings,dog)]+[p.submit(bed,'amb_'+b[0],*b[1:]) for b in BEDS]:j.result()
    for f in sorted(glob.glob(OUT+'*.ogg')):
        if os.path.getmtime(f)<START:continue
        x,_=sf.read(f,always_2d=True);x=x.mean(1);y=x[:SR*20];S=abs(np.fft.rfft(y))**2;fr=np.fft.rfftfreq(len(y),1/SR);first=np.argmax(abs(x)>.2*abs(x).max())/SR
        print('%s %.1fs pk%.2f rms%.0f st%.2f c%d%s'%(os.path.basename(f)[:-4],len(x)/SR,abs(x).max(),20*np.log10(np.sqrt((x**2).mean())+1e-9),first,(S*fr).sum()/S.sum(),' BAD' if abs(x).max()<.05 or len(x)<800 or not np.isfinite(x).all() else ''))
