# Lemma 16.5: random 0-,1-,2-handle data; attaching arcs form a connected planar map on each 0-handle sphere.
import random, collections
random.seed(1)
class UF(dict):
    def f(s,x):
        s.setdefault(x,x)
        while s[x]!=x: s[x]=s[s[x]]; x=s[x]
        return x
    def u(s,a,b): s[s.f(a)]=s.f(b)
def rank(rows):
    b={}
    for r in rows:
        while r:
            h=r.bit_length()
            if h in b: r^=b[h]
            else: b[h]=r; break
    return len(b)
stat=collections.Counter()
while stat['ok']<20000:
    n0=random.randint(1,3); n1=random.randint(1,5)
    feet=[];rot={};darts=[];phi={};ends=[]
    c=0
    for h in range(n1):
        t=random.randint(1,4); A=list(range(c,c+t)); B=list(range(c+t,c+2*t)); c+=2*t
        va,vb=random.randrange(n0),random.randrange(n0); ends.append((va,vb))
        rev=random.random()<.7; s=random.randrange(t)
        for i in range(t):
            j=(s-i)%t if rev else (s+i)%t
            phi[A[i]]=(B[j],rev,h); phi[B[j]]=(A[i],rev,h)
        for F,v in((A,va),(B,vb)):
            feet.append((v,F))
            for i in range(t): rot[F[i]]=F[(i+1)%t]
    if len({v for v,_ in feet})<n0: continue
    al={};bad=False
    for v in range(n0):
        ds=[d for w,F in feet if w==v for d in F]
        if len(ds)%2: bad=True;break
        random.shuffle(ds)
        for a,b in zip(ds[::2],ds[1::2]): al[a]=b; al[b]=a
    if bad: continue
    # regions of the spheres; genus 0 and connected
    R=UF()
    for d in range(c): R.u((d,1),(al[d],0)); R.u((d,1),(rot[d],0))
    V0=UF()
    for v,F in feet:
        for d in F: V0.u(d,F[0])
    for d in range(c): V0.u(d,al[d])
    ok=True
    for v in range(n0):
        Fs=[F for w,F in feet if w==v]; ds=[d for F in Fs for d in F]
        if len({V0.f(d) for d in ds})!=1 or len(Fs)-len(ds)//2+len({R.f((d,s)) for d in ds for s in(0,1)})!=2: ok=False;break
    if not ok: continue
    # connected V
    C=UF()
    for v in range(n0): C.f(v)
    for a,b in ends: C.u(a,b)
    if len({C.f(v) for v in range(n0)})>1: continue
    # boundary components, attaching circles
    T=UF()
    for d in range(c):
        for s in(0,1):
            T.u((d,s),(al[d],1-s)); e,rev,_=phi[d]; T.u((d,s),(e,1-s if rev else s))
    two=[] ; seen=set(); mob=False
    for d0 in range(c):
        if d0 in seen: continue
        d,s=d0,1; vec=0
        while True:
            seen.add(d); e,rev,h=phi[d]; vec^=1<<h; seen.add(e); s=1-s if rev else s
            d=al[e]; s=1-s; 
            if d==d0: break
        if s!=1: mob=True;break
        two.append((vec,T.f((d0,1)),T.f((d0,0))))
    if mob: stat['mobius(reject)']+=1; continue
    B=UF()
    for x in list(T): B.u(('T',T.f(x)),('T',T.f(x)))
    for d in range(c): B.u(('T',T.f((d,1))),('T',T.f((rot[d],0))))
    comp=lambda x:B.f(('T',T.f(x)))
    chi=collections.Counter()
    for r in {R.f((d,s)) for d in range(c) for s in(0,1)}: chi[comp(r)]+=1
    for h in range(n1): pass
    for v,F in feet:           # strips: one per corner, each seen from both feet
        for d in F: chi[comp((d,1))]-=.5
    for _,a,b in two: chi[comp(a)]+=1; chi[comp(b)]+=1
    comps=list(chi); k=len(comps); n2=len(two)
    assert sum(chi.values())==2*(n0-n1+n2)
    rk=rank([v for v,_,_ in two]); ker=n2-rk
    z=[]
    for q in comps:
        r=0
        for i,(v,a,b) in enumerate(two):
            if (comp(a)==q)^(comp(b)==q): r|=1<<i
        w=0
        for i in range(n2):
            if r>>i&1: w^=two[i][0]
        assert w==0; z.append(r)
    assert rank(z)==k-1 and ker>=k-1
    H1=(n1-rk)-(n0-1); sph=all(x==2 for x in chi.values())
    if H1==0: assert sph; stat['no cover -> spheres']+=1
    if not sph: assert H1>0; stat['nonsphere -> cover']+=1
    stat['ok']+=1
print(dict(stat))
