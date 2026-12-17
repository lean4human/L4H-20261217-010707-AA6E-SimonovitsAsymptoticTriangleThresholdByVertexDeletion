import Mathlib

private def erdos1011Thresholds (r n : ℕ) : Set ℕ :=
  {m | ∀ G : SimpleGraph (Fin n),
    m ≤ G.edgeSet.ncard → r ≤ G.chromaticNumber → ¬ G.CliqueFree 3}

private def erdos1011DeletionLowerBounds (r : ℕ) : Set ℕ :=
  {m | ∀ (k : ℕ) (G : SimpleGraph (Fin k)), G.CliqueFree 3 →
    r ≤ G.chromaticNumber → ∀ deleted : Finset (Fin k),
    (G.comap (fun v : {v : Fin k // v ∉ deleted} => v.val)).chromaticNumber ≤ 2 →
    m ≤ deleted.card}

def wishpool_target_prop : Prop :=
  ∀ r : ℕ, 1 ≤ r →
    ∃ g : ℕ, IsGreatest (erdos1011DeletionLowerBounds r) g ∧
      ∃ C : ℝ, 0 ≤ C ∧ ∃ n₀ : ℕ, ∀ n : ℕ, n₀ ≤ n →
        ∃ t : ℕ, IsLeast (erdos1011Thresholds r n) t ∧
          |(t : ℝ) - ((n : ℝ) ^ 2 / 4 - (g : ℝ) * (n : ℝ) / 2)| ≤ C
