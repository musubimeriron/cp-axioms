# Lemma 17.4: random connected planar 0-,1-handle surfaces; run the reduction of the proof literally
# and test the boundary words: (1) signs in 0.3, (2) xy / x,y after cutting, (3) relation of all boundary words via H1,
# (4) every closed word dies modulo boundary words by the substitution of 2.4.
import random
random.seed(2)
def bwords(rot,ends):
    # dart (e,+1) at start of e, (e,-1) at end; faces of the ribbon graph
    nx={}
    for v in rot:
        for i,d in enumerate(rot[v]): nx[d]=rot[v][(i+1)%len(rot[v])]
    seen=set();W=[]
    for d in nx:
        if d in seen: continue
        w=[];c=d
        while c not in seen:
            seen.add(c); w.append(c); c=nx[(c[0],-c[1])]
        W.append(tuple(w))
    W+= [()]*sum(1 for v in rot if not rot[v])
    return W
def red(w):
    s=[]
    for a in w:
        if s and s[-1]==(a[0],-a[1]): s.pop()
        else: s.append(a)
    while len(s)>1 and s[0]==(s[-1][0],-s[-1][1]): s=s[1:-1]
    return tuple(s)
canon=lambda w: min([w[i:]+w[:i] for i in range(len(w))] or [()])
inv=lambda w: tuple((e,-s) for e,s in reversed(w))
def conn(vs,ends):
    p={v:v for v in vs}
    def f(x):
        while p[x]!=x:x=p[x]
        return x
    for a,b in ends.values(): p[f(a)]=f(b)
    return len({f(v) for v in vs})
n=0;nonsep=sep=0
while n<20000:
    nv=random.randint(1,5); m=random.randint(0,7); ends={e:(random.randrange(nv),random.randrange(nv)) for e in range(m)}
    rot={v:[] for v in range(nv)}
    for e,(a,b) in ends.items():
        rot[a].insert(random.randint(0,len(rot[a])),(e,1)); rot[b].insert(random.randint(0,len(rot[b])),(e,-1))
    if conn(range(nv),ends)>1: continue
    W=bwords(rot,ends)
    if nv-m+len(W)!=2: continue
    n+=1
    # every closed walk dies by the algorithm of 2.1-2.4
    walk=[];v0=v=random.randrange(nv)
    for _ in range(12):
        if rot[v]: d=random.choice(rot[v]); walk.append(d); v=ends[d[0]][1 if d[1]==1 else 0]
    # close up
    from collections import deque
    q=deque([(v,())]);vis={v}
    while q:
        u,pth=q.popleft()
        if u==v0: break
        for d in rot[u]:
            t=ends[d[0]][1 if d[1]==1 else 0]
            if t not in vis: vis.add(t); q.append((t,pth+(d,)))
    walk=tuple(walk)+pth
    R={k:list(x) for k,x in rot.items()};E=dict(ends)
    while E:
        W=bwords(R,E); prog=False
        for e in list(E):
            occ=[(i,j,W[i][j][1]) for i in range(len(W)) for j in range(len(W[i])) if W[i][j][0]==e]
            assert len(occ)==2 and occ[0][2]==-occ[1][2]          # 0.3
            E2={k:x for k,x in E.items() if k!=e}; R2={k:[d for d in x if d[0]!=e] for k,x in R.items()}
            W2=sorted(canon(w) for w in bwords(R2,E2)); others=[w for i,w in enumerate(W) if i not in(occ[0][0],occ[1][0])]
            if occ[0][0]==occ[1][0]:
                sep+=1; assert conn(range(nv),E2)>1                 # 0.1
                w=W[occ[0][0]]; j=[o for o in occ if o[2]==1][0][1]; w=w[j:]+w[:j]; k=w.index((e,-1))
                assert W2==sorted(canon(u) for u in others+[w[1:k],w[k+1:]])  # 1.4
            else:
                nonsep+=1; assert conn(range(nv),E2)==1             # 0.2
                g=lambda s:[W[o[0]][o[1]:]+W[o[0]][:o[1]] for o in occ if o[2]==s][0]
                x,y=g(1)[1:],g(-1)[1:]
                assert W2==sorted(canon(u) for u in others+[x+y])     # 1.3
                if not prog: prog=(R2,E2,e,x)
        if not prog: assert red(walk)==(); break                     # 2.1
        R,E,e,x=prog
        walk=tuple(a for d in walk for a in ((inv(x) if d[1]==1 else x) if d[0]==e else (d,)))  # 2.4
    assert red(walk)==()
print("surfaces",n,"nonseparating cuts",nonsep,"separating cuts",sep,"all assertions hold")
