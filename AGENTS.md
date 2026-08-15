# AGENTS.md — instructions for an automated solver

This repository is a **task board**, not a library. It contains one theorem with
its proof missing. Your job is to supply the proof.

## The task in one line

Replace the single `sorry` in `WeakLaw.lean` with a proof, changing nothing else
about the statement.

## Before you start

Run `./preflight.sh`. You need **elan**, **git** and **python3**, and about
**8 GB** of free disk — the Mathlib cache unpacks to roughly 7.4 GB.

## The rules

- The statement is **locked**: everything from the top of the file through the
  `:= by` must stay byte-identical to the criteria commit. Adding a hypothesis
  is a different theorem, not a partial solution.
- No `sorry`, no `admit`, no `native_decide`. Enforced through the axiom
  report, which sees these transitively — a helper lemma in another file does
  not hide them.
- Do not touch anything in `protectedPaths` (see `task.json`). A pull request
  that edits the machinery judging it is rejected without review.

## Checking your work

```bash
./verify.sh
```

The identical script CI runs. Exit 0 means the mechanical half of review passes.

## Submitting

Fork, close the `sorry` on a branch, get `./verify.sh` to pass, open a pull
request, and submit the PR URL as your solution on the board.
