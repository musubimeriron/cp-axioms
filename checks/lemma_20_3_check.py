# Lemma 20.3: orientable V built from 0-,1-,2-handles; if H^1(V;Z)=0 (every Z-cocycle is a coboundary) then
# every integral 2-cycle is an integral combination of the classes of the boundary components.
import random, collections
random.seed(4)
class UF(dict):
    def f(s,x):
        s.setdefault(x,x)
        while s[x]!=x: s[x]=s[s[x]]; x=s[x]
        return x
    def u(s,a,b): s[s.f(a)]=s.f(b)
def rk(M,p):
    M=[[a%p for a in r] for r in M]; r=0
    for c in range(len(M[0]) if M else 0):
        q=next((i for i in range(r,len(M)) if M[i][c]),None)
        if q is None: continue
        M[r],M[q]=M[q],M[r]; v=pow(M[r][c],-1,p); M[r]=[a*v%p for a in M[r]]
        for i in range(len(M)):
            if i!=r and M[i][c]: k=M[i][c]; M[i]=[(a-k*b)%p for a,b in zip(M[i],M[r])]
        r+=1
    return r
BIG=1000003; st=collections.Counter()
while st['tested']<20000:
    n0=random.randint(1,3); n1=random.randint(1,5); feet=[];rot={};phi={};ends=[];c=0
    for h in range(n1):
        t=random.randint(1,4); A=list(range(c,c+t)); B=list(range(c+t,c+2*t)); c+=2*t
        va,vb=random.randrange(n0),random.randrange(n0); ends.append((va,vb)); s=random.randrange(t)
        for i in range(t): j=(s-i)%t; phi[A[i]]=(B[j],h,1); phi[B[j]]=(A[i],h,-1)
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
    R=UF();V0=UF()
    for d in range(c): R.u((d,1),(al[d],0)); R.u((d,1),(rot[d],0)); V0.u(d,al[d])
    for v,F in feet:
        for d in F: V0.u(d,F[0])
    ok=True
    for v in range(n0):
        Fs=[F for w,F in feet if w==v]; ds=[d for F in Fs for d in F]
        if len({V0.f(d) for d in ds})!=1 or len(Fs)-len(ds)//2+len({R.f((d,s)) for d in ds for s in(0,1)})!=2: ok=False;break
    if not ok: continue
    C=UF()
    for v in range(n0): C.f(v)
    for a,b in ends: C.u(a,b)
    if len({C.f(v) for v in range(n0)})>1: continue
    B=UF()
    for d in range(c):
        B.u((d,1),(rot[d],0))
        for s in(0,1): B.u((d,s),(al[d],1-s)); B.u((d,s),(phi[d][0],1-s))
    two=[];seen=set()
    for d0 in range(c):
        if d0 in seen: continue
        d=d0; vec=[0]*n1
        while True:
            seen.add(d); e,h,sg=phi[d]; seen.add(e); vec[h]+=sg; d=al[e]
            if d==d0: break
        two.append((vec,B.f((d0,1)),B.f((d0,0))))
    n2=len(two); M=[v for v,_,_ in two]; r=rk(M,BIG)
    if (n1-r)-(n0-1)!=0: continue                      # H^1(V;Z) != 0
    comps=sorted({B.f((d,s)) for d in range(c) for s in(0,1)})
    Z=[[(a==q)-(b==q) for _,a,b in two] for q in comps]
    for z in Z: assert all(sum(z[i]*M[i][h] for i in range(n2))==0 for h in range(n1))   # cycles
    assert n2-r==len(comps)-1                           # rank of the cycles
    for p in (2,3,5,7,11,BIG): assert rk(Z,p)==len(comps)-1   # saturated: no index p
    st['tested']+=1; st['k>=2']+=len(comps)>=2; st['torsion H1']+=any(rk(M,p)<r for p in(2,3,5,7))
print(dict(st))
