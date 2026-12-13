/- C3.1 — Theorem card: the step operators commute (paper section 3.2, first line of the proof).

Card statement (paper form):  with x = t ⊗ 1 on K^D and (y v)_j = u_j t v_j + τ v_{j−1},
x y = y x.

Lean form: Commute (yOp T u eta) (lift d T), where yOp is the artefact's
(y v)_j = u_j t v_j + η v_{j−1} (Minimal/Lemma2Setup.lean) and lift d T = t ⊗ 1
(Minimal/Slots.lean:55).

The proof below is transcribed from the artefact's yOp_commute (Minimal/Lemma2Setup.lean:143),
which DEVIATIONS.md R2 records as following the paper.  The card's own content is the statement
and the fidelity note: the paper's slot count D is multiplier-determined (D >= 2d+1), whereas
Pw d K has d+1 slots; lemma2 obtains a suitable d from exists_multipliers
(Minimal/Lemma1.lean:297).

Evidence label: KERNEL_CHECKED (this file) — a statement about the development, not about the
mathematics it formalises. -/
import Minimal.Lemma2Setup

namespace IspMinimal
namespace CardC31

open Polynomial Module
open scoped InnerProductSpace

noncomputable section

variable {K : Type} [NormedAddCommGroup K] [InnerProductSpace ℂ K] {d : ℕ}

/-- **C3.1.** The operator x = t ⊗ 1 commutes with the step operator y. -/
theorem card_commute (T : K →L[ℂ] K) (u : Fin (d + 1) → ℂ) (η : ℂ) :
    Commute (yOp T u η) (lift d T) := by
  refine ContinuousLinearMap.ext fun ξ => PiLp.ext fun t => ?_
  rw [mul_apply_eq_comp, mul_apply_eq_comp, yOp_apply, lift_apply,
    lift_apply, yOp_apply, map_add, map_smul, map_smul]
  induction t using Fin.cases with
  | zero => simp
  | succ s => simp

end
end CardC31
end IspMinimal
