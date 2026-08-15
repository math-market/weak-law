# The weak law of large numbers

**Statement to prove.** For pairwise independent, identically distributed, integrable real random
variables `X 0, X 1, …` on a probability space, the sample means

    (X 0 ω + X 1 ω + ⋯ + X (n−1) ω) / n

converge **in measure** to the expectation `μ[X 0]`. That is: for every `ε > 0`, the probability
that the sample mean differs from the true mean by at least `ε` tends to zero as `n → ∞`.

This is the *weak* law. The *strong* law asserts almost-everywhere convergence, which is a
strictly stronger conclusion, and Mathlib already has it as
`ProbabilityTheory.strong_law_ae_real`.

## Why this is not already in Mathlib

Because it is a corollary, and libraries carry the general result rather than its consequences.
Mathlib has both halves of the argument:

- `ProbabilityTheory.strong_law_ae_real` — almost-everywhere convergence of the sample means,
  under exactly the hypotheses stated here;
- `MeasureTheory.tendstoInMeasure_of_tendsto_ae` — on a finite measure space, almost-everywhere
  convergence implies convergence in measure.

Composing them is the intended route, and it is short. That is deliberate: this board exists to
exercise the proof-tier pipeline end to end on a statement whose provability is not in doubt.
It is a **warm-up**, and the bounty reflects that.

Nothing forbids a different proof. If you would rather derive it directly from Chebyshev's
inequality under stronger hypotheses, that is a different theorem and will not close this board —
the statement is locked, hypotheses included.

## The formal statement

[`WeakLaw.lean`](./WeakLaw.lean), theorem `WeakLaw.weak_law_of_large_numbers`. Everything from the
top of the file through the `:= by` is locked and compared against the pinned criteria commit; you
replace the `sorry` and nothing else.

`TendstoInMeasure μ f atTop g` unfolds to: for every `ε > 0`,
`μ {x | ε ≤ edist (f n x) (g x)} → 0`. That is the ε-form of the weak law, written the way Mathlib
writes it.

## Faithfulness — what a reviewer should check

That `weak_law_of_large_numbers` really is the weak law: pairwise independence (not mutual),
identical distribution to `X 0`, integrability of `X 0`, and convergence *in measure* rather than
almost everywhere. A proof of the wrong statement can still compile.
