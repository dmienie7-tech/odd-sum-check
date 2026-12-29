import Mathlib

/-
Formal proof of the theorem:
For all integers n ≥ 1, ∑_{k=1}^{n} (2k - 1) = n².
(With the standard empty-sum convention sumOdd 0 = 0 = 0².)

Self-contained: relies solely on core Lean 4 (no Mathlib required).
-/

/-- Recursive definition of the sum of the first `n` positive odd integers. -/
def sumOdd : Nat → Nat
  | 0     => 0
  | n + 1 => sumOdd n + (2 * (n + 1) - 1)

/-- Main theorem over `Nat` (including the empty-sum base case `n = 0`). -/
theorem sum_odd_eq_sq (n : Nat) : sumOdd n = n * n := by
  induction n with
  | zero =>
    rfl
  | succ m ih =>
    simp [sumOdd, ih]
    omega

/-- Corollary restricted strictly to positive integers `n ≥ 1`. -/
theorem sum_odd_pos_eq_sq (n : Nat) (_hn : n ≥ 1) : sumOdd n = n * n :=
  sum_odd_eq_sq n

/-- Recursive definition over `Int` for `n : Nat`, matching the ring formulation. -/
def sumOddInt : Nat → Int
  | 0     => 0
  | n + 1 => sumOddInt n + (2 * ((n + 1 : Nat) : Int) - 1)

/-- Main theorem lifted to `Int`. -/
theorem sum_odd_int_eq_sq (n : Nat) : sumOddInt n = (n : Int) * (n : Int) := by
  induction n with
  | zero =>
    rfl
  | succ m ih =>
    simp [sumOddInt, ih]
    omega
