"""Compares what the two halves of tests/duo.gd wrote down."""
import json,sys,math
A,B=[json.load(open(f)) for f in sys.argv[1:3]];K=lambda r:(r[0],r[1],round(r[2]/5))
b={K(r):r for r in B};n=same=only=0;ds=[];st=0;t=0
for r in A:
    o=b.get(K(r))
    if not o:continue
    t+=1
    for i,p in r[3].items():
        if i in o[3]:
            q=o[3][i];ds.append(math.dist(p[:3],q[:3])-22*abs(r[2]-o[2]) if 0 else math.dist(p[:3],q[:3]));st+=p[3]!=q[3]
        else:only+=1
    only+=len(set(o[3])-set(r[3]))
ds.sort();N=len(ds) or 1
print('moments compared %d, animals %d, distance apart: middle %.2f m, 95%% %.2f, worst %.2f; different state %d; only on one side %d'%(t,len(ds),ds[N//2] if ds else 0,ds[int(N*.95)] if ds else 0,ds[-1] if ds else 0,st,only))
