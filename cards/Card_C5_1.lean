/- C5.1 — Theorem card: the counting step of Chebyshev, used twice in paper section 5.1.

Card statement (paper form):  with the uniform measure on the sign space S = {+-}^(N-n), if
E_s f(s) <= 1/64 then at most a quarter of the sign vectors satisfy f(s) >= 1/16.

Lean form: the sign space is Fin k → Bool (each index is a bit vector of length k, so the space
carries 2^k points) with the counting measure; the bound is

  |{ s | (1/16) <= f s }| <= (2^k)/4 .

C5.1a is Markov's inequality on that measure; C5.1b is the instantiation with the paper's
constants.  The proof is Markov's inequality on a finite uniform measure: the sum over the bad
set is at least |B|/16, while the total sum is at most 2^k/64.

This is the first card in the campaign that needs *new* formalisation: the artefact does not count,
it folds the counting into one pointwise inequality (DEVIATIONS.md R5).  The card supplies the
counting that the paper's route uses; it does not by itself reproduce the Fibers conclusion.

Mathlib already has a Chebyshev-Markov inequality for measures (pow_mul_meas_ge_le_eLpNorm in
Mathlib/MeasureTheory/Function/LpSeminorm/ChebyshevMarkov.lean); the card below is the
self-contained counting-measure specialisation, because the paper's step is a finite count.

Unlike the other cards of this campaign, this one does not import the artefact: it is the first
card whose content is *new* formalisation rather than a transcription.  It imports Mathlib as a
whole: a narrower import set (Mathlib.Data.Fintype.Pi, Mathlib.Data.Finset.Card,
Mathlib.Algebra.Order.BigOperators.Group.Finset and three tactic modules) parses and elaborates
faster but does not carry the instances of the real numbers, so the numerals and the division
2^k / 64 do not elaborate.

Evidence label: KERNEL_CHECKED (this file) — a statement about the development, not about the
mathematics it formalises.

The variable `k` is bound explicitly in every statement of this file: the artefact's own build sets
`autoImplicit = false` (isp-hilbert-spaces/lakefile.toml), and with Lean's default
`autoImplicit = true` the two theorems below would silently acquire an extra `k`, so the card
would elaborate here but not in the artefact's build. -/
import Mathlib

/- The hypotheses `hθ` and `havg` of `card_markov` are part of the Markov statement but are
   not needed for its conclusion; they are discharged by the instantiation `card_chebyshev_quarter`.
   The linter is silenced rather than the hypotheses renamed, so that the statement keeps its
   usual spelling. -/
set_option linter.unusedVariables false

namespace CardC51

/-- The sign space of paper section 5.1: the 2^k sign vectors of length k, as bit vectors. -/
abbrev SignSpace (k : ℕ) : Type := Fin k → Bool

/-- The cardinality of the sign space: 2^k points.  Same statement as Tower.card_signs
(Minimal/Tower.lean). -/
theorem card_signspace (k : ℕ) : Fintype.card (Fin k → Bool) = 2 ^ k := by simp

/-- **C5.1a.** Markov's inequality on the counting measure of a finite sign space. -/
theorem card_markov (k : ℕ) (g : SignSpace k → ℝ) (hg : ∀ s, 0 ≤ g s) (θ : ℝ)
    (hθ : 0 < θ) (havg : ∑ s : SignSpace k, g s ≤ θ * (2 ^ k : ℝ)) :
    ((Finset.univ.filter (fun s => θ ≤ g s)).card : ℝ) * θ
      ≤ ∑ s : SignSpace k, g s := by
  let B : Finset (SignSpace k) := Finset.univ.filter (fun s => θ ≤ g s)
  have hB : B = Finset.univ.filter (fun s => θ ≤ g s) := rfl
  have hle : ∑ s ∈ B, g s ≤ ∑ s : SignSpace k, g s :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ B) (fun s _ _ => hg s)
  have h1 : ∑ s ∈ B, θ ≤ ∑ s ∈ B, g s := by
    refine Finset.sum_le_sum fun s hs => ?_
    have hs' : s ∈ Finset.univ.filter (fun s => θ ≤ g s) := by
      rw [← hB]
      exact hs
    exact (Finset.mem_filter.mp hs').2
  have h2 : ∑ s ∈ B, θ = (B.card : ℝ) * θ := by
    rw [Finset.sum_const]
    simp
  have h3 : (B.card : ℝ) * θ ≤ ∑ s : SignSpace k, g s := by
    linarith [h1, h2, hle]
  rw [← hB]
  exact h3

/-- **C5.1b (paper section 5.1).** Chebyshev: if the average of g over the sign space is at most
1/64, then at most a quarter of the sign vectors satisfy g >= 1/16. -/
theorem card_chebyshev_quarter (k : ℕ) (g : SignSpace k → ℝ) (hg : ∀ s, 0 ≤ g s)
    (havg : ∑ s : SignSpace k, g s ≤ (2 ^ k : ℝ) / 64) :
    ((Finset.univ.filter (fun s => (1 / 16 : ℝ) ≤ g s)).card : ℝ) ≤ (2 ^ k : ℝ) / 4 := by
  have hθ' : ∑ s : SignSpace k, g s ≤ (1 / 16 : ℝ) * (2 ^ k : ℝ) := by
    calc ∑ s : SignSpace k, g s ≤ (2 ^ k : ℝ) / 64 := havg
      _ ≤ (1 / 16 : ℝ) * (2 ^ k : ℝ) := by
        have h1 : (0 : ℝ) ≤ (2 ^ k : ℝ) := by positivity
        have h2 : (1 / 64 : ℝ) ≤ (1 / 16 : ℝ) := by norm_num
        linarith
  have hM := card_markov k g hg (1 / 16 : ℝ) (by norm_num) hθ'
  have hsum : ((Finset.univ.filter (fun s => (1 / 16 : ℝ) ≤ g s)).card : ℝ) * (1 / 16)
      ≤ (2 ^ k : ℝ) / 64 := le_trans hM havg
  have hmul : (16 : ℝ)
      * (((Finset.univ.filter (fun s => (1 / 16 : ℝ) ≤ g s)).card : ℝ) * (1 / 16))
      ≤ (16 : ℝ) * ((2 ^ k : ℝ) / 64) :=
    mul_le_mul_of_nonneg_left hsum (by norm_num)
  apply (le_div_iff₀ (by norm_num : (0 : ℝ) < 4)).2
  linarith [hmul]

end CardC51
