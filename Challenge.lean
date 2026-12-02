module

public import Mathlib.Algebra.Module.Injective
public import Mathlib.Algebra.Module.Projective
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.RingTheory.Finiteness.Defs

@[expose] public section

namespace Mathoverflow333381

universe u

/-- A ring `A` is connected if it is nontrivial and has no nontrivial central idempotents. -/
def IsConnectedRing (A : Type u) [Ring A] : Prop :=
  Nontrivial A ∧ ∀ e : A, e * e = e → (∀ a : A, e * a = a * e) → e = 0 ∨ e = 1

/-- A module `M` is indecomposable if it is nontrivial and has no nontrivial direct-sum
decomposition. -/
def IsIndecomposable (A : Type u) [Ring A] (M : Type u) [AddCommGroup M] [Module A M] : Prop :=
  Nontrivial M ∧ ∀ P Q : Submodule A M, IsCompl P Q → P = ⊥ ∨ Q = ⊥

/-- `A` is representation-infinite: there exist infinitely many pairwise non-isomorphic finitely
generated indecomposable left `A`-modules. -/
def IsRepInfinite (A : Type u) [Ring A] : Prop :=
  ∃ (Ms : ℕ → Type u) (_ : ∀ i, AddCommGroup (Ms i))
    (_ : ∀ i, Module A (Ms i)) (_ : ∀ i, Module.Finite A (Ms i)),
    (∀ i, IsIndecomposable A (Ms i)) ∧
    ∀ i j, i ≠ j → IsEmpty (Ms i ≃ₗ[A] Ms j)

/-- A finitely generated non-projective `A`-module `M` is `Ω`-periodic if `Ω^d(M) ≃ₗ[A] M` for
some `d ≥ 1`, witnessed by a periodic finitely generated projective resolution of length `d`. -/
def IsOmegaPeriodic (A : Type u) [Ring A] (M : Type u) [AddCommGroup M] [Module A M] : Prop :=
  ¬ Module.Projective A M ∧
  ∃ (d : ℕ) (_ : 0 < d)
    (K : Fin (d + 1) → Type u) (_ : ∀ i, AddCommGroup (K i))
    (_ : ∀ i, Module A (K i)) (_ : ∀ i, Module.Finite A (K i))
    (P : Fin d → Type u) (_ : ∀ i, AddCommGroup (P i))
    (_ : ∀ i, Module A (P i)) (_ : ∀ i, Module.Finite A (P i))
    (_ : ∀ i, Module.Projective A (P i))
    (ι : ∀ i : Fin d, K i.succ →ₗ[A] P i)
    (π : ∀ i : Fin d, P i →ₗ[A] K i.castSucc),
    Nonempty (K 0 ≃ₗ[A] M) ∧
    Nonempty (K (Fin.last d) ≃ₗ[A] M) ∧
    ∀ i : Fin d, Function.Injective (ι i) ∧ Function.Surjective (π i) ∧
      LinearMap.ker (π i) = LinearMap.range (ι i)

/-- Affirmative solution to MathOverflow 333381 (Rene Marczinzik, 2019). -/
theorem mathoverflow_333381 :
    ∀ (K : Type u) [Field K] (A : Type u) [Ring A] [Algebra K A] [Module.Finite K A]
      [Module.Injective A A],
      IsConnectedRing A →
      IsRepInfinite A →
      (∃ (M : Type u) (_ : AddCommGroup M) (_ : Module A M) (_ : Module.Finite A M),
        IsIndecomposable A M ∧ IsOmegaPeriodic A M) →
      ∃ (Ms : ℕ → Type u) (_ : ∀ i, AddCommGroup (Ms i))
        (_ : ∀ i, Module A (Ms i)) (_ : ∀ i, Module.Finite A (Ms i)),
        (∀ i, IsIndecomposable A (Ms i) ∧ IsOmegaPeriodic A (Ms i)) ∧
        ∀ i j, i ≠ j → IsEmpty (Ms i ≃ₗ[A] Ms j) := by
  sorry

/-- Unbounded-dimension strengthening for MathOverflow 333381. -/
theorem mathoverflow_333381_unbounded_finrank
    (K : Type u) [Field K] (A : Type u) [Ring A] [Algebra K A] [Module.Finite K A]
    [Module.Injective A A]
    (hconn : IsConnectedRing A)
    (hinf : IsRepInfinite A)
    (hex : ∃ (M : Type u) (_ : AddCommGroup M) (_ : Module A M) (_ : Module.Finite A M),
      IsIndecomposable A M ∧ IsOmegaPeriodic A M)
    (B : ℕ) :
    ∃ (N : Type u) (_ : AddCommGroup N) (_ : Module A N) (_ : Module.Finite A N),
      IsIndecomposable A N ∧ IsOmegaPeriodic A N ∧
      B < @Module.finrank K N _ _ (Module.compHom N (algebraMap K A)) := by
  sorry

/-- Full representation-type dichotomy for `Ω`-periodic modules over self-injective algebras. -/
theorem selfinjective_omegaPeriodic_dichotomy
    (K : Type u) [Field K] (A : Type u) [Ring A] [Algebra K A] [Module.Finite K A]
    [Module.Injective A A]
    (hconn : IsConnectedRing A)
    (hex : ∃ (M : Type u) (_ : AddCommGroup M) (_ : Module A M) (_ : Module.Finite A M),
      IsIndecomposable A M ∧ IsOmegaPeriodic A M) :
    (∀ B : ℕ, ∃ (N : Type u) (_ : AddCommGroup N) (_ : Module A N) (_ : Module.Finite A N),
      IsIndecomposable A N ∧ IsOmegaPeriodic A N ∧
      B < @Module.finrank K N _ _ (Module.compHom N (algebraMap K A))) ∨
    (¬ IsRepInfinite A ∧
      ∀ (Y : Type u) [AddCommGroup Y] [Module A Y] [Module.Finite A Y],
        IsIndecomposable A Y → ¬ Module.Projective A Y → IsOmegaPeriodic A Y) := by
  sorry

end Mathoverflow333381

end
