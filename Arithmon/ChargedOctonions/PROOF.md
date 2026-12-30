# v0.8 — Minimal charged divisor and a strictly positive graph height
Date: 2026-12-29. Historical rank-four proof, retained for comparison. The shorter trace argument is now formalized in [NativeFirstWorldHeight.lean](NativeFirstWorldHeight.lean); see [README.md](README.md) for the current verification scope.
Source: [constantterm/gln, Challenge.lean](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean), commit 9924a353b78b2920c20fdf585ae0e302d6206451, Git blob 5fce885445240d6c0f0cdb621c71ea8cbc56a400. See v0.7 for the exact definitions and precise marked-basis powers.
 
**Later shorter route:** [TRACE_HEIGHT.md](TRACE_HEIGHT.md) derives the same matrix-height interval and minimum-charge theorem directly from the quadratic trace and static conjugacy to the inverse, and proves exact height for the scalar trace graph. The original matrix-extraction route is retained for comparison.

**Stage 9 sharpening:** [HALF_HEIGHT.md](HALF_HEIGHT.md) closes the height interval stated below: under the same conditions ht(G_f) = (d/2) log(2) exactly. The interval and its Lipschitz upper bound are kept in §5 as the original v0.8 argument.

## Result

Let a be the v0.7 sequence of n!/8 repeated blocks of A^(n!), A the left multiplication matrix of the prescribed unit q, in the marked integral basis of one of the 23 nonclosed lattices. For n≥8 use the factorial block form of RationalTraceBridge; smaller indices may be filled with identity matrices. Using n≥4 instead gives an eventually equal sequence, hence the same action by mat_congr. Let d=1 or 2 be the v0.2 seed's trace denominator exponent. For any model satisfying FirstWorld(Q) and any site s, put f=mat_s(a), G_f its unique graph, and D_0=d log(2) div(2).

**Theorem.** For a finitely supported real divisor combination E of the model's prime divisors (including the infinite spot),
    IsMorphism(f,E) iff E >= D_0.
In particular the least allowable divisor is exactly D_0, not just a sufficient bound. For an arbitrary divisor E of the model the necessary condition is ddeg((D_0-E)^+)=0. Using the source's volume Lipschitz theorem (11367), this is also sufficient. This is the natural order modulo degree-null positive divisors; do not identify two different raw divisors unless that order is faithful.

Moreover the existence of the model and its axioms force
    ht(G_f) = (d/2) log(2),
where the lower bound uses the model axioms alone (§5) and the matching upper bound is the swap-and-sum lemma of HALF_HEIGHT.md, which needs f and its inverse to be morphisms at D_0. The original v0.8 upper bound d log(2), from the separate volume Lipschitz theorem at 11367, is weaker and no longer needed. In the 7 closed markings, each of the v0.2 unit seeds has ht(G_f)=0 and least divisor 0. For the 15 d=1 nonclosed witnesses the graph height is (1/2) log(2), and for the 8 d=2 witnesses it is log(2). The lower bound, from the rank-four extraction below, is independent of archimedean coefficient costs. The three values 0, (1/2) log(2) and log(2) are distinct, so on these witnesses height alone separates the closed, d=1 and d=2 classes, as the minimum divisor does.

The results are for **the particular amplified sequences and marked witnesses**, not the original static tensor as a Lin.Sub or an identification of ATG P_v with this height. FirstWorld existence (14917–14918,16669) is a source theorem/assumption here, not independently proved or kernel-checked.

## 1. Composition and addition of charged morphisms, from Degrees.exact

Work in the Lin, Ranked, Degrees of FirstWorld; no World/packing, Places or extra locality hypothesis is needed. Use Mat.Integral's exact support criterion from 10600. Write h=ht, Dg(E)=ddeg(E), and deg_{D,E}(G)=vol((D,E),G)-h(G). The graph of an additive endomorphism u is functional, projects onto the entire source, and has rank one by rank_exact / rank_map (10390,10399). If it is Bdl, define the defect
    Delta(u,E) = -deg_{0,E}(G_u).
Graph membership is independent of twist; Bdl is a class closed under product, intersection, map and comap (10215–10248, Class definition in source). The exact inequality at 10620–10621 is the sole essential degree inequality below. For the bottom object ht=0: apply exact at zero twists to the zero map on the top Bdl object, then use ht_nonneg. For the full singleton object deg_E(top)=Dg(E) by rank_top, ht_top, vol_zero and vol_add. Projection of the graph onto the first coordinate at twist 0 is integral, onto, and injective on the graph; exact gives Delta>=0. Hence IsMorphism(u,E) means Bdl graph with Delta=0; not just a one-sided estimate of unspecified sign.

**Composition.** Suppose f,g have Bdl graphs. Form X=G_f x G_g with coordinates (x,y1,y2,z) and twists (0,D,D,D+E). Using vol_prod, ht_prod, and vol_add for the shifted rank-one second graph, its degree is
    deg X = -Delta(f,D)-Delta(g,E)+Dg(D).
