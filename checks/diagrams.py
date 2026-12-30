"""Check chamber encodings on complete rectangles, including ties."""
from itertools import combinations_with_replacement
from collections import defaultdict
import json, math
from pathlib import Path
if not __debug__:raise SystemExit('Enable assertions.')
out=Path(__file__).resolve().parents[1]/'evidence'
def key(part,r,b,L):
    cols=[sum(x>=j+1 for x in part) for j in range(b)]
    S=[x for x in part if x>=L]
    T=[x for x in cols if x>=L]
    s,t=len(S),len(T)
    if s+t>=L:return
    mu=tuple(x-t for x in part[s:] if x>t)
    full=sorted([(-x,'A') for x in S]+[(-x,'B') for x in T])
    word=''.join(c for _,c in full)
    offset=[word[i:].count('BA') for i in range(len(word))]
    z=tuple(-e[0]-L-v for e,v in zip(full,offset))
    assert min(z,default=0)>=0 and sorted(z,reverse=True)==list(z)
    assert sum(part)==sum(z)+sum(offset)+L*(s+t)-s*t+sum(mu)
    return (mu,word),z
def test(r,b,L):
    allkeys=defaultdict(dict)
    mixed=edges=count=ties=0
    for v in combinations_with_replacement(range(b+1),r):
        x=v[::-1]
        q=key(x,r,b,L)
        if q is None:continue
        count+=1
        g,z=q
        assert z not in allkeys[g]
        allkeys[g][z]=x
        if 'A' in g[1] and 'B' in g[1]:
            mixed+=1
            ties+=any(g[1][i:i+2]=='AB' and z[i]==z[i+1] for i in range(len(z)-1))
    for group in allkeys.values():
        for z,x in group.items():
            for i,d in enumerate(z):
                if d>(z[i+1] if i+1<len(z) else 0):
                    prev=z[:i]+(d-1,)+z[i+1:]
                    y=group[prev]
                    assert all(a<=c for a,c in zip(y,x)) and sum(y)==sum(x)-1
                    edges+=1
    print(r,b,L,count,len(allkeys),mixed,ties,edges,flush=True)
    return dict(r=r,b=b,L=L,diagrams=count,groups=len(allkeys),mixed=mixed,ties=ties,covers=edges)
def lex(b,r,m):
    total=prefix=lower=0
    u=b;j=r;k=m
    while k:
        assert k<=math.comb(u+j,j)
        if k==math.comb(u+j,j):
            lower+=k*j*(2*b-u)
            total+=k*(j*(2*b-u)+2*prefix)
            break
        first=math.comb(u+j-1,j-1)
        if k<=first:
            prefix+=b-u
            j-=1
        else:
            lower+=first*(j-1)*(2*b-u)
            total+=first*((j-1)*(2*b-u)+2*(prefix+b-u))
            k-=first;u-=1
    return total,lower
def lex_checks():
    count=0
    for b in range(1,11):
        for r in range(1,b+1):
            from itertools import combinations
            t=0
            l=0
            for m,x in enumerate(combinations(range(b+r),r),1):
                t+=2*sum(x)-r*(r-1)
                while l<r and m>=math.comb(b+l+1,b):l+=1
                full,lower=lex(b,r,m)
                assert t==full and t>=lower>=m*b*(l-2)
                count+=1
    return count
if __name__=='__main__':
    rows=[test(r,b,L) for r,b in [(6,8),(8,8),(8,10),(10,10)]
          for L in (3,5,7)]
    counts={n:sum(x[n] for x in rows) for n in ('diagrams','groups','mixed','ties','covers')}
    counts['lex']=lex_checks()
    print(counts)
    (out/'diagrams.json').write_text(json.dumps(dict(rectangles=rows,totals=counts),indent=2)+'\n',encoding='utf-8')
