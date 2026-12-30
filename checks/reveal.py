"""Direct checks of pair deletion on shifted ideals and bounds for arbitrary odds."""
import itertools, json, math, random
from fractions import Fraction as Q
from pathlib import Path
if not __debug__:raise SystemExit('Enable assertions.')
out=Path(__file__).resolve().parents[1]/'evidence'
def graph(b):
    labels=list(itertools.combinations(range(2*b),b))
    idx={v:i for i,v in enumerate(labels)}
    pred=[];edges=[]
    for i,x in enumerate(labels):
        e=[]
        for a in x:
            for j in range(a):
                if j not in x:
                    y=tuple(sorted((set(x)-{a})|{j}))
                    e.append(idx[y])
        assert all(j<i for j in e)
        pred.append(sum(1<<j for j in e))
        edges.extend((j,i) for j in e)
    return labels,pred,edges
def ideals(pred):
    forstart=[1]
    for i,mask in enumerate(pred[1:],1):
        forstart.extend([s|(1<<i) for s in forstart if (s&mask)==mask])
        if len(forstart)>40000: raise ValueError('too many')
    return forstart
def F(x):
    return math.log1p(x)+x*math.log1p(1/x) if x>0 else 0
def h(q):
    return 0 if q==0 or q==1 else -q*math.log(q)-(1-q)*math.log(1-q)
def checks(b):
    xs,pred,e=graph(b)
    masks=ideals(pred)
    bits=range(2*b)
    f=[sum(1<<i for i,x in enumerate(xs) if j in x) for j in bits]
    def edges(s):
        return sum((s&pred[i]).bit_count() for i in range(len(pred)) if (s>>i)&1)
    def H(s,k):
        m=s.bit_count()
        return sum(h((q&s).bit_count()/m) for q in f)/k
    count=0;worst=0;slack=0
    for s in masks:
        m=s.bit_count()
        e0=edges(s)
        assert e0==sum((s>>i&1)*(sum(x)-b*(b-1)//2) for i,x in enumerate(xs))
        v=2*e0/(b*b*m)
        diff=H(s,b)-F(v)
        assert diff>=-1.e-11
        slack+=diff<1e-10
        mass=survived=0
        J=J2=Hr=0.
        for a in f:
            for c in f:
                child=s & a & ~c
                if not child:continue
                count+=1
                m1=child.bit_count()
                mass+=m1
                survived+=edges(child)
                I=math.log(m/m1)
                J+=I*m1
                J2+=I*I*m1
                Hr+=H(child,b-1)*m1
        assert mass==b*b*m and survived==(b-1)**2*e0
        assert (b-1)*Hr<=b*J+1.e-8
        if v:
            g=math.log1p(1/v)
            assert J2<=g*J+16*v*g*mass+1e-9
        worst=max(worst,v*b)
    print(b,len(masks),count,slack,flush=True)
    return dict(b=b,ideals=len(masks),restrictions=count,entropy_equal=slack,max_scaled=worst)
def odds():
    rng=random.Random(30122026)
    result=[]
    for j in range(2,10):
        low=1e9
        for z in range(500):
            a=[rng.randrange(0,200) for i in range(j)]
            w=[rng.randrange(1,20) for i in range(j)]
            norm=sum(w)
            d=Q(sum(x*y for x,y in zip(a,w)),norm)
            if d==0:continue
            u=[Q(x,d)*(1 if z%2 else Q(rng.randrange(1,100),100)) for x in a]
            V=sum(w[i]*w[k]*min(u[i],u[k]) for i in range(j) for k in range(j))/norm**2
            diff=sum(b*F(float(x)) for b,x in zip(w,u))/norm-F(float(V))
            assert diff>=-1e-13
            low=min(low,diff)
        result.append(dict(atoms=j,minimum=low))
    return result
if __name__=='__main__':
    rows=[checks(b) for b in (2,3,4)]
    T=odds()
    (out/'reveal.json').write_text(json.dumps(dict(balanced=rows,odds=T),indent=2)+'\n',encoding='utf-8')
