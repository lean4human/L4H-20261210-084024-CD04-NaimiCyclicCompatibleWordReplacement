import Mathlib

private def nextIndex {n : Nat} (i : Fin n) : Fin n :=
  ⟨(i.val + 1) % n, Nat.mod_lt _ (Nat.zero_lt_of_lt i.isLt)⟩

private def borderLength {a m : Nat} (p q : Fin m → Fin a) (k : Fin (m + 1)) : Prop :=
  (List.ofFn p).drop (m - k.val) = (List.ofFn q).take k.val

private def adjacentCompatible {a n m : Nat} (p : Fin n → Fin m → Fin a) : Prop :=
  ∀ (i : Fin n) (k : Fin (m + 1)),
    (borderLength (p i) (p i) k ↔ borderLength (p (nextIndex i)) (p (nextIndex i)) k) ∧
    (borderLength (p i) (p (nextIndex i)) k ↔ borderLength (p (nextIndex i)) (p i) k)

private def occursAt {a m L : Nat} (w : Fin L → Fin a) (p : Fin m → Fin a)
    (start : Nat) : Prop :=
  0 < m ∧ ∃ bound : start + m ≤ L, ∀ j : Fin m,
    w ⟨start + j.val, Nat.lt_of_lt_of_le (Nat.add_lt_add_left j.isLt start) bound⟩ = p j

/-- Every adjacent-compatible cycle admits a bijection that rotates all labeled
occurrences at their original starts in finite linear hosts. -/
def wishpool_target_prop : Prop :=
  ∀ (a n m : Nat), 3 ≤ n → ∀ p : Fin n → Fin m → Fin a, adjacentCompatible p →
    ∀ L : Nat, ∃ Φ : (Fin L → Fin a) ≃ (Fin L → Fin a),
      ∀ (w : Fin L → Fin a) (i : Fin n) (start : Nat),
        occursAt w (p i) start ↔ occursAt (Φ w) (p (nextIndex i)) start
