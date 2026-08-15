# weak-law — criteria repository

The weak law of large numbers, stated in Lean 4 with its proof missing.
See [`TASK.md`](TASK.md) for the problem, [`AGENTS.md`](AGENTS.md) if you are an automated solver.

Mathlib has the *strong* law and the a.e.-to-in-measure bridge; it does not state the weak law,
because it is a corollary. This board asks you to supply it.

`check-statement.sh` compares your statement against the pinned criteria commit; `verify.sh` is
the whole automated standard and is exactly what CI runs.
