# Lean verification of the nine-factor exclusion

For every positive integer satisfying `Erdos1052.IsUnitaryPerfect`, the number of distinct odd prime divisors differs from nine. Each prime may occur to any positive exponent. The paper and its integer census give a separate verification. [Computer-assisted argument](erdos-1052-nine-odd-components.md)

The theorem `Erdos1052Nine.no_nine_odd_bases` passed the Lean 4.33.1 kernel. It uses the upstream definition by proper unitary divisors. The argument derives the exact product balance, sorts the nine odd prime powers, proves that the binary exponent lies between 8 and 511, and proves that the search covers each possible next component. Thirty local Lean modules implement the kernel proof. The printed axioms are `propext`, `Classical.choice` and `Quot.sound`. [Formal theorem](erdos-1052-nine-exclusion.lean) · [Search and soundness](erdos-1052-nine-driver.lean)

At every step, each active prime has certified primality and divides the current numerator. Missing hints weaken the pruning, and the search verifies its proposed upper bound before using it. The Pocklington checker comes from an archived OEIS proof. Factor data from the repeated-17 work shorten several expensive branches. A separate compiler-assisted theorem and the Python census provide further replays. [OEIS proof source](https://github.com/lefttosolve2/open-math-agents/blob/670a2804450e064ba937a2dec0091ef7dc103ace/proofs/OeisA38771.conjecture2.R1.H1.R1.H3.lean) · [Compiler-assisted version](erdos-1052-nine-native.lean)

## Replay in the pinned environment

Use Lean 4.33.1, Mathlib commit `0df444a360eaa60ab8c11dca51a86af692955474` and formal-conjectures commit `9097e2f90e66d2f6244209cb1c07f7120d17ec53`. The replay takes the directory containing the extracted `lean-4.33.1-*` distribution and the `mathlib4` and `formal-conjectures` checkouts with compiled dependencies. Give it an empty build directory for a clean run. It compiles the official problem module, then the local dependencies and requested theorem, and prints the theorem's axioms. Some declarations presenting open questions in the official problem module have placeholders. The printed dependencies identify precisely what the exclusion uses. [Mathlib revision](https://github.com/leanprover-community/mathlib4/commit/0df444a360eaa60ab8c11dca51a86af692955474) · [Upstream problem definition](https://github.com/google-deepmind/formal-conjectures/blob/9097e2f90e66d2f6244209cb1c07f7120d17ec53/FormalConjectures/ErdosProblems/1052.lean)

```text
python -B drafts/erdos-1052-nine-lean-replay.py --runtime PATH_TO_PINNED_RUNTIME --build BUILD_DIRECTORY --jobs 3 erdos-1052-nine-exclusion
```
