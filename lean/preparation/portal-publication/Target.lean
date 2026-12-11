import Mathlib

-- two-term floor norm recurrence z_{n+2} = floor sqrt(z_n^2 + z_{n+1}^2) with initial pair (a, b),
-- zero-indexed (zero-indexed z j is the source's z_{j+1})
def IsFloorNorm2 (a b : ℕ) (z : ℕ → ℕ) : Prop :=
  z 0 = a ∧ z 1 = b ∧
    ∀ n, ((z (n + 2) : ℕ) : ℤ) = ⌊Real.sqrt ((z n : ℝ) ^ 2 + (z (n + 1) : ℝ) ^ 2)⌋

-- The A104863 formula z_n = z_{n-2} + z_{n-4} + 1 for all n ≥ 17 (source indexing, seed (10,30))
-- is false: it fails at n = 17 (z_17 = 935, z_15 + z_13 + 1 = 937).
def wishpool_target_prop : Prop :=
  (∃ z : ℕ → ℕ, IsFloorNorm2 10 30 z) ∧
  ∀ z : ℕ → ℕ, IsFloorNorm2 10 30 z →
    ¬ (∀ n : ℕ, (z (n + 16) : ℤ) = (z (n + 14) : ℤ) + (z (n + 12) : ℤ) + 1)
