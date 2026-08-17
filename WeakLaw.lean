/-
Copyright (c) 2026 AletheAI Inc. All rights reserved.
Released under Apache 2.0 license.

# The weak law of large numbers — locked statement

This file is the specification for the Problem Market task "The weak law of
large numbers, in Lean". A submission closes the `sorry` below, keeping the
statement verbatim.

Mathlib has the *strong* law (`ProbabilityTheory.strong_law_ae_real`) and a
bridge from almost-everywhere convergence to convergence in measure
(`MeasureTheory.tendstoInMeasure_of_tendsto_ae`), but it does not state the
weak law — precisely because it is a corollary. The trust surface is therefore
the statement itself: there are no definitions of ours to audit.
-/
import Mathlib.Probability.StrongLaw
import Mathlib.MeasureTheory.Function.ConvergenceInMeasure

namespace WeakLaw

open MeasureTheory Filter Finset ProbabilityTheory
open scoped Topology ProbabilityTheory
open scoped Function -- required for the scoped `on` notation

variable {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}

/-- **The weak law of large numbers.**

For pairwise independent, identically distributed, integrable real random
variables, the sample means converge *in measure* to the expectation.

In words: for every `ε > 0`, the probability that the sample mean differs from
the true mean by at least `ε` tends to zero. -/
theorem weak_law_of_large_numbers [IsProbabilityMeasure μ]
    (X : ℕ → Ω → ℝ)
    (hmeas : ∀ i, AEStronglyMeasurable (X i) μ)
    (hint : Integrable (X 0) μ)
    (hindep : Pairwise ((· ⟂ᵢ[μ] ·) on X))
    (hident : ∀ i, IdentDistrib (X i) (X 0) μ μ) :
    TendstoInMeasure μ (fun n ω => (∑ i ∈ range n, X i ω) / n) atTop
      (fun _ => μ[X 0]) := by
  -- Compose the strong law (a.e. convergence of the sample means, Etemadi's
  -- pairwise-independent version) with the a.e.⇒in-measure bridge on a finite
  -- measure space. This is exactly the route Mathlib uses internally for the
  -- Lᵖ law (`strong_law_Lp`).
  refine tendstoInMeasure_of_tendsto_ae (fun n => ?_)
    (strong_law_ae_real X hint hindep hident)
  -- the sample means are a.e.-strongly-measurable: a finite sum of the `X i`
  -- (each a.e.-strongly-measurable by hypothesis) divided by the constant `n`.
  · fun_prop

end WeakLaw
