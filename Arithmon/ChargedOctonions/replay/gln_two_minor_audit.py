#!/usr/bin/env python3
"""Alternative rank-half extraction: one odd minor and the full dyadic determinant.
The proof of existence is a two-coefficient Bezout identity. This audit uses the
exact Gram inverse to avoid computing an enormous full adjugate explicitly.
"""
import json, math
from fractions import Fraction
from itertools import combinations
from collections import Counter
import sympy as s
from replay import P,rref_basis,rank_mod,mm,det
from height_growth import multiply
from gln_minimal_divisor import mpow  # also independently replays the numerator controls

I4=[[int(i==j) for j in range(4)] for i in range(4)]
def adj4(A):
    return [[(-1)**(i+j)*det([[A[r][c] for c in range(4) if c!=i] for r in range(4) if r!=j]) for j in range(4)] for i in range(4)]
def trans(A):return list(map(list,zip(*A)))
def arr(A):return [[int(a) for a in r] for r in A.tolist()]
def sc(a,A):return [[a*x for x in r] for r in A]
def plus(A,B):return [[x+y for x,y in zip(r,t)] for r,t in zip(A,B)]

data=json.load(open('results/height_growth.json'))
counts=Counter()
for row in data['rows']:
    d=row['d']
    if not d:continue
    q=tuple(Fraction(*z) for z in row['q'])
    B=s.Matrix(rref_basis(tuple(row['code']))).T/2
    L=s.Matrix.hstack(*(s.Matrix(multiply(q,tuple(Fraction(i==j) for i in P))) for j in P))
    X=arr(2**d*(B.inv()*L*B))
    G=2*B.T*B
    assert G.det()==1
    GG=arr(G);Gi=arr(G.inv())
    J=next(J for J in combinations(P,4) if rank_mod([[r[j] for j in J] for r in X],2)==4)
    R=next(R for R in combinations(P,4) if det([[X[i][j] for j in J] for i in R])%2)
    for m in list(range(1,13))+[math.factorial(n) for n in range(4,8)]:
        M=mpow(X,m);C=[[r[j] for j in J] for r in M]
        minor=[C[i] for i in R];b=det(minor);D=2**(8*d*m)
        assert b%2==1
        H=max(abs(x) for r in M for x in r)
        U1=[[0]*8 for _ in range(4)]
        ad=adj4(minor)
        for i,j in ((i,j) for i in range(4) for j in range(4)):
            U1[i][R[j]]=ad[i][j]
        assert mm(U1,C)==sc(b,I4)
        # adj(M)=D M^-1 = 2^(6dm) G^-1 M^T G
        fullAdj=sc(2**(6*d*m),mm(mm(Gi,trans(M)),GG))
        U2=[fullAdj[j] for j in J]
        assert mm(U2,C)==sc(D,I4)
        x=pow(b,-1,D);y=(1-x*b)//D
        assert x*b+y*D==1
        U=plus(sc(x,U1),sc(y,U2))
        assert mm(U,C)==I4
        # D<=8!H^8, |b|<=4!H^4, |x|<=D, |y|<=|b|+1
        assert max(abs(z) for r in U for z in r)<= (math.factorial(8)*math.factorial(3)+(math.factorial(4)+1)*math.factorial(7))*H**11
        counts[d]+=1
assert counts=={1:240,2:128}
print('PASS: fixed odd minors, two-coefficient Bezout and integral half-rank left inverses',dict(counts))
