import soundfile as sf,numpy as np,glob,os,sys
from scipy.signal import butter,sosfiltfilt,resample_poly
from math import gcd
OUT=os.path.expanduser('~/Downloads/hunting-game/audio/');SR=44100;c={}
for f in glob.glob(OUT+'*.ogg'):os.remove(f)
def load(n,st=False):
    if (n,st) in c:return c[n,st]
    x,sr=sf.read(glob.glob(f'raw/{n}.*')[0],always_2d=True)
    if not st:x=x.mean(1,keepdims=True)
    elif x.shape[1]==1:x=np.repeat(x,2,1)
    if sr!=SR:g=gcd(sr,SR);x=resample_poly(x,SR//g,sr//g,axis=0)
    c[n,st]=x;return x
def ken(n):
    x,sr=sf.read(glob.glob(f'ken/**/{n}.ogg',recursive=True)[0],always_2d=True);x=x.mean(1,keepdims=True)
    if sr!=SR:g=gcd(sr,SR);x=resample_poly(x,SR//g,sr//g,axis=0)
    return x
def cut(x,a=0,b=None,hp=0,lp=0,fi=.005,fo=.03):
    x=x[int(a*SR):int(b*SR) if b else None].copy()
    if hp:x=sosfiltfilt(butter(4,hp,'hp',fs=SR,output='sos'),x,axis=0)
    if lp:x=sosfiltfilt(butter(6,lp,'lp',fs=SR,output='sos'),x,axis=0)
    a,b=int(fi*SR),int(fo*SR);x[:a]*=np.linspace(0,1,a)[:,None];x[-b:]*=np.linspace(1,0,b)[:,None];return x
def loop(x,f=.25):
    n=int(f*SR);t=np.linspace(0,1,n)[:,None];y=x[:-n].copy();y[:n]=y[:n]*np.sqrt(t)+x[-n:]*np.sqrt(1-t);return y
def save(name,x,rms=None,pk=.9):
    if rms:
        x=x*(10**(rms/20)/np.sqrt((x**2).mean()+1e-12))
        x=np.where(abs(x)>.7,np.sign(x)*(.7+.28*np.tanh((abs(x)-.7)/.28)),x)
    else:x=x*(pk/(abs(x).max()+1e-9))
    with sf.SoundFile(OUT+name+'.ogg','w',SR,x.shape[1],format='OGG',subtype='VORBIS') as f:
        for i in range(0,len(x),SR):f.write(x[i:i+SR])
def hits(x,n,gap,pre=.04,post=.3,hp=0,a=0,b=None):
    y=cut(x,a,b,hp) if hp else cut(x,a,b);w=int(.02*SR);e=np.sqrt((y[:len(y)//w*w,0].reshape(-1,w)**2).mean(1));r=[]
    for i in np.argsort(-e):
        t=i*w/SR
        if t>pre+.05 and t+post<len(y)/SR and all(abs(t-u)>gap for u in r):r.append(t)
        if len(r)==n:break
    return [cut(y,t-pre,t+post,fi=.02,fo=.12) for t in sorted(r)]
L=load
# birds
save('call_pheasant_1',cut(L('phez1'),0,.98,hp=300,fo=.1),-15);save('call_pheasant_2',cut(L('phez2'),0,1.75,hp=500),-17);save('call_pheasant_3',cut(L('phez2'),1.55,3.3,hp=500),-17)
for i,(a,b) in enumerate([(1.85,2.85),(3.32,4.3),(4.88,5.9)]):save(f'call_partridge_{i+1}',cut(L('part1'),a,b,hp=1300,lp=6500),-18)
save('call_woodcock_1',cut(L('woodcock'),.72,3.86,hp=350,lp=3700),-17);save('call_woodcock_2',cut(L('woodcock'),2.2,3.86,hp=350,lp=3700),-17)
save('call_pigeon_1',cut(L('wp1'),0,2.5,hp=250),-17);save('call_pigeon_2',cut(L('wp2'),2.9,4.6,hp=250,fo=.1),-17)
save('wings_pheasant',loop(cut(L('flapfol'),4.3,8.0,hp=110)),-16)
save('wings_partridge',loop(cut(L('rwings'),12.9,16.4,hp=250)),-16)
save('wings_woodcock',loop(cut(L('flapfol'),.35,3.6,hp=350,lp=7000)),-18)
save('wings_pigeon',loop(cut(L('ptake1'),.15,1.42,hp=200),.12),-16)
def mix(a,b,g,at=0):
    n=max(len(a),len(b)+int(at*SR));y=np.zeros((n,1));y[:len(a)]+=a;i=int(at*SR);y[i:i+len(b)]+=b*g;return y
nz=lambda x:x/abs(x).max()
fl=lambda a,b:nz(cut(L('flapmed'),a,b,hp=120,fo=.3))
save('takeoff_pheasant_1',mix(fl(8.3,10),nz(cut(L('phez2'),0,3.3,hp=500)),.8,.1),-16);save('takeoff_pheasant_2',mix(fl(3.25,5.05),nz(cut(L('phez2'),.6,3.3,hp=500)),.7,.15),-16)
save('takeoff_partridge',mix(fl(10.6,11.9),nz(cut(L('part1'),1.85,2.85,hp=1300,lp=6500)),.7,.3),-16)
save('takeoff_woodcock',fl(.5,1.6),-18);save('takeoff_pigeon_1',cut(L('ptake1'),hp=120),-15);save('takeoff_pigeon_2',cut(L('ptake3'),0,3.4,hp=120),-16)
# guns
for i,n in enumerate(['shot1','shot2b','shot3']):save(f'shotgun_{i+1}',cut(L(n),hp=30,fi=.001,fo=.3),-13)
tail=nz(cut(L('shotfire'),.12,2.6,lp=2500,fi=.02,fo=.5))
for i,n in enumerate(['coach1','coach2']):save(f'sidebyside_{i+1}',mix(nz(cut(L(n),hp=30,fi=.001,fo=.2)),tail,.45,.05),-13)
for i,x in enumerate(hits(L('distshots'),4,1.2,.05,1.6,hp=60)):save(f'gun_far_{i+1}',x,-15)
save('gun_open',cut(L('cock'),2.3,3.0,hp=100),pk=.6);save('gun_close',cut(L('cock'),3.65,4.45,hp=100),pk=.8)
save('shell_in_1',cut(L('shotreal'),20.75,21.2,hp=100),pk=.5);save('shell_in_2',cut(L('shotreal'),22.65,22.95,hp=100),pk=.5)
save('shell_drop',cut(L('shellb'),0,1.2),pk=.35);save('dry',cut(L('gunrel'),5.8,6.2),pk=.5)
k=cut(L('loadsg'),.128,.175,hp=500,fi=.001,fo=.02);save('guide',k,pk=.7);save('guide_on',mix(k,k,1,.06),pk=.9)
save('menu_move',cut(L('loadsg'),.128,.2,hp=300,fi=.001),pk=.35);save('menu_select',cut(L('cock'),3.65,4.2,hp=100),pk=.5)
# dog
for i,(a,b) in enumerate([(.38,1.2),(3.33,3.85),(4.82,5.85),(8.4,9.6)]):save(f'bark_{i+1}',cut(L('bark'),a,b,hp=200,fo=.1),-14)
save('dog_pant',loop(cut(L('pant'),4,26,hp=250)),-20);save('dog_run',loop(cut(L('hgrass'),2.4,9.4,hp=150)),-17)
save('whistle_1',cut(L('wolfwh'),10.75,12.7,hp=900),-17);save('whistle_2',cut(L('wolfwh'),13.35,15.7,hp=900),-17)
save('feathers_1',cut(L('rwings'),.1,.75,hp=200),-20);save('feathers_2',cut(L('rwings'),1.0,1.7,hp=200),-20)
# people and place
save('horn',cut(L('cowhorn'),.2,3.65,hp=150,fo=.25),-13)
for i,(a,b) in enumerate([(2.2,3.75),(3.8,5.6),(10.7,12.0)]):save(f'beater_shout_{i+1}',cut(L('shoutmen'),a,b,hp=200,fi=.04,fo=.2),-17)
for i in range(5):
    save(f'beater_stick_{i+1}',ken(f'impactWood_medium_00{i}'),pk=.7);save(f'thump_{i+1}',ken(f'impactSoft_heavy_00{i}'),pk=.9);save(f'hit_{i+1}',ken(f'impactSoft_medium_00{i}'),pk=.9)
for i,(a,b) in enumerate([(14.1,17.8),(18.0,20.4),(25.1,27.9),(2.4,4.1)]):save(f'rooks_{i+1}',cut(L('rooks'),a,b,hp=500,fi=.05,fo=.15),-18)
save('stream',loop(cut(L('brook'),8,34,hp=100),1),-20)
# footsteps
for i in range(5):save(f'step_grass_{i+1}',ken(f'footstep_grass_00{i}'),pk=.8)
for k2,n,a,b,h in [('dirt','dirt',0,8,80),('leaves','leaves',10,25,150),('gravel','gravel',5,14.5,100),('water','wade',2,26,100)]:
    for i,x in enumerate(hits(L(n),6,.45,.06,.34,h,a,b)):save(f'step_{k2}_{i+1}',x,pk=.7)
# backgrounds: quietest long stretch of the December recording, then winter wind
r=cut(load('rooks',True),hp=90);w=SR;e=np.sqrt((r[:len(r)//w*w].mean(1).reshape(-1,w)**2).mean(1));n=80
s=min(range(5,len(e)-n-5),key=lambda i:np.percentile(e[i:i+n],98));print('ambience from',s,'peak/median',np.percentile(e[s:s+n],98)/np.median(e[s:s+n]))
save('amb_field',loop(r[s*w:(s+n)*w],3),-27);save('amb_wind',loop(cut(load('wwind',True),2,64,hp=90,lp=5000),3),-30)
fs=sorted(glob.glob(OUT+'*.ogg'));print(len(fs),sum(map(os.path.getsize,fs))//1024,'KB')
for f in fs:
    x,_=sf.read(f,always_2d=True)
    if abs(x).max()<.05 or not np.isfinite(x).all() or len(x)<800:print('BAD',f)
