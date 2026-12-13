-- trureturing-ref: 419cce7d7cd4f8d65b1123e43969447b73401567
import Target
import D5.S3.Arith.Recurrence.SomosA115047PrimeDivisibilityRefutation

open D5.S3.Arith.Recurrence.SomosA115047PrimeDivisibilityRefutation

private theorem somosVolume_eq (n : ℕ) : somosVolume n = a n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    rw [somosVolume.eq_def, a.eq_def]
    split
    · apply Finset.sum_congr rfl
      intro i _
      have hi := Finset.mem_Icc.mp i.property
      rw [ih (i.val + 2) (by omega), ih (n - i.val) (by omega)]
    · rfl

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Arith.Recurrence.SomosA115047PrimeDivisibilityRefutation.result
  intro n hn hp
  rw [← somosVolume_eq n]
  exact h n hn hp
