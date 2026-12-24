"""CP_PL_model_check.md, Lemma P2: noncrossing matchings A, B on 2k points of a circle
whose union is one circle are related by exactly k-1 band moves as in the proof."""
def ncm(p):
    if not p: yield frozenset(); return
    a=p[0]
    for i in range(1,len(p),2):
        for x in ncm(p[1:i]):
            for y in ncm(p[i+1:]): yield x|y|{(a,p[i])}
def circles(A,B):
    m=[{},{}]
    for i,M in enumerate((A,B)):
        for a,b in M: m[i][a]=b; m[i][b]=a
    seen=set(); c=0
    for s in m[0]:
        if s in seen: continue
        c+=1; x=s
        while x not in seen:
            y=m[0][x]; seen|={x,y}; x=m[1][y]
    return c
def crossing(M):
    return any(a<c<b<d or c<a<d<b for a,b in M for c,d in M)
bad=tot=0
for k in range(1,8):
    n=0
    for A in ncm(list(range(2*k))):
        for B in ncm(list(range(2*k))):
            if circles(A,B)!=1: continue
            n+=1; pts=list(range(2*k)); X,Y=set(A),set(B); mv=0
            while len(pts)>2:
                j=next(i for i in range(len(pts)-1) if (pts[i],pts[i+1]) in Y)
                p,q=pts[j],pts[j+1]
                e=next(x for x in X if p in x); f=next(x for x in X if q in x)
                if e==f: bad+=1; break
                r=e[0]+e[1]-p; s=f[0]+f[1]-q
                X-= {e,f}; X|={(p,q),(min(r,s),max(r,s))}; mv+=1
                if crossing(X): bad+=1
                X-={(p,q)}; Y-={(p,q)}; pts=[z for z in pts if z not in(p,q)]
                if circles(X,Y)!=1: bad+=1
            if mv!=k-1 or X!=Y: bad+=1
    tot+=n; print("k =",k,"pairs:",n)
print("checked",tot,"failures",bad)
