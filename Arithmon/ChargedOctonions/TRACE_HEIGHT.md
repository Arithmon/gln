# Stage 6 — Trace calibration and a shorter proof of the minimum charge

Date: 2026-12-29. Historical mathematical derivation. The corresponding trace and graph-height results are now formalized in [NativeFirstWorldHeight.lean](NativeFirstWorldHeight.lean). The finite replay itself does not verify the native degree axioms.

The earlier rank-four integral extraction is still valid and gives
a stronger arithmetic matrix statement. But **neither it nor the
determinant expansion is needed for the minimum-charge and graph-height
results** in PROOF.md. The quadratic algebra already suffices.

## 1. Scalar calibration without assuming inverses in Large

Use the defect laws and identity calibration in PROOF.md §§1–2.
Write $c=d\log 2$, $P=c\,\mathrm{div}(2)$ and
$F=c\,\mathrm{div}(\infty)$. Put $Q_m=2^{dm}$.
Consider any eventually defined scalar sequence $z_m=b_m/Q_m$,
where $b_m$ is an odd integer and $|b_m|\le 2Q_m$. Here and below
the actual Large sequences have $m=n!$ and entries multiplied by
the appropriate identity matrix; finite initial indices are harmless.

The sequence $z$ is admissible and has SizeLe $P$. There is no
reason for its inverse to be admissible: the odd prime divisors
of the numerators may vary with $m$. Instead choose integer coefficients
$x_m,y_m$ with

$$x_m b_m+y_m Q_m=1,\quad
|x_m|\le Q_m/2,\quad |y_m|\le Q_m+1.$$

Indeed choose $x_m$ as a centered inverse of $b_m$ modulo $Q_m$,
and use $y_m=(1-x_m b_m)/Q_m$. Both integer scalar sequences
are admissible with SizeLe $F$, and

$$x_m z_m+y_m=Q_m^{-1}.$$

Let $h$ denote the action at the chosen site of $z$, and $S$ that
of the scalar $Q_m^{-1}$. Composition and addition of charged
graphs give

$$\Delta(S,F+(E\vee0))\le\Delta(h,E)$$

for any divisor $E$. The scalar inverse $Q_m$ is admissible with
signed twist $F-P$ (this inverse is a genuine pure dyadic scalar,
not $z^{-1}$). Composing with it gives

$$\mathrm{ddeg}\big((P-2F-(E\vee0))^+\big)
 \le \Delta(h,E).$$

At $E=0$ the left side is exactly $c$, since $P\wedge F=0$.
Thus $\mathrm{ht}(G_h)\ge c$. SizeLe $P$ and the volume
Lipschitz theorem give the opposite bound. Consequently

$$\boxed{\mathrm{ht}(G_h)=c.}$$

This is an exact height for the graph of the scalar sequence in
any FirstWorld(Q) model; it is not merely the limsup of a coefficient
norm. The proof uses no rank-four condition, matrix Smith form,
or unverified inverse of a varying odd integer in Large.

## 2. Static rational conjugacy of the actual matrices to their inverses

Let $A$ be one of the marked left multiplication matrices and
$t=u/2^d$ its reduced trace ($u$ odd and $|t|<2$).
We have $A^2-tA+I=0$. The polynomial $X^2-tX+1$ is irreducible
over Q because its discriminant is negative. Hence Q^8 is a
four-dimensional vector space over the corresponding quadratic field,
with the class of $X$ acting by $A$.

Choose a basis $v_1,\ldots,v_4$ over that field. In the rational
basis $(v_1,Av_1,\ldots,v_4,Av_4)$, the blocks of $A$ are
companion matrices

$$\begin{pmatrix}0&-1\\1&t\end{pmatrix}.$$

Conjugation on the quadratic field has rational blocks
$J=\begin{pmatrix}1&t\\0&-1\end{pmatrix}$ in the same basis.
Conjugating back gives a *fixed* rational matrix $B$ such that
$B^2=I$ and $BAB=A^{-1}$. Therefore $BA^mB=A^{-m}$ for every
positive $m$. The replay below constructs $B$ for each of the
23 actual witnesses rather than just assuming a basis exists.

Repeating fixed rational $B$ in the factorial-sized blocks makes
it an admissible sequence of SizeLe zero: denominators involve
only finitely many primes and every local bound is fixed, independent
of $n!$. At small sizes put identity. Its action $b$ is a neutral
involution by the ring-map and eventual congruence axioms.
Thus, if $f=\mathrm{mat}_s(A^{n!})$ and $g=f^{-1}$, the two
compositions $g=bfb$ and $f=bgb$ give

$$\Delta(g,E)=\Delta(f,E)$$

for every divisor $E$; both graphs are Bdl by the native morphism
axiom at a sufficient SizeLe twist.

## 3. Reduced trace and the minimum divisor

The scalar trace sequence $s_m$ satisfies

$$A^m+A^{-m}=s_m I_8,\qquad
s_0=2,\ s_1=t,\ s_{m+1}=t s_m-s_{m-1}.$$

