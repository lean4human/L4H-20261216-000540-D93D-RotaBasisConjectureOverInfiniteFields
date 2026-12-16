import Mathlib

universe u v

def wishpool_target_prop : Prop :=
  ∀ (K : Type u) (V : Type v) [Field K] [Infinite K] [AddCommGroup V] [Module K V]
    [FiniteDimensional K V] (n : ℕ),
    Module.finrank K V = n →
      ∀ B : Fin n → Fin n → V,
        (∀ i, LinearIndependent K (B i)) →
          ∃ σ : Fin n → Equiv.Perm (Fin n),
            ∀ j, LinearIndependent K (fun i => B i (σ i j))
