#!/usr/bin/env python3
"""Exact finite controls for v0.8; proof of morphism inequalities is in addendum.
No giant n! x n! matrix is materialized; each repeated block is identical.
"""
import json, math
from fractions import Fraction
from itertools import product
from pathlib import Path
from collections import Counter
import sympy as s
from replay import P,rref_basis,rank_mod,mm,det
from height_growth import multiply

def xgcd_iter(a,b):
    sa,sb=1 if a>=0 else -1,1 if b>=0 else -1
    a,b=abs(a),abs(b)
    x,y,u,v=1,0,0,1
    while b:
        q,a,b=a//b,b,a%b
        x,y,u,v=u,v,x-q*u,y-q*v
    return a,sa*x,sb*y

def bezout_bounded(vals):
    pivot=next(i for i,a in enumerate(vals) if a)
    H=max(map(abs,vals)); M=abs(vals[pivot])
    g=0; coeff=[]
    for a in vals:
        g0,x,y=xgcd_iter(g,a)
        coeff=[x*c for c in coeff]+[y]
        g=g0
        # The remaining entries can be ignored once gcd is 1.
        if g==1:
            coeff.extend([0]*(len(vals)-len(coeff)));break
    if g!=1:return None
    for j in range(len(vals)):
        if j!=pivot:coeff[j]%=M
    num=1-sum(coeff[j]*a for j,a in enumerate(vals) if j!=pivot)
    assert num%vals[pivot]==0
    coeff[pivot]=num//vals[pivot]
    assert sum(a*b for a,b in zip(vals,coeff))==1
    assert max(map(abs,coeff)) <= len(vals)*H+1
    return coeff

def mpow(A,m):
    R=[[int(i==j) for j in P] for i in P]
    while m:
        if m&1:R=mm(R,A)
        A=mm(A,A);m//=2
    return R

data=json.load(open('results/height_growth.json'))
cnt=Counter(); extra=0; controls=0
for row in data['rows']:
    d=row['d']
    if not d:continue
    q=tuple(Fraction(*z) for z in row['q'])
    B=s.Matrix(rref_basis(tuple(row['code']))).T/2
    L=s.Matrix.hstack(*(s.Matrix(multiply(q,tuple(Fraction(i==j) for i in P))) for j in P))
    A=B.inv()*L*B
    assert A.det()==1
    X=2**d*A
    assert all(a.q==1 for a in X)
    X=[[int(X[i,j]) for j in P] for i in P]
    assert rank_mod(X,2)==4
    for m in list(range(1,13))+[math.factorial(n) for n in range(4,8)]:
        M=mpow(X,m)
        vals=[a for r in M for a in r]
        assert math.gcd(*vals)==1
        assert rank_mod(M,2)==4
        assert max(map(abs,vals))<=2*2**(d*m)
        assert det(M)==2**(8*d*m)
        c=bezout_bounded(vals)
        assert c is not None
        # exact scalar identity after extracting all entries and contracting
        assert Fraction(sum(x*y for x,y in zip(c,vals)),2**(d*m))==Fraction(1,2**(d*m))
        assert max(map(abs,c))<=129*2**(d*m)
        cnt[d]+=1
        if m==math.factorial(7):extra+=1
        # Make a nonprimitive numerator. A false positive would manufacture 1.
        assert bezout_bounded([2*v for v in vals]) is None
        controls+=1
assert cnt=={1:240,2:128} and extra==23 and controls==368
# Check the coefficient extraction rule on one concrete repeated dimension-24 block.
row=next(r for r in data['rows'] if r['d'])
B=s.Matrix(rref_basis(tuple(row['code']))).T/2
q=tuple(Fraction(*z) for z in row['q'])
L=s.Matrix.hstack(*(s.Matrix(multiply(q,tuple(Fraction(i==j) for i in P))) for j in P))
A=(B.inv()*L*B)**24
AA=s.diag(A,A,A)
for i,j in [(0,0),(1,3),(7,6)]:
    result=s.zeros(24)
    for k in P:
        U=s.zeros(8); V=s.zeros(8); U[k,i]=1; V[j,k]=1
        result+=s.diag(U,U,U)*AA*s.diag(V,V,V)
    assert result==A[i,j]*s.eye(24)
print("PASS: exact primitive numerators, Bezout identities and determinant controls",dict(cnt))
print("PASS: nonprimitive negative controls",controls,"largest m",math.factorial(7),"seeds",extra)
print("PASS: three literal dimension-24 coefficient extraction identities")
