# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Somos’s prime divisibility conjecture for OEIS A115047

## Original statement

    Let $a(3)=1$ and, for each integer $n>3$, define
    $$a(n)=\sum_{i=1}^{n-3}\frac{\binom{n-4}{i-1}\binom{n}{i+1}a(i+2)a(n-i)\,i(n-i-2)}{2(n-1)}.$$
    Is it true that for every prime $p\ge 3$ there exists an integer $k$ such that $a(p)=pk$?

## Source or original work

    Michael Somos, comment on OEIS A115047, 20 September 2014. The recurrence and initial value are given in the entry’s name.

## Definitions and assumptions

    The sequence starts at index three. Evaluate the recurrence in the rationals and interpret divisibility using an integer multiplier.
