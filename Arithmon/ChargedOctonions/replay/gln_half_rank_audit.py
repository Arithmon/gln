#!/usr/bin/env python3
"""Rank-four extraction and negative controls for quantitative graph-height bound."""
from itertools import combinations
# Import also runs the scalar/Smith pilot. This is intentional.
from gln_minimal_divisor import *

I4=[[int(i==j) for j in range(4)] for i in range(4)]
def adj(A):
    return [[(-1)**(i+j)*det([[A[r][c] for c in range(4) if c!=i] for r in range(4) if r!=j]) for j in range(4)] for i in range(4)]

def left_inverse(C):
    R=list(combinations(P,4))
    minors=[]
    for rows in R:
        minors.append(det([C[i] for i in rows]))
        if math.gcd(*minors)==1:break
    z=bezout_bounded(minors)
    if z is None:return None
    U=[[0]*8 for _ in range(4)]
    for coeff,rows in zip(z,R):
        if not coeff:continue
        Adj=adj([C[i] for i in rows])
        for i,j in product(range(4),repeat=2):
            U[i][rows[j]]+=coeff*Adj[i][j]
    assert mm(U,C)==I4
    H=max(abs(x) for r in C for x in r)
    assert max(abs(x) for r in U for x in r)<=706020*H**7
    return U,len(minors)

counts=Counter(); max_minors=0; negative=0
for row in data['rows']:
    d=row['d']
    if not d:continue
    q=tuple(Fraction(*z) for z in row['q'])
    B=s.Matrix(rref_basis(tuple(row['code']))).T/2
    L=s.Matrix.hstack(*(s.Matrix(multiply(q,tuple(Fraction(i==j) for i in P))) for j in P))
    X=2**d*(B.inv()*L*B)
    X=[[int(X[i,j]) for j in P] for i in P]
    J=next(J for J in combinations(P,4) if rank_mod([[r[j] for j in J] for r in X],2)==4)
    V=[[int(k<4 and i==J[k]) for k in P] for i in P]
    for m in list(range(1,13))+[math.factorial(n) for n in range(4,8)]:
        M=mpow(X,m)
        C=[[r[j] for j in J] for r in M]
        assert rank_mod(C,2)==4
        U,num=left_inverse(C)
        max_minors=max(max_minors,num)
        Ufull=U+[[0]*8 for _ in range(4)]
        P4=[[int(i==j and i<4) for j in P] for i in P]
        assert mm(mm(Ufull,M),V)==P4
        # Complementary half of the same scalar identity.
        W=[[int(i==(j^4)) for j in P] for i in P]
        Pother=mm(mm(W,P4),W)
        assert [[P4[i][j]+Pother[i][j] for j in P] for i in P]==[[int(i==j) for j in P] for i in P]
        counts[d]+=1
        if m==1:
            assert left_inverse([[2*c for c in r] for r in C]) is None
            negative+=1
assert counts=={1:240,2:128} and negative==23
print('PASS: rank-four integral left inverses and complementary extraction',dict(counts))
print('PASS: nonprimitive rank-four controls',negative,'maximum minors used',max_minors)
