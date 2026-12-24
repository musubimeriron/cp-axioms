# Theorem 17.16: c essential in F  <=>  c is odd against some cocycle of F, or c lifts to a double
# cover in which a lift is odd against some cocycle.  F: random orientable surface from a ribbon graph with
# some boundary circles filled by 2-handles; c: a boundary curve of a connected sub-ribbon-graph.
import random, itertools, collections
random.seed(3)
class UF(dict):
    def f(s,x):
        s.setdefault(x,x)
        while s[x]!=x: x=s[x]
        return x
    def u(s,a,b): s[s.f(a)]=s.f(b)
def faces(rot):
    nx={r[i]:r[(i+1)%len(r)] for r in rot.values() for i in range(len(r))}
    seen=set();W=[]
    for d in nx:
        w=[];c=d
        while c not in seen: seen.add(c);w.append(c);c=nx[(c[0],-c[1])]
        if w: W.append(w)
    return W
def inspan(rows,t):
    b={}
    def rd(r):
        while r and r.bit_length() in b: r^=b[r.bit_length()]
        return r
    for r in rows:
        r=rd(r)
        if r: b[r.bit_length()]=r
    return rd(t)==0
st=collections.Counter()
while st['tested']<20000:
    nv=random.randint(1,3); m=random.randint(1,6); ends={e:(random.randrange(nv),random.randrange(nv)) for e in range(m)}
    rot={v:[] for v in range(nv)}
    for e,(a,b) in ends.items():
        rot[a].insert(random.randint(0,len(rot[a])),(e,1)); rot[b].insert(random.randint(0,len(rot[b])),(e,-1))
    g=UF(); [g.f(v) for v in range(nv)]; [g.u(a,b) for a,b in ends.values()]
    if len({g.f(v) for v in range(nv)})>1: continue
    W=faces(rot); fill=[random.random()<.6 for _ in W]
    if random.random()<.3: fill=[True]*len(W)
    # connected subgraph
    S=[e for e in ends if random.random()<.5]
    if not S: continue
    Vs={v for e in S for v in ends[e]}; g=UF(); [g.f(v) for v in Vs]; [g.u(*ends[e]) for e in S]
    if len({g.f(v) for v in Vs})>1: continue
    rs={v:[d for d in rot[v] if d[0] in S] for v in Vs}; B=faces(rs)
    ib={d:i for i,w in enumerate(B) for d in w}
    # outer pieces
    O=UF(); chi=collections.Counter()
    node=lambda v,d: ('v',v) if v not in Vs else ('b',ib[next(rot[v][(rot[v].index(d)+k)%len(rot[v])] for k in range(1,len(rot[v])+1) if rot[v][(rot[v].index(d)+k)%len(rot[v])][0] in S)])
    items=[]
    for i in range(len(B)): O.f(('b',i)); items.append((('b',i),0))
    for v in range(nv):
        if v not in Vs: O.f(('v',v)); items.append((('v',v),1))
    for e,(a,b) in ends.items():
        if e not in S:
            x,y=node(a,(e,1)),node(b,(e,-1)); O.u(x,y); items.append((x,-1))
    openf=collections.Counter()
    for w,fl in zip(W,fill):
        d=w[0]
        if d[0] in S:
            # face corner at d, just clockwise of dart d: boundary curve of the subgraph that contains d
            x=('b',ib[d])
        else: x=node(ends[d[0]][0 if d[1]==1 else 1],d)
        if fl: items.append((x,1))
        else: openf[x]+=1
    X=collections.Counter(); 
    for x,k in items: X[O.f(x)]+=k
    op=collections.Counter()
    for x,k in openf.items(): op[O.f(x)]+=k
    chiF=nv-m+sum(fill); assert chiF==sum(X.values())+len(Vs)-len(S)
    ci=random.randrange(len(B)); c=B[ci]; r=O.f(('b',ci))
    nb=sum(1 for i in range(len(B)) if O.f(('b',i))==r)
    if nb>1: ess=True; kind='nonseparating'
    else:
        x2=chiF-X[r]; b2=sum(op.values())-op[r]+1; b1=op[r]+1
        ess=not((X[r]==1 and b1==1) or (x2==1 and b2==1)); kind='separating essential' if ess else 'inessential'
    vec=lambda w: __import__('functools').reduce(lambda a,d:a^(1<<d[0]),w,0)
    FF=[w for w,fl in zip(W,fill) if fl]
    odd=not inspan([vec(w) for w in FF],vec(c)); how='F' if odd else None
    if not odd:
        for eps in range(1,1<<m):
            if any(bin(eps&vec(w)).count('1')%2 for w in FF): continue
            def lift(w,i):       # strips of the cover: 2e+i, i = sheet of the start
                r=0
                for e,s in w:
                    k=eps>>e&1
                    if s==1: r^=1<<(2*e+i); i^=k
                    else: i^=k; r^=1<<(2*e+i)
                return r
            if not inspan([lift(w,i) for w in FF for i in(0,1)],lift(c,0)): odd=True;how='cover';break
    assert odd==ess,(rot,fill,S,c,ess,odd)
    st['tested']+=1; st[kind]+=1; st['detected in '+str(how)]+=1
print(dict(st))