The recurrence is a consequence of the quadratic relation.
The numbers $b_m=Q_m s_m$ satisfy
$b_0=2$, $b_1=u$ and $b_{m+1}=u b_m-2^{2d} b_{m-1}$.
In particular $b_m$ is odd for every positive $m$.
The unit octonion norm (or the two complex unit-modulus roots
of the quadratic) gives $|s_m|\le2$. Thus §1 applies to the
actual reduced trace sequence, and gives its graph exact height $c$.

The additive law and the static conjugacy now give, with $h=f+g$,

$$\Delta(h,E)\le2\Delta(f,E),\qquad
\mathrm{ht}(G_h)=c.$$

At zero twist this proves $\mathrm{ht}(G_f)\ge c/2$.
The previous SizeLe $P$ upper bound on the actual matrix sequence
and volume Lipschitz theorem give $\mathrm{ht}(G_f)\le c$.
[HALF_HEIGHT.md](HALF_HEIGHT.md) (Stage 9) sharpens this upper bound to $c/2$,
hence $\mathrm{ht}(G_f)=c/2$. At zero twist the coordinate swap alone already
gives $\Delta(g,0)=\Delta(f,0)$; the existing proof uses the conjugator $J$ only for the
arbitrary twists $E$ of the minimum-charge argument below.

For minimum charge, assume $\Delta(f,E)=0$. Then also
$\Delta(g,E)=0$, so composition $gf=\mathrm{id}$ gives
$\mathrm{ddeg}(E^-)=0$ directly (no determinant expansion).
The scalar contraction in §1 yields
$\mathrm{ddeg}((P-2F-(E\vee0))^+)=0$.
In a real vector lattice,
$E\vee0=E+E^-$ and $P=0\vee(P-2F)$ by disjoint support.
Positive-part subadditivity implies

$$
(P-E)^+
\le E^-+(P-2F-E)^+
\le 2E^-+(P-2F-(E\vee0))^+.
$$

Both terms on the right have zero divisor degree, so
$\mathrm{ddeg}((P-E)^+)=0$. For a finite prime-divisor combination
this says $E\ge P$. Sufficiency is the same monotonicity and
volume-Lipschitz argument as PROOF.md §4, since the actual
amplified matrix has SizeLe $P$. Thus the prior conclusions
survive with strictly fewer arithmetic hypotheses:

* exact height of the scalar reduced-trace graph is $d\log 2$;
* matrix graph height equals $(d/2)\log 2$, with the lower bound proved here
  and the upper bound in HALF_HEIGHT.md: $0$, $\tfrac12\log 2$ and $\log 2$ for
  the closed, $d=1$ and $d=2$ classes;
* the least finite-prime divisor for the matrix action is $P$.

The first is a new exact graph-height calibration; the latter two
are a simplification of the previous conditional result. The exact
matrix graph height is a Stage 9 result (HALF_HEIGHT.md), not a
consequence of this file alone. All statements are conditional
on the same native FirstWorld degree axioms as PROOF.md. This proof
does not identify the original signed trilinear tensor with a
native Lin.Sub or an automorphy result.

## 4. Replay and formalization boundary

From Arithmon/ChargedOctonions/replay:

    python gln_trace_height_audit.py

Exact replay checks a rational involution for all 23 witnesses,
base conjugacy, and for all 368 powers (m=1..12,24,120,720,5040)
the scaled conjugacy, actual trace numerator, parity, real bound,
and scalar Bezout with controlled coefficients. Doubling each
numerator makes its gcd with $Q_m$ nontrivial, a negative control.
The finite tests support the actual hypotheses; the all-power
argument above is deductive. No giant factorial block matrices
and no non-dyadic scalar inverse in Large are used.

This reduces the native Lean goal substantially: the already
kernel-checked quadratic recurrence in KernelRecurrence.lean and
WitnessPowerResidue.lean is the relevant arithmetic input.
One need not formalize the new bounded rank-four extraction
or use ActualExtraction.lean to establish the main minimum
charge theorem by this route. The scalar contraction, static
rational conjugacy (generic quadratic basis), eventual SizeLe
statements and defect laws still require a native formalization.

## 5. Stage 7 kernel arithmetic

The scalar integer argument is now proved in `ScalarContraction.lean` with core Lean: parity lifting constructs dyadic Bezout coefficients, and a quadratic energy identity proves the uniform size bound from the positive discriminant gap. The Lean proof uses noncentered bounds $|x|\le Q$, $|y|\le 2Q+1$, which give the identical SizeLe coefficient. `WitnessTraceContraction.actual_trace_numerator_all_powers` connects this to the 23 stored actual traces and is universal in the exponent. The 23 concrete scaled rational conjugators are kernel-checked as list-matrix equalities in `TraceConjugacyCertificate.lean`. Native Matrix transfer, eventual factorial block action and actual degree calculus remain open. No model-dependent height theorem is yet formally checked.
