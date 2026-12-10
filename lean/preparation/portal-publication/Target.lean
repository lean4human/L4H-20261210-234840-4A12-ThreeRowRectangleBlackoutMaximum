import Mathlib

def wishpool_target_prop : Prop :=
  ∀ m : ℕ, 3 ≤ m →
    let IsRectangle (C : Finset (Fin m × Fin 3)) : Prop :=
      C.card = 4 ∧
      ∃ a b c d : Fin m × Fin 3,
        C = {a, b, c, d} ∧
        (((b.1.val : ℤ) - (a.1.val : ℤ)) *
            ((c.1.val : ℤ) - (a.1.val : ℤ)) +
          ((b.2.val : ℤ) - (a.2.val : ℤ)) *
            ((c.2.val : ℤ) - (a.2.val : ℤ)) = 0) ∧
        (a.1.val : ℤ) + (d.1.val : ℤ) =
          (b.1.val : ℤ) + (c.1.val : ℤ) ∧
        (a.2.val : ℤ) + (d.2.val : ℤ) =
          (b.2.val : ℤ) + (c.2.val : ℤ)
    let ValidBlackout (S : Finset (Fin m × Fin 3)) : Prop :=
      ∀ C D : Finset (Fin m × Fin 3),
        IsRectangle C → IsRectangle D → C \ S = D \ S → C = D
    (∃ S : Finset (Fin m × Fin 3),
      ValidBlackout S ∧ S.card = m + 2) ∧
    (∀ S : Finset (Fin m × Fin 3),
      ValidBlackout S → S.card ≤ m + 2)
