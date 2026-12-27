"""Cuts one shot sound for each extra shotgun and rifle, and their actions. Run from the folder holding raw/;
adds to audio/ without touching what the other scripts made."""
import os,time;START=time.time()-1
here=os.path.dirname(os.path.abspath(__file__))
src=open(os.path.join(here,'build_audio.py'),encoding='utf8').read().split('# birds')[0]
exec('\n'.join(l for l in src.splitlines() if 'os.remove' not in l))
nz=lambda x:x/(abs(x).max()+1e-9)
def speed(x,f):
    n=int(len(x)/f);return np.interp(np.arange(n)*f,np.arange(len(x)),x[:,0])[:,None]
def shot(n,t,long=1.4,hp=35,lp=0,f=1.0,fo=.5):
    # start exactly where the bang starts
    x=load(n)[int(max(0,t-.04)*SR):int((t+long)*SR)];e=abs(x[:,0]);i=int(np.argmax(e>e[:int(.15*SR)].max()*.15))
    x=cut(x[max(0,i-60):],hp=hp,lp=lp,fi=.001,fo=min(fo,len(x)/SR/2));return speed(x,f) if f!=1 else x
def many(kind,n,times,rms=-13,**k):
    for i,t in enumerate(times):save(f'{kind}_{i+1}',shot(n,t,**k),rms)
# shotguns
many('sg_benelli','g_reload',[1.53,35.06,43.41],long=2.2,fo=1)
many('sg_pump','shotreal',[.75,7.69,10.52,13.89],long=.75,fo=.3)
many('sg_twenty','g_blasts',[4.94,9.31,17.6],long=1.3)
many('sg_browning','g_two',[11.08,13.04,15.24],long=1.2)
many('sg_purdey','g_ser',[1.64,14.91,19.33],long=1.2)
many('sg_sixteen','g_two',[17.48,19.53,24.25],long=1.1)
many('sg_28','g_muff',[8.71,10.92,17.49],long=1.4,rms=-15)
many('sg_410','g_r1148',[.23],long=.9,rms=-17,f=1.12);save('sg_410_2',shot('g_r1148',.23,long=.9,f=1.17),-17)
many('sg_m2','g_r1157',[.24,4.18],long=1.8,f=1.05)
many('sg_mossberg','g_expl',[3.09,15.17,21.44],long=2.0,rms=-12,fo=.9)
many('sg_1887','g_west',[2.19,6.51,9.54],long=1.4)
many('sg_single','g_boom',[1.4,2.73,6.72],long=1.15)
# rifles. A sound moderator takes away the blast and leaves a short puff.
pin=nz(cut(load('r_dry'),1.52,1.75,hp=400,fi=.001,fo=.08))
def quiet(kind,n,times,lp=2600,f=1.0,pk=.6,click=.3):
    for i,t in enumerate(times):
        x=nz(shot(n,t,long=.22,hp=170,lp=lp,f=f,fo=.15));m=max(len(x),len(pin));y=np.zeros((m,1));y[:len(x)]+=x;y[:len(pin)]+=pin*click;save(f'{kind}_{i+1}',y,pk=pk)
quiet('rq_1022','r_fast',[2.7,3.96,8.1],lp=3200,click=.45);many('rl_1022','r_fast',[2.7,3.96,8.1],rms=-15,long=.9,hp=60)
quiet('rq_bl22','r_der22',[.13,3.39],lp=4200,pk=.75);many('rl_bl22','r_der22',[.13,3.39],rms=-15,long=1.1,hp=60)
quiet('rq_anschutz','r_ext',[.02],lp=1900,pk=.55,click=.2);many('rl_anschutz','r_ext',[.02],rms=-15,long=1.2,hp=60)
quiet('rq_gallery','r_gall',[.3,2.72,6.63],lp=5000,pk=.75);many('rl_gallery','r_gall',[.3,2.72,5.09,6.63],rms=-15,long=.6,hp=60,fo=.25)
many('rl_a17','r_one',[4.11],rms=-13,long=1.6,hp=80);save('rl_a17_2',shot('r_one',4.11,long=1.6,hp=80,f=1.04),-13)
many('rl_t1x','r_opt',[.06],rms=-13,long=1.7,hp=70);save('rl_t1x_2',shot('r_opt',.06,long=1.7,hp=70,f=.97),-13)
many('rl_henry','r_west',[1.71,8.05,10.82],rms=-13,long=1.5,hp=50)
many('rl_223','r_blast',[.18],rms=-12,long=2.6,hp=40,fo=1);save('rl_223_2',shot('r_blast',.18,long=2.6,hp=40,f=1.04,fo=1),-12)
quiet('ra_hw100','r_supr',[.8],lp=7000,f=1.3,pk=.45,click=.25)
quiet('ra_r10','r_supr2',[1.07,2.57],lp=5000,f=.9,pk=.6,click=.2)
# actions
for i,(a,b) in enumerate([(1.7,2.25),(3.43,4.0)]):save(f'bolt_tikka_{i+1}',cut(load('r_cocks'),a,b,hp=150,fo=.1),pk=.55)
save('bolt_match',cut(load('r_cock2'),.2,.75,hp=200,fo=.15),pk=.5)
save('pump_small_1',cut(load('r_slide'),.15,.55,hp=200,fo=.1),pk=.5);save('pump_small_2',cut(load('r_slide'),4.0,4.4,hp=200,fo=.1),pk=.5)
for i,(a,b) in enumerate([(15.05,15.9),(6.8,7.75)]):save(f'lever_big_{i+1}',speed(cut(load('r_lever'),a,b,hp=100,fo=.1),.82),pk=.65)
for f in sorted(glob.glob(OUT+'*.ogg')):
    if os.path.getmtime(f)<START:continue
    x,_=sf.read(f);S=abs(np.fft.rfft(x))**2;fr=np.fft.rfftfreq(len(x),1/SR);w=int(.02*SR);first=np.argmax(abs(x)>.1*abs(x).max())/SR
    print('%-16s %.2fs pk %.2f start %.3f centre %d low %.0f%%%s'%(os.path.basename(f)[:-4],len(x)/SR,abs(x).max(),first,(S*fr).sum()/S.sum(),100*S[fr<200].sum()/S.sum(),' BAD' if abs(x).max()<.05 or len(x)<800 else ''))
