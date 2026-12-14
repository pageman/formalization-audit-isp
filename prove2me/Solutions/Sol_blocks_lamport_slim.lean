/-
  Blocks_lamport.lean — the paper's §2 re-derived in the Lamport step scheme.

  DERIVATION NOTICE. This file is derived from the Anthropic artefact
  "isp-hilbert-spaces" (github.com/anthropics/formal-math), file Minimal/Blocks.lean,
  Copyright (c) 2026 Anthropic, PBC, released under the Apache License 2.0 (see the
  artefact's LICENSE and NOTICE).  The statements and the proof bodies are the artefact's,
  transcribed verbatim; the changes are (i) a separate namespace, (ii) comments carrying
  the Lamport step identifiers of lamport_blocks.md with their justification class, and
  (iii) the omission of the finite-dimensionality apparatus, which the rendering does not
  yet cover.

  PURPOSE. This file is the machine-checkable half of a two-tier justification: the Lamport
  text gives the human-readable numbered derivation, this file gives the kernel-checked
  witness for each numbered step.  Nothing in lamport_blocks.md is asserted here beyond
  what the kernel checks.

  The concordance checker (HEXAGON/concordance_check.py) verifies that the Lamport steps
  cite this file's ancestors at the recorded file:line.

  Justification classes: HYP (hypothesis), DEF (definition), LEM (earlier lemma),
  ARITH (explicit arithmetic), CASE (case analysis).
-/
/- Slim-import variant of the Lamport conversion (Mathlib closure of 1818 modules).
   The declarations and proofs are unchanged; only the import list was narrowed from the
   wholesale `import Mathlib` to the modules the file actually needs. -/
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Normed.Operator.ContinuousLinearMap
import Mathlib.Algebra.Group.Embedding
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open Polynomial Module
open scoped InnerProductSpace

noncomputable section

namespace IspMinimal
namespace Lamport

/-! ### LP-2.1.4–LP-2.1.5 [DEF] the weight Σ(i+1)|c_i| = l1 + ell -/

/-- LP-2.1.4 [DEF] Σ |c_i| -/
def l1 (p : ℂ[X]) : ℝ := ∑ j ∈ p.support, ‖p.coeff j‖

/-- LP-2.1.5 [DEF] Σ i|c_i|; the paper's weight Σ (i+1)|c_i| is l1 p + ell p -/
def ell (p : ℂ[X]) : ℝ := ∑ j ∈ p.support, (j : ℝ) * ‖p.coeff j‖

/-- LP-2.1.7 [LEM] non-negativity of the two halves of the weight -/
theorem l1_nonneg (p : ℂ[X]) : 0 ≤ l1 p :=
  Finset.sum_nonneg fun _ _ => norm_nonneg _

/-- LP-2.1.7 [LEM] non-negativity of the two halves of the weight -/
theorem ell_nonneg (p : ℂ[X]) : 0 ≤ ell p :=
  Finset.sum_nonneg fun _ _ => mul_nonneg (Nat.cast_nonneg _) (norm_nonneg _)

/-- A weighted sum of the moduli of the coefficients. -/
private def wt (w : ℕ → ℝ) (p : ℂ[X]) : ℝ := ∑ j ∈ p.support, w j * ‖p.coeff j‖

private theorem wt_eq_of_subset (w : ℕ → ℝ) (p : ℂ[X]) {s : Finset ℕ} (hs : p.support ⊆ s) :
    wt w p = ∑ j ∈ s, w j * ‖p.coeff j‖ := by
  refine Finset.sum_subset hs fun j _ hj => ?_
  rw [Polynomial.notMem_support_iff.1 hj, norm_zero, mul_zero]

private theorem l1_eq_wt (p : ℂ[X]) : l1 p = wt (fun _ => 1) p := by
  simp [l1, wt]

private theorem ell_eq_wt (p : ℂ[X]) : ell p = wt (fun j => (j : ℝ)) p := rfl

/-- LP-2.7.1 [LEM + ARITH] ell (X² p) ≤ 2 (l1 p + ell p): the constant 2 of (1) -/
theorem ell_X2_mul_le (p : ℂ[X]) : ell (X ^ 2 * p) ≤ 2 * (l1 p + ell p) := by
  -- LP-2.7.1.1 [CASE] the support of X² * p is p.support shifted by 2
  have hsupp : (X ^ 2 * p).support ⊆ p.support.map (addLeftEmbedding 2) := by
    intro j hj
    rw [Polynomial.mem_support_iff, Polynomial.coeff_X_pow_mul'] at hj
    split_ifs at hj with h
    · rw [Finset.mem_map]
      exact ⟨j - 2, Polynomial.mem_support_iff.2 hj, by simp [addLeftEmbedding]; omega⟩
    · exact absurd rfl hj
  -- LP-2.7.1.2 [LEM] rewrite along the support containment
  rw [ell_eq_wt, wt_eq_of_subset _ _ hsupp, Finset.sum_map, l1, ell, ← Finset.sum_add_distrib,
    Finset.mul_sum]
  -- LP-2.7.1.3 [ARITH] (j+2) ≤ 2 (j+1), summed
  refine Finset.sum_le_sum fun j _ => ?_
  simp only [addLeftEmbedding_apply, Polynomial.coeff_X_pow_mul', le_add_iff_nonneg_right, zero_le,
    ite_true, add_tsub_cancel_left]
  have := norm_nonneg (p.coeff j)
  push_cast
  nlinarith

section
variable {E F : Type} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [NormedAddCommGroup F] [NormedSpace ℂ F]

/-- LP-2.3.1.1 [LEM] the support expansion of aeval -/
private theorem aeval_eq_sum_supp (A : E →L[ℂ] E) (p : ℂ[X]) :
    aeval A p = ∑ j ∈ p.support, p.coeff j • A ^ j := by
  rw [aeval_def, eval₂_eq_sum, Polynomial.sum_def]
  exact Finset.sum_congr rfl fun j _ => (Algebra.smul_def _ _).symm

/-- LP-2.2.1 [HYP + induction] a contraction has all powers of norm ≤ 1 -/
theorem norm_pow_le_one (A : E →L[ℂ] E) (hA : ‖A‖ ≤ 1) (j : ℕ) : ‖A ^ j‖ ≤ 1 := by
  induction j with
  | zero => rw [pow_zero]; exact ContinuousLinearMap.norm_id_le
  | succ j ih =>
    rw [pow_succ]
    exact (norm_mul_le _ _).trans ((mul_le_of_le_one_right (norm_nonneg _) hA).trans ih)

/-- LP-2.3.1 [LEM] ‖p(A)‖ ≤ Σ|c_i| for a contraction A -/
theorem norm_aeval_le (A : E →L[ℂ] E) (hA : ‖A‖ ≤ 1) (p : ℂ[X]) : ‖aeval A p‖ ≤ l1 p := by
  rw [aeval_eq_sum_supp, l1]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun j _ => ?_)
  rw [norm_smul]
  exact mul_le_of_le_one_right (norm_nonneg _) (norm_pow_le_one A hA j)

/-- LP-2.4.1 [HYP + induction] the intertwining form of ‖X^k − Y^k‖ ≤ k‖X − Y‖ -/
theorem norm_pow_intertwine (A : E →L[ℂ] E) (B : F →L[ℂ] F) (W : F →L[ℂ] E)
    (hA : ‖A‖ ≤ 1) (hB : ‖B‖ ≤ 1) (j : ℕ) :
    ‖(A ^ j) ∘L W - W ∘L (B ^ j)‖ ≤ j * ‖A ∘L W - W ∘L B‖ := by
  induction j with
  | zero =>
    -- LP-2.4.1.1 [ARITH] the base case
    have : (A ^ 0) ∘L W - W ∘L (B ^ 0) = 0 := by
      ext v
      simp
    rw [this]
    simp
  | succ j ih =>
    -- LP-2.4.1.2 [ARITH] the telescoping identity
    have e : (A ^ (j + 1)) ∘L W - W ∘L (B ^ (j + 1)) =
        A ∘L ((A ^ j) ∘L W - W ∘L (B ^ j)) + (A ∘L W - W ∘L B) ∘L (B ^ j) := by
      ext v
      simp [pow_succ']
    rw [e]
    refine (norm_add_le _ _).trans ?_
    -- LP-2.4.1.3 [LEM] the norm of a sum of compositions
    have h1 := ContinuousLinearMap.opNorm_comp_le A ((A ^ j) ∘L W - W ∘L (B ^ j))
    have h2 := ContinuousLinearMap.opNorm_comp_le (A ∘L W - W ∘L B) (B ^ j)
    -- LP-2.4.1.4 [ARITH] the contractions of A and of B^j
    have h3 := mul_le_of_le_one_left (norm_nonneg ((A ^ j) ∘L W - W ∘L (B ^ j))) hA
    have h4 := mul_le_of_le_one_right (norm_nonneg (A ∘L W - W ∘L B)) (norm_pow_le_one B hB j)
    push_cast
    linarith

/-- LP-2.5.1 [LEM] summing the intertwining estimate over the support of p -/
theorem norm_aeval_intertwine (A : E →L[ℂ] E) (B : F →L[ℂ] F) (W : F →L[ℂ] E)
    (hA : ‖A‖ ≤ 1) (hB : ‖B‖ ≤ 1) (p : ℂ[X]) :
    ‖aeval A p ∘L W - W ∘L aeval B p‖ ≤ ell p * ‖A ∘L W - W ∘L B‖ := by
  -- LP-2.5.1.1 [LEM] the support expansion on both sides
  have e : aeval A p ∘L W - W ∘L aeval B p =
      ∑ j ∈ p.support, p.coeff j • ((A ^ j) ∘L W - W ∘L (B ^ j)) := by
    rw [aeval_eq_sum_supp, aeval_eq_sum_supp]
    ext v
    simp [smul_sub, Finset.sum_sub_distrib]
  rw [e, ell, Finset.sum_mul]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun j _ => ?_)
  rw [norm_smul]
  -- LP-2.5.1.2 [LEM] each summand is bounded by the intertwining estimate
  have := mul_le_mul_of_nonneg_left (norm_pow_intertwine A B W hA hB j) (norm_nonneg (p.coeff j))
  linarith

/-- LP-2.6.1 [LEM] the difference form, W = id -/
theorem norm_aeval_sub_le (A B : E →L[ℂ] E) (hA : ‖A‖ ≤ 1) (hB : ‖B‖ ≤ 1) (p : ℂ[X]) :
    ‖aeval A p - aeval B p‖ ≤ ell p * ‖A - B‖ := by
  simpa using norm_aeval_intertwine A B (ContinuousLinearMap.id ℂ E) hA hB p

/-- LP-2.8.1 [LEM + ARITH] (1), first estimate: ‖p(X)‖ ≤ L -/
theorem norm_aeval_le_of_coeff {p : ℂ[X]} {L : ℝ} (hp : l1 p + ell p ≤ L) (A : E →L[ℂ] E)
    (hA : ‖A‖ ≤ 1) : ‖aeval A p‖ ≤ L :=
  (norm_aeval_le A hA p).trans (by linarith [ell_nonneg p])

/-- LP-2.9.1 [LEM + ARITH] (1), second estimate: ‖p(X) − p(Y)‖ ≤ L‖X − Y‖ -/
theorem norm_aeval_sub_le_of_coeff {p : ℂ[X]} {L : ℝ} (hp : l1 p + ell p ≤ L) (A B : E →L[ℂ] E)
    (hA : ‖A‖ ≤ 1) (hB : ‖B‖ ≤ 1) : ‖aeval A p - aeval B p‖ ≤ L * ‖A - B‖ :=
  (norm_aeval_sub_le A B hA hB p).trans
    (mul_le_mul_of_nonneg_right (by linarith [l1_nonneg p]) (norm_nonneg _))

/-- LP-2.10.1 [LEM + ARITH] (1), third estimate: ‖p(X)X² − p(Y)Y²‖ ≤ 2L‖X − Y‖ -/
theorem norm_aeval_X2_sub_le_of_coeff {p : ℂ[X]} {L : ℝ} (hp : l1 p + ell p ≤ L)
    (A B : E →L[ℂ] E) (hA : ‖A‖ ≤ 1) (hB : ‖B‖ ≤ 1) :
    ‖aeval A (X ^ 2 * p) - aeval B (X ^ 2 * p)‖ ≤ 2 * L * ‖A - B‖ :=
  (norm_aeval_sub_le A B hA hB _).trans
    (mul_le_mul_of_nonneg_right ((ell_X2_mul_le p).trans (by linarith)) (norm_nonneg _))

end
end Lamport
end IspMinimal
