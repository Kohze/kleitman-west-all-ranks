import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

noncomputable section
open Finset
namespace CubeRigidity

namespace PairReveal
/-- Each inversion has one forbidden position of each type. -/
theorem survivingPairs (b : ℕ) (hb : 1 ≤ b) :
    b*b - (b + b - 1) = (b-1)*(b-1) := by
  obtain ⟨b,rfl⟩ := Nat.exists_eq_add_of_le hb
  simp only [show 1+b-1=b by omega,show 1+b+(1+b)-1=1+b+b by omega]
  have h : (1+b)*(1+b)= b*b+(1+b+b) := by ring
  omega

/-- Cost of the branch with a smaller normalized number of edges. -/
theorem lowerBranch (I x v b g : ℝ) (hg : 0 < g) :
    b*(v-x)*I ≤ b^2*g*(v-x)^2/8 + 2*I^2/g := by
  apply (sub_le_iff_le_add').mp
  apply (le_div_iff₀ hg).mpr
  nlinarith only [sq_nonneg (b*g*(v-x)-4*I)]

/-- Cost of the branch with a larger normalized number of edges. -/
theorem upperBranch (H x v b : ℝ) (hb : 1 ≤ b) :
    (b-1)*(x-v)*H ≤ b^2*(x-v)^2/8+2*H^2 := by
  have hh : 0 ≤ (2*b-1)*(x-v)^2 :=
    mul_nonneg (by linarith) (sq_nonneg _)
  nlinarith only [hh,sq_nonneg ((b-1)*(x-v)-4*H)]

/-- Combine the two integrated costs without dividing by the family density.
C is the scaled expected product of child density and revealed information.
A and D are the two quadratic gains. -/
theorem joinCosts (b v g F J C A D : ℝ)
    (hv : v ≤ 1) (hv0 : 0 ≤ v) (hg : 2/3 ≤ g) (hf : F ≤ 3*v*g)
    (hb : 10 ≤ b*v) (hF : 0 ≤ F) (ha : 0 ≤ A)
    (hlo : (b*v-2)*J-32*v ≤ C+D)
    (hhi : (b-1)*v*F-A ≤ (b*v+8)*J) :
    b*v*F-82*v*g ≤ C+D+A := by
  have cost : (v+10)*F+32*v ≤ 82*v*g := by
    nlinarith only [mul_le_mul_of_nonneg_right hv hF, hf,
          mul_le_mul_of_nonneg_left hg hv0,hv0]
  by_cases h : J ≤ F
  · linarith only [hlo,hhi,h,cost]
  · have hc := mul_le_mul_of_nonneg_left (le_of_not_ge h)
                (show 0 ≤ b*v-2 by linarith)
    nlinarith only [hc,hlo,cost,ha,hF,mul_nonneg hv0 hF]

/-- Pull a supporting line through a finite probability average. -/
theorem convexGain {α : Type} (s : Finset α)
    (p x t q : α → ℝ) (v T a : ℝ)
    (mass : ∑ i ∈ s, p i = 1) (mean : ∑ i ∈ s, p i*x i = v)
    (hp : ∀ i ∈ s, 0 ≤ p i)
    (h : ∀ i ∈ s, T + a*(x i-v) + q i ≤ t i) :
    T + ∑ i ∈ s, p i*q i ≤ ∑ i ∈ s, p i*t i := by
  calc
    _ = ∑ i ∈ s, (p i*T+a*(p i*x i-p i*v)+p i*q i) := by
      rw [sum_add_distrib, sum_add_distrib, ← sum_mul, ← mul_sum,
          sum_sub_distrib, ← sum_mul,mass,mean]
      ring
    _ ≤ _ := by
      apply sum_le_sum
      intro i hi
      linarith only [mul_le_mul_of_nonneg_left (h i hi) (hp i hi)]

theorem inductiveStep (v b g F M T Tprev W C D A : ℝ)
    (hb : 0 < b) (hvg : 0 ≤ v*g)
    (child : W+C ≤ b*v*M)
    (curvature : b*Tprev+D+A ≤ W)
    (cost : b*v*F-82*v*g ≤ C+D+A)
    (correction : b*(T-Tprev) ≤ b*v*F-128*v*g) :
    T ≤ v*M := by
  apply le_of_mul_le_mul_left _ hb
  linarith only [child,curvature,cost,correction,hvg]

#print axioms survivingPairs
#print axioms lowerBranch
#print axioms upperBranch
#print axioms joinCosts
#print axioms convexGain
#print axioms inductiveStep
end PairReveal
end CubeRigidity
