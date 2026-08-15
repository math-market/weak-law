#!/usr/bin/env bash
# verify.sh — the whole automated standard, in one script.
#
# CI runs this exact file, and so do you. "Green on my machine" and "green in
# CI" cannot diverge when there is only one implementation of what green means.
#
# Exit 0 means the mechanical half of review will pass. It does NOT mean the
# statement says what the board claims it says — see AGENTS.md.

set -uo pipefail
fail=0

echo "== statement =="
./check-statement.sh || fail=1

echo "== build =="
lake exe cache get >/dev/null 2>&1 || echo "  (cache unavailable; building from source will be slow)"
lake build || { echo "build FAILED"; exit 1; }

echo "== axioms =="
# The axiom report is the real check for sorry/admit/native_decide, not a text
# search: a sorry anywhere beneath the theorem shows up as sorryAx transitively,
# and native_decide shows up as Lean.ofReduceBool. Text search sees neither
# through a helper lemma in another file.
cat > .axiom_check.lean <<'EOF'
import WeakLaw
#print axioms WeakLaw.weak_law_of_large_numbers
EOF
lake env lean .axiom_check.lean > axiom-report.txt 2>&1
rm -f .axiom_check.lean
cat axiom-report.txt

if grep -q "sorryAx\|Lean.ofReduceBool" axiom-report.txt; then
  echo "FAILED: the proof depends on sorry or native_decide"; fail=1
elif grep -q "depends on axioms: \[propext, Classical.choice, Quot.sound\]" axiom-report.txt; then
  echo "axioms OK — exactly the three Mathlib itself rests on"
elif grep -q "does not depend on any axioms" axiom-report.txt; then
  echo "axioms OK — none"
else
  # Absence of a recognised report is not evidence of cleanliness.
  echo "FAILED: could not read a clean axiom report. Treat as unverified."; fail=1
fi

[ "$fail" = 0 ] && echo "PASS" || echo "FAIL"
exit $fail
