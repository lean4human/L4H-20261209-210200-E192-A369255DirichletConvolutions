# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The two Sequence Machine Dirichlet convolution conjectures for OEIS A369255

## Original statement

    Prove that both convolution identities conjectured in the A369255 FORMULA note hold for every positive integer $n$:
    $$
    a(n)=\sum_{d\mid n} A(d)B(n/d),
    $$
    $$
    a(n)=\sum_{d\mid n} H(d)C(n/d).
    $$
    Here $a(n)=H(n)\bmod 2$. Both equalities are exact integer equalities.

## Source or original work

    OEIS A369255, entry by Antti Karttunen (24 January 2024). In his FORMULA note dated 14 November 2024, Karttunen attributes both convolution conjectures to Sequence Machine and reports agreement for the first $2^{20}$ terms.

## Definitions and assumptions

    All indices are positive integers, and $\sum_{d\mid n}$ ranges over the positive divisors of $n$. Let $\mu$ be the Möbius function. For $n\ge 1$, write $e_p=v_p(n)$ for the exponent of a prime $p$ in $n$. Define A038548 and its inverse Möbius transform A140773 by
    $$
    g(n)=\#\{d\ge 1:d\mid n,\ d^2\le n\},\qquad H(n)=\sum_{d\mid n}g(d).
    $$
    The parity sequence A369255 is $a(n)=H(n)\bmod 2$, the remainder in $\{0,1\}$. Define $A$, $B$ and $C$ to be A007875, A219009 and A355837, respectively, using the following prescriptions:
    $$
    A(n)=\#\{(r,s)\in\mathbb{Z}_{>0}^2:rs=n,\ r\le s,\ \gcd(r,s)=1\},
    $$
    $$
    B(n)=\sum_{d^4\mid n}\mu(n/d^4),
    $$
    $$
    C(n)=\prod_{p\mid n} 2(e_p\bmod 2)(-1)^{\lfloor(e_p+1)/2\rfloor}.
    $$
    The sum defining $B$ uses positive $d$, and the product defining $C$ ranges over distinct prime divisors. Its empty product gives $C(1)=1$. The divisor counts take values in $\mathbb{N}$, and the convolution sums are evaluated in $\mathbb{Z}$.
