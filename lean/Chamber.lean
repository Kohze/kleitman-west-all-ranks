import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

noncomputable section
open Finset
namespace CubeRigidity

namespace Chamber

/-- A fixed interleaving imposes an extra unit at each column-to-row
transition. The offsets already include the cutoff length. -/
def admissible (k L : ℕ) (u x : ℕ → ℕ) :=
  L ≤ x k ∧ ∀ i < k, x (i+1) + u i ≤ x i

def weakRows (k : ℕ) (z : ℕ → ℕ) :=
  ∀ i < k, z (i+1) ≤ z i

theorem lowerOffset (k L : ℕ) (u x d : ℕ → ℕ)
    (hx : admissible k L u x) (hd : d k = L)
    (hu : ∀ i < k, d i = d (i+1) + u i) :
    ∀ i ≤ k, d i ≤ x i := by
  intro i hi
  induction hi using Nat.decreasingInduction with
  | self => rw [hd]; exact hx.1
  | of_succ i hi ih =>
    rw [hu i hi]
    exact (Nat.add_le_add_right ih _).trans (hx.2 i hi)

theorem removeOffset (k L : ℕ) (u x d : ℕ → ℕ)
    (hx : admissible k L u x) (hd : d k = L)
    (hu : ∀ i < k, d i = d (i+1) + u i) :
    weakRows k (fun i => x i - d i) ∧
    ∀ i ≤ k, (x i - d i) + d i = x i := by
  constructor
  · intro i hi
    dsimp only
    have := hx.2 i hi
    have h := hu i hi
    omega
  · intro i hi
    exact Nat.sub_add_cancel (lowerOffset k L u x d hx hd hu i hi)

theorem reattach (k L : ℕ) (u x d z : ℕ → ℕ)
    (hx : admissible k L u x) (hd : d k = L)
    (hu : ∀ i < k, d i = d (i+1) + u i)
    (hz : weakRows k z) (hle : ∀ i ≤ k, z i ≤ x i - d i) :
    admissible k L u (fun i => z i + d i) ∧
    ∀ i ≤ k, z i + d i ≤ x i := by
  constructor
  · constructor
    · simp [hd]
    · intro i hi
      dsimp only
      have := hz i hi
      have h := hu i hi
      omega
  · intro i hi
    have := lowerOffset k L u x d hx hd hu i hi
    have h := hle i hi
    omega

theorem totalArea (k L : ℕ) (u x d : ℕ → ℕ)
    (hx : admissible k L u x) (hd : d k = L)
    (hu : ∀ i < k, d i = d (i+1) + u i) :
    ∑ i ∈ range (k+1), x i =
    (∑ i ∈ range (k+1), (x i - d i)) + ∑ i ∈ range (k+1), d i := by
  rw [← sum_add_distrib]
  apply sum_congr rfl
  intro i hi
  exact ((removeOffset k L u x d hx hd hu).2 i (Nat.le_of_lt_succ (mem_range.mp hi))).symm

/-- The area representation of inversions is additive on a cut of a binary word. -/
theorem prefixCost (b j i : ℝ) (hi : 0 ≤ i) (hj : 0 ≤ j) :
    j*b ≤ j*(b-i)+2*i*j := by
  nlinarith only [mul_nonneg hi hj]

#print axioms lowerOffset
#print axioms removeOffset
#print axioms reattach
#print axioms totalArea
#print axioms prefixCost
end Chamber
end CubeRigidity