The integer map y1-y2 to the singleton of twist D is integral and surjective on X, since the source of g ranges over M. Its kernel in X consists of (x,f(x),f(x),g(f(x))). Exact gives kernel degree at least -Delta(f,D)-Delta(g,E). Project it onto (x,z) with twists (0,D+E); this is integral and injective on the kernel, with image exactly G_(g f). Class closure gives Bdl throughout. Exact again implies
    Delta(g f,D+E) <= Delta(f,D)+Delta(g,E).

**Addition.** Use X=G_f x G_g with twists (0,D,0,E), impose x1=x2 by the integral, surjective map x1-x2 to twist 0, and project the kernel onto (x1,y1+y2). The projection is integral into twists (0,D join E), and injective on the kernel because the input determines both outputs. The two exact inequalities give
    Delta(f+g,D join E) <= Delta(f,D)+Delta(g,E).
These statements hold even for negative twists and positive defects. In particular IsMorphism is closed under composition (add twists) and addition (join twists). Negation is composition with the neutral -identity. A larger twist preserves IsMorphism by exact for the identity integer map on the graph with enlarged output twist.

**Identity calibration.** The constant identity sequence has SizeLe 0, hence ht(G_id)=0 and Bdl. Its graph is the diagonal ker(fst-snd); vol_diagonal (10618–10619) gives
    Delta(id,F)=Dg((-F)^+).
Thus Id at twist F is a morphism iff its negative part has zero degree. For a finite prime combination F, this is equivalent to all coefficients being nonnegative, because the positive div(v) have pairwise disjoint support and degree one (10793–10797). Negative twists cannot be thrown away.

## 2. A scalar with a signed, exactly calibrated twist

Write c=d log(2), P=c div(2), Q=c div(infinity). Prime disjointness and normalization give P meet Q=0 and Dg(P)=Dg(Q)=c.
Let S(n)=2^(-d n!) I_(n!), and let S^(-1)(n)=2^(d n!) I_(n!). Both are admissible, including all small indices. Their precise SizeLe bounds are P-Q and Q-P respectively, since Spot.abs on Q is the usual p-adic absolute value and ordinary absolute value at infinity (14577–14584). These are **signed** bounds. Applying mat_morphism (14893) gives defect zero at those respective twists. The ring map and eventual congruence give inverse actions. In particular composing any IsMorphism(mat(S),F) with mat(S^-1) yields Dg((P-Q-F)^+)=0. Also the defect inequalities imply Delta(mat(S),F) >= Dg((P-Q-F)^+) for arbitrary F when the graph is Bdl. For F=0 this gives ht(G_S)>=c; the v0.7 upper morphism and the Lipschitz theorem give ht(G_S)<=c, hence ht(G_S)=c. This scalar calibration is not merely an assumed lower bound on coefficients.

## 3. Integral half-rank extraction, for every power m

**Stage 5 refinement:** [BOUNDED_EXTRACTION.md](BOUNDED_EXTRACTION.md) replaces the polynomial $7c$ archimedean bound below by a linear-size construction with archimedean coefficient $c$, without changing the subsequent degree conclusions. The original proof is retained for comparison.

Use v0.7's all-power proof for the actual A. The integer matrix M_m=2^(md) A^m has determinant 2^(8md), reduction of rank four mod 2 equal to that of M_1, and all entries bounded in absolute value by H_m=2*2^(md). Pick a fixed set J of four columns independent mod 2 in M_1. They remain independent for every m. Let C_m be the resulting 8-by-4 columns of M_m.

The gcd of its 4-by-4 maximal minors is one. Indeed some minor is odd by independence, and the gcd divides det(M_m) by Laplace expansion along J, a pure power of two. There are at most 70 minors. This is a genuine primitivity argument, not the assertion that some minor is +/-1.

For integer values b_1,...,b_k with gcd 1 and max absolute value H, choose a nonzero b_i; start with any Bezout coefficients, then reduce all other coefficients modulo |b_i| and compensate the i-th coefficient. The resulting integer coefficients have magnitude <= k H+1. Apply this to the 4-by-4 minors, bounded by 24 H_m^4. For row subsets R let P_R select those rows. Form
    U_m^0 = sum_R z_R adj(P_R C_m) P_R,
where the z_R are the bounded Bezout coefficients. Then U_m^0 C_m=I_4 exactly, because the adjugate formula yields each minor times I_4. Each entry of U_m^0 is bounded by 70*(70*24 H_m^4+1)*6 H_m^3 <= 706020 H_m^7 (H_m>=1).

Pad U_m^0 with four zero rows to obtain U_m of dimension 8, and let V be the fixed integer 8-by-8 selector which sends the first four coordinate basis vectors to the chosen columns J and the remainder to zero. Then
    U_m A^m V = 2^(-md) P_4,    P_4=diag(I_4,0).
For W the permutation matrix swapping the two four-dimensional halves,
    U_m A^m V + W U_m A^m V W^-1 = 2^(-md) I_8.
This replaces a naive sum of 64 individual coefficients by **two complementary half-rank terms**.

