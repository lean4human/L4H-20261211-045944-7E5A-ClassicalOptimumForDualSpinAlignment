import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (n : ℕ) (d : Fin n → ℕ), (∀ i, 0 < d i) →
      let GlobalIndex := (i : Fin n) → Fin (d i)
      let LocalIndex (I : Finset (Fin n)) :=
        (i : {i : Fin n // i ∈ I}) → Fin (d i.val)
      let OutsideIndex (I : Finset (Fin n)) :=
        (i : {i : Fin n // i ∉ I}) → Fin (d i.val)
      let joinIndex (I : Finset (Fin n)) (x : LocalIndex I) (z : OutsideIndex I) :
          GlobalIndex :=
        fun i => if hi : i ∈ I then x ⟨i, hi⟩ else z ⟨i, hi⟩
      let density {ι : Type} [Fintype ι] [DecidableEq ι] (A : Matrix ι ι ℂ) : Prop :=
        A.PosSemidef ∧ A.trace = 1
      let isUnitary {ι : Type} [Fintype ι] [DecidableEq ι] (U : Matrix ι ι ℂ) : Prop :=
        U.conjTranspose * U = 1 ∧ U * U.conjTranspose = 1
      let marginal (I : Finset (Fin n)) (A : Matrix GlobalIndex GlobalIndex ℂ) :
          Matrix (LocalIndex I) (LocalIndex I) ℂ :=
        Matrix.of (fun x y => ∑ z : OutsideIndex I,
          A (joinIndex I x z) (joinIndex I y z))
      let feasible (p : GlobalIndex → ℝ) (A : Matrix GlobalIndex GlobalIndex ℂ) : Prop :=
        density A ∧ A ∈ convexHull ℝ
          {B : Matrix GlobalIndex GlobalIndex ℂ |
            ∃ U : Matrix GlobalIndex GlobalIndex ℂ, isUnitary U ∧
              B = U * Matrix.diagonal (fun x => (p x : ℂ)) * U.conjTranspose}
      ∀ (p : GlobalIndex → ℝ), (∀ x, 0 ≤ p x) → (∑ x, p x) = 1 →
        ∀ (domain : (I : Finset (Fin n)) → Set (Matrix (LocalIndex I) (LocalIndex I) ℂ))
          (f : (I : Finset (Fin n)) → Matrix (LocalIndex I) (LocalIndex I) ℂ → ℝ),
          (∀ I, (∀ A, density A → A ∈ domain I) ∧
            ContinuousOn (f I) (domain I) ∧ ConvexOn ℝ (domain I) (f I) ∧
            (∀ (U A : Matrix (LocalIndex I) (LocalIndex I) ℂ),
              isUnitary U → A ∈ domain I →
                U * A * U.conjTranspose ∈ domain I ∧
                f I (U * A * U.conjTranspose) = f I A)) →
          let objective (A : Matrix GlobalIndex GlobalIndex ℂ) : ℝ :=
            ∑ I : Finset (Fin n), f I (marginal I A)
          ∃ A : Matrix GlobalIndex GlobalIndex ℂ,
            feasible p A ∧
            (∀ x y : GlobalIndex, x ≠ y → A x y = 0) ∧
            ∀ B : Matrix GlobalIndex GlobalIndex ℂ, feasible p B → objective B ≤ objective A
