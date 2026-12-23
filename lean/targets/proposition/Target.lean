import Mathlib.Data.Int.Basic
import Mathlib.Data.Nat.Log

def shannonCell : ℕ → ℤ × ℤ
  | 0 => (0, 0)
  | i + 1 =>
    let (x, y) := shannonCell i
    if -x < y ∧ y < x then (x, y + 1)
    else if -y < x ∧ x ≤ y then (x - 1, y)
    else if x < y ∧ y ≤ -x then (x, y - 1)
    else (x + 1, y)

def shannonAttack (i j : ℕ) : Prop :=
  let (x, y) := shannonCell i
  let (u, v) := shannonCell j
  ((x - u).natAbs, (y - v).natAbs) = (1, 2) ∨
    ((x - u).natAbs, (y - v).natAbs) = (2, 1)

def shannonBits (v : ℕ) : List Bool :=
  List.ofFn (fun i : Fin (v.log2 + 1) => v.testBit (v.log2 - i.val))

def shannonPrefix (a : ℕ → ℕ) (n : ℕ) : List Bool :=
  (List.range n).flatMap fun i => shannonBits (a i)

def shannonAllowed (a : ℕ → ℕ) (n v : ℕ) : Prop :=
  let trial := shannonPrefix a n ++ shannonBits v ++ [true]
  0 < v ∧ (∀ i : ℕ, i < n → a i ≠ v) ∧
    ∀ i j : ℕ, trial[i]? = some true → trial[j]? = some true → ¬ shannonAttack i j

def shannonStep (a : ℕ → ℕ) (n : ℕ) : Prop :=
  shannonAllowed a n (a n) ∧ ∀ v : ℕ, shannonAllowed a n v → a n ≤ v

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ, a 0 = 0 ∧ (∀ n : ℕ, 0 < n → shannonStep a n) ∧
    ∀ v : ℕ, ∃ n : ℕ, a n = v