Repeat all matrices as n!/8 blocks with m=n!, n>=4; fill earlier indices harmlessly. The U sequence is admissible and has SizeLe twist C_inf=7c div(infinity): integers give no finite-place expansion, and the uniform polynomial bound gives the archimedean rate <=7c. The selectors, W and W^-1 have zero bound. Identities hold eventually, which is exactly enough by mat_congr. Apply the composition and addition lemmas at the same site. For arbitrary E,
    Delta(mat(S), E+C_inf) <= 2 Delta(f,E).
No division by a merely nonzero odd integer sequence in Large, no localization or inverse of a random numerator, has been assumed.

## 4. Necessity of the minimal divisor

If f is a morphism at E the preceding inequality shows mat(S) is a morphism at E+C_inf. Compose with mat(S^-1) at Q-P, and use the identity calibration:
    Dg((P-C_inf-Q-E)^+)=0.                         (A)

We also need the nonnegative coordinates of E. With block matrix units E_ij repeated statically, every scalar sequence of an entry a_ij of A^(n!) is represented by
    sum_k E_(k,i) a E_(j,k) = a_ij I,
eventually. All units are neutral at twist zero. The composition and addition lemma imply every entry action is a morphism at E. The Leibniz determinant polynomial consists of products of eight entries and signed sums. Composition adds their charges, sums join charges all equal to 8E, and negation is neutral. It produces the identity scalar action because det(A^(n!))=1. Hence Dg((8E)^-)=0, thus
    Dg(E^-)=0.                                      (B)
The necessary condition on all non-2 places is therefore not assumed from the determinant of an abstract graph; it follows from the actual ring extraction and exact degree inequalities.

P meet (C_inf+Q)=0, so P=0 join (P-C_inf-Q). In any real vector lattice,
    (P-E)^+ <= E^- + (P-C_inf-Q-E)^+.
By positivity and linearity of Dg, (A),(B) give Dg((P-E)^+)=0. If E is a finite prime combination this says exactly E_v>=P_v at every spot. Conversely E>=P implies IsMorphism by the v0.7 SizeLe P bound and monotonicity of twists. This proves the claimed least divisor on the whole finite prime-divisor span. For arbitrary E with Dg((P-E)^+)=0, let E'=E join P. Then IsMorphism(f,E'), and the absolute difference of the two graph volumes at (0,E') and (0,E) is at most Dg(E'-E)=0 by 11367. Therefore IsMorphism(f,E) as well. This last extension relies on the stated volume Lipschitz theorem, not a tacit strict degree positivity assumption.

For a closed seed, v0.7 has SizeLe 0. The entry and determinant argument gives (B) for any admitted E, so 0 is the least finite-prime combination; ht(G_f)=0 by vol_zero and ht_nonneg. No rank-four extraction needed.

## 5. Quantitative height lower bound

Now put E=0 in section 3, not assuming IsMorphism(f,0). Its defect is exactly ht(G_f). Compose the inequality with mat(S^-1), which has defect zero, and evaluate the diagonal identity:
    c = Dg((P-C_inf-Q)^+)
      = Delta(id,C_inf+Q-P)
      <= Delta(mat(S),C_inf)
      <= 2 ht(G_f).
Disjointness of the archimedean and 2-adic prime divisors is essential: shrinking the bound at 2 cannot be compensated by increased cost at infinity. For the upper bound, IsMorphism(f,P) gives ht(G_f)<=vol((0,P),G_f), and the difference from vol((0,0),G_f)=0 is <=Dg(P)=c by 11367. Hence c/2 <= height <= c from this section alone; HALF_HEIGHT.md improves the upper bound to c/2, so height = c/2. The lower bound is **a lower bound on the model graph's actual height**, not only a lower bound on a selected coefficient norm, and it excludes zero even if graph-divisor order has degree-null ambiguities.

The exact graph height c/2 for A is not proved in this file: it is the Stage 9 result of HALF_HEIGHT.md, an ordinary derivation under the same conditions. Neither square-root norms, ATG P_v, nor physics constants follow. The lower bound is not a finite-test inference: the exact finite checks certify the input rank-four condition, after which the recurrence and extraction argument cover all powers.

## 6. Reproduction and controls

Run from the full v0.8 bundle:
    python gln_minimal_divisor.py
    python gln_half_rank_audit.py
Both use Python 3.12.16 and SymPy 1.14.0, archived v0.2 witnesses, and exact integer/Fraction arithmetic. The second runs the first as well. 23 seeds times 16 powers m=1..12,24,120,720,5040 = 368 exact primitive numerator, determinant, bounded Bezout and half-rank left-inverse identities (240 at d=1,128 at d=2); mod-2 rank four persists. The maximum minors needed before gcd reached one was 32. Nonprimitive negative controls: 368 doubled numerator vectors admit no Bezout contraction to 1, plus 23 doubled 8-by-4 matrices admit no integral left inverse. Three literal 24-by-24 coefficient extraction identities pass. Results are logged, and all v0.1–0.7 source and result files unchanged. No enormous factorial block matrices are needed beyond the literal 24-dimensional check. The original v0.8 replay did not compile Lean; the finite and abstract Lean checks on this branch are separate.
