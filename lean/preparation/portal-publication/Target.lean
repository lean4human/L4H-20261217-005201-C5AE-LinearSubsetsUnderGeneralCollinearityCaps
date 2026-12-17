import Mathlib

private def erdos589AtMostOnLine (k : ℕ)
    (S : Finset (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∀ T : Finset (EuclideanSpace ℝ (Fin 2)),
    T ⊆ S → T.card = k + 1 → ¬ Collinear ℝ (T : Set (EuclideanSpace ℝ (Fin 2)))

def wishpool_target_prop : Prop :=
  ∀ k l : ℕ, 3 ≤ l → l < k →
    ∃ c : ℝ, 0 < c ∧
      ∃ N : ℕ, ∀ S : Finset (EuclideanSpace ℝ (Fin 2)),
        N ≤ S.card → erdos589AtMostOnLine k S →
          ∃ T : Finset (EuclideanSpace ℝ (Fin 2)),
            T ⊆ S ∧ erdos589AtMostOnLine l T ∧ c * (S.card : ℝ) < (T.card : ℝ)
