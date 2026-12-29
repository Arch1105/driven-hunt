"""Cuts the red grouse for the moorland shoots, added in 1.13.0. Run from the folder holding moor/w/ (the downloaded
recordings); adds to audio/ without touching the rest."""
import os
here=os.path.dirname(os.path.abspath(__file__))
exec(open(os.path.join(here,'build_deer_audio.py'),encoding='utf8').read().split('def voices')[0])
D=lambda n,a,b:R('moor/w',n,a,b)
if __name__=='__main__':
    put('call_grouse',[('rg_365247',3.05,4.95),('rg_1920435',2.22,4.75),('rg_365247',5.15,6.05)],750,0,-19,.02,.12)
    x=cut(D('rg_1920435',2.22,4.75),hp=750,lp=3200,fi=.03,fo=.2);save("call_grouse_2",x,-19)
    for i in (1,2,3):
        x,_=sf.read(OUT+f'call_grouse_{i}.ogg',always_2d=True);print(i,round(len(x)/SR,2),round(float(abs(x).max()),2),round(float(20*np.log10(np.sqrt((x**2).mean()))),1))
