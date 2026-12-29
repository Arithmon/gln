# Stage 5 — Linear archimedean growth of an integral half-rank left inverse

Date: 2026-12-29. Ordinary exact proof and independent finite replay; not yet
a kernel-checked bound. The previous kernel theorem
`ActualExtraction.actual_power_left_inverse` supplies the existence input;
the construction below also gives a direct existence proof. No native
GLn theorem or model definition is modified.

## Uniform bound for all powers

Let $Q=2^{dm}$, $M=Q A^m$ and $G$ be the perfect Gram matrix of
the marked basis. Set

$$N=G^{-1}M^T G=Q A^{-m},\qquad D=Q^2.$$

Both $M,N$ are integer matrices, and $MN=NM=D I_8$. The equalities
follow from $M^T G M=D G$. In the actual 23 witnesses the marked
basis vectors have Euclidean norm one, and their coordinate functionals
have Euclidean norm at most two (checked exactly by the diagonal entries
of $B^TB$ and $B^{-1}(B^{-1})^T$, respectively). Since $A$ and
its inverse preserve this Euclidean norm in the physical coordinates,

$$\max_{ij}|M_{ij}|,\ \max_{ij}|N_{ij}|\le 2Q$$

for **every** positive $m$.

Fix the four column indices $J=(j_1,\ldots,j_4)$ and complementary
ordered indices $K=(k_1,\ldots,k_4)$. Write $C=M_{*,J}$. Since
the same odd minor $b=\det(PC)$ persists at all positive powers,
an integral left inverse $U_0$ of $C$ exists. Alternatively, without
using any full determinant, set $U_1=\operatorname{adj}(PC)P$ and
$U_2=N_{J,*}$. Then $U_1 C=b I_4$, $U_2 C=D I_4$.
The integer $b$ is odd, so it is coprime to $D=2^{2dm}$;
a two-coefficient Bezout relation gives $U_0=xU_1+yU_2$.

Now define $T=U_0M$. Its $J$-columns are exactly $I_4$.
For each row $i$ and complementary index $k\in K$, choose the integer

$$h_{ik}=\left\lfloor\frac{T_{ik}+D/2}{D}\right\rfloor.$$

Let $H$ be the resulting four-by-four matrix, with rows indexed by
1 through 4 and columns by $K$. Put

$$U=U_0-H N_{K,*}.$$

It is integral. Because $N_{K,*}M$ has only the $D I_4$ entries
in the K-columns, the matrix $R=UM$ has unchanged $J$-columns
$I_4$ and centered complementary entries in $[-D/2,D/2)$.
In particular $UC=I_4$ and

$$DU=RN.$$

There is one unit entry and at most four entries of absolute value
at most $D/2$ in each row of $R$. Consequently

$$|U_{ij}|\le (D^{-1}+2)\max_{ab}|N_{ab}|
 \le 4Q+2/Q\le 5Q.$$

This bound is independent of the size of the starting left inverse.
No modular inverse in a large-matrix ring, Smith normal form, or
unproved control on the initial Bezout coefficients is required.

## Consequence for the existing conditional FirstWorld argument

Repeat padded $U$ in $n!/8$ diagonal blocks, taking $m=n!$ for
$n\ge4$, and use zero at smaller sizes. The entries are ordinary
integers, so the finite-place absolute values are at most one.
The archimedean absolute values are at most $5e^{c n!}$,
where $c=d\log 2$. This is Admissible (for example with the
archimedean majorant $c+\log 5$) and satisfies the **actual**
native SizeLe definition with archimedean coefficient $c$:
for every $c'>c$, eventually $\log5\le(c'-c)n!$.
The finite-place coefficients are all zero. See
`GaussianModel/Foundations/ChargedBits/LargeMatrices.lean`
at the pinned base 9924a353b78b2920c20fdf585ae0e302d6206451.

The two complementary scalar extractions in PROOF.md §3 therefore
work with $C_\infty=c\,\mathrm{div}(\infty)$, in place of
$7c$ (all minors) or $11c$ (two adjugates). Neither the
conditional minimum divisor nor the interval
$c/2\le\mathrm{ht}(G_f)\le c$ changes, because those arguments
use the disjointness of the archimedean and dyadic supports. This
is a sharper *upper bound* on the cost of the constructed extraction,
not a new lower bound on that cost or an exact graph-height claim.
The all-power argument, eventual block identities, and SizeLe
interpretation above are ordinary mathematics; they are not yet
kernel-checked against the native FirstWorld modules.

## Replay

From Arithmon/ChargedOctonions/replay:

    python gln_bounded_inverse_audit.py

Exact replay: all 23 actual witnesses at m=1..12,24,120,720,5040
(368 cases: 240 d=1 and 128 d=2). Checks both Gram-scaled inverse
identities, both basis norm inequalities, fixed odd minor, Bezout
identity, centered complementary coordinates, integral left
inverse and 5Q bound. Doubling the selected columns is a negative
control in all 368 cases: the former identity becomes 2I and the
matrix is zero modulo 2, precluding any integral left inverse.
No large repeated block is allocated. The largest observed
max-entry(U)/Q is 2.0 to displayed precision; it is not asserted
as the proved bound. Python 3.12.16 and SymPy 1.14.0.
