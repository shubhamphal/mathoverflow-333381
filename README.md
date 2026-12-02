# $\Omega$-Periodic Modules over Connected Representation-Infinite Self-Injective Algebras (MathOverflow 333381)

Unconditional universe-polymorphic Lean 4 affirmative resolution of
[MathOverflow question 333381](https://mathoverflow.net/questions/333381) (*"$\Omega$-periodic
modules in selfinjective algebras"*, posed by René Marczinzik on June 6, 2019), together with an
unbounded-dimension strengthening, the full representation-type dichotomy, and a standalone AMS
LaTeX paper.

## Main Results

Let $K$ be any field (of arbitrary characteristic, not assumed algebraically closed) and let $A$ be
a connected finite-dimensional left self-injective (quasi-Frobenius) $K$-algebra (not assumed
symmetric, weakly symmetric, or of finite Nakayama order). A finitely generated non-projective left
$A$-module $M$ is *$\Omega$-periodic* if $\Omega^d(M) \cong M$ for some $d \ge 1$, where $\Omega$ is
the Heller syzygy operator (equivalently, for indecomposable $M$, if $M$ occurs at both ends of an
exact finitely generated projective resolution of positive length $d$).

Developing Fitting's lemma, Krull–Schmidt, characteristic-free idempotent lifting and minimal
projective covers, quasi-Frobenius module duality, almost split sequences over arbitrary fields
(including the standard projective-injective bridge sequences
$0 \to J(A) P \to (J(A) P / \mathrm{soc}(P)) \oplus P \to P / \mathrm{soc}(P) \to 0$), Horseshoe
syzygy invariance of almost split sequences, the Harada–Sai lemma, central-idempotent splitting, and
Auslander's bounded-length theorem completely from scratch, we prove uniformly across every universe
level `Type u`:

1. **`Mathoverflow333381.mathoverflow_333381`**: If $A$ is connected and representation-infinite and
   admits a finitely generated indecomposable $\Omega$-periodic left $A$-module, then $A$ admits
   infinitely many pairwise non-isomorphic finitely generated indecomposable $\Omega$-periodic left
   $A$-modules.
2. **`Mathoverflow333381.mathoverflow_333381_unbounded_finrank`**: Under the same hypotheses, for
   every $B \in \mathbb{N}$ there exists a finitely generated indecomposable $\Omega$-periodic left
   $A$-module $N$ with $\dim_K N > B$ (even when $A$ has infinite-order Nakayama automorphism, as in
   Liu–Schulz algebras, or non-weakly-symmetric radical-square-zero projective-injective bridges).
3. **`Mathoverflow333381.selfinjective_omegaPeriodic_dichotomy`**: For any connected
   finite-dimensional left self-injective $K$-algebra $A$ admitting a finitely generated
   indecomposable $\Omega$-periodic left $A$-module, either $A$ admits such modules of arbitrarily
   large $K$-dimension, or $A$ is representation-finite and every non-projective finitely generated
   indecomposable left $A$-module is $\Omega$-periodic.

All theorems use strictly standard axioms `[propext, Classical.choice, Quot.sound]` (zero `sorry`,
zero custom axioms, zero `decide` tactic or `native_decide`, zero `maxHeartbeats` overrides) and
only ten elementary fine-grained Mathlib imports (with no category-theory, tensor-product, or
derived-functor imports).

## Repository Layout

- `Challenge.lean` — concise human-auditable statement module (93 lines).
- `Solution.lean` — re-exports `Mathoverflow333381` for mechanical verification by `lake comparator`.
- `Mathoverflow333381.lean` — complete self-contained Lean 4 formalization (6,882 lines).
- `paper/mathoverflow_333381.tex`, `paper/mathoverflow_333381.pdf` — standalone 13-page AMS LaTeX paper and compiled PDF.
- `comparator.json` — `lake comparator` verification specification (3 exported theorems).
- `formalization.yaml` — structured provenance, source alignment, and AI-assistance metadata.
- `LICENSE` — Apache License 2.0.

## Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate)
for registration at [https://submit.palomar-registry.org/](https://submit.palomar-registry.org/).
