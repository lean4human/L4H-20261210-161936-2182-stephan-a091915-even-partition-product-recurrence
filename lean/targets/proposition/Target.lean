import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 6 < n →
    ∃ a : ℕ,
      IsGreatest
          {q : ℕ | ∃ p : Nat.Partition n, Even p.parts.prod ∧ p.parts.prod = q} a ∧
        IsGreatest
          {q : ℕ | ∃ p : Nat.Partition (n + 3), Even p.parts.prod ∧ p.parts.prod = q}
          (3 * a)
