# A fixed-core exclusion for Erdős Problem 1052

Lean proves that a unitary perfect number cannot have exponents 2 at the prime 3 and e ≥ 2 at the prime 5, with exponent at most one at every other odd prime. All binary exponents are covered. This is partial progress on the finiteness problem.

The final theorem is `Erdos1052FixedCore.no_unitary_perfect_fixed_core` in [erdos-1052-kernel-caps.lean](erdos-1052-kernel-caps.lean). It uses the upstream `Erdos1052.IsUnitaryPerfect`. The exponent split is in [erdos-1052-all-exponents.lean](erdos-1052-all-exponents.lean). The proof checks 13 exact rational graph comparisons, including the ten possible small exceptional pairs.

The sources and axiom audit use Lean 4.33.1 and [Formal Conjectures at 9097e2f](https://github.com/google-deepmind/formal-conjectures/tree/9097e2f90e66d2f6244209cb1c07f7120d17ec53), whose Mathlib dependency is pinned to `0df444a360eaa60ab8c11dca51a86af692955474`. The final audit reports `propext`, `Classical.choice`, and `Quot.sound`.

## Replay

Use a checkout of the pinned Formal Conjectures revision with its Lake dependencies installed. Set `CORE_SOURCE` to the absolute path of this folder. Run the following from the Formal Conjectures checkout in Bash.

```bash
formal="$PWD"
build="$(mktemp -d)"
mkdir -p "$build/FormalConjectures/ErdosProblems"
lake build +FormalConjecturesUtil
lean_bin="$(lake env which lean)"
dependencies="$(lake env printenv LEAN_PATH)"
export LEAN_PATH="$build:$dependencies"
"$lean_bin" --root="$formal" -o "$build/FormalConjectures/ErdosProblems/1052.olean" \
  "$formal/FormalConjectures/ErdosProblems/1052.lean" || exit
for module in \
  erdos-1052-fixed-core \
  erdos-1052-small-binary \
  erdos-1052-child-paths \
  erdos-1052-finite-certificate \
  erdos-1052-geometric-tail \
  erdos-1052-leaf-packing \
  erdos-1052-path-integration \
  erdos-1052-exception-path-removal \
  erdos-1052-completion-eligibility \
  erdos-1052-large-leaf-tails \
  erdos-1052-leaf-table-link \
  erdos-1052-graph-table-bound \
  erdos-1052-completion-table-integration \
  erdos-1052-small-binary-integration \
  erdos-1052-forced-table-cases \
  erdos-1052-paired-table-case \
  erdos-1052-ordinary-table-case \
  erdos-1052-all-exponents \
  erdos-1052-kernel-caps
do
  "$lean_bin" --root="$CORE_SOURCE" -o "$build/$module.olean" "$CORE_SOURCE/$module.lean" || exit
done
```
