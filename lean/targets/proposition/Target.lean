import Mathlib

def somosVolume (n : ℕ) : ℚ :=
  if h : 3 < n then
    ∑ i ∈ (Finset.Icc 1 (n - 3)).attach,
      (n - 4).choose (i.val - 1) * (n.choose (i.val + 1) : ℚ) *
        somosVolume (i.val + 2) * somosVolume (n - i.val) * (i.val : ℚ) *
        ((n - i.val - 2 : ℕ) : ℚ) / (2 * ((n - 1 : ℕ) : ℚ))
  else if n = 3 then 1 else 0
termination_by n
decreasing_by
  all_goals
    have hi := Finset.mem_Icc.mp i.property
    omega

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n → n.Prime → ∃ k : ℤ, somosVolume n = ((n : ℤ) * k : ℤ)
