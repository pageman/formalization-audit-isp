import Minimal.Lemma1
import Minimal.Lemma2Setup
import Minimal.Tower
import Mathlib

-- ==== Card_C3_1.lean ====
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
-- ==== Card_C3_2.lean ====
/- Card C3.2 — the multiplier lemma (paper §3, Lemma 3.1) in the paper's own spelling.

Paper: Lemma 3.1 "multipliers", paper.tex:52-54 (statement at :53):
  "For d ≥ 1 and τ ∈ (0,1] there are D ≥ 2d+1 and complex u_0 = -1, u_{D-1} = 1,
   |u_j| ≤ τ otherwise, with ∏_j (1 - u_j z) ≡ 1 (mod z^d)."

Artefact: IspMinimal.exists_multipliers, Minimal/Lemma1.lean:297:
  exists_multipliers q r hr : ∃ d, 2 * q ≤ d ∧ 1 ≤ d ∧ ∃ u : Fin (d + 1) → ℂ,
    u 0 = -1 ∧ u (Fin.last d) = 1 ∧ (∀ t, t ≠ 0 → t ≠ Fin.last d → ‖u t‖ ≤ r) ∧
    (X : ℂ[X]) ^ q ∣ (∏ t, (1 - C (u t) * X)) - 1

What this card does:

  * It states the paper's Lemma 3.1 in the paper's own index convention
    (D ≥ 2d+1, u_0 = -1, u_{D-1} = 1, |u_j| ≤ τ otherwise, ∏_j (1 - u_j z) ≡ 1 (mod z^d)),
    using explicit Fin.mk indices so that no index arithmetic is hidden in the statement.
  * It proves it from the artefact's IspMinimal.exists_multipliers by the index conversion
    D := d + 1, and it proves a strictly stronger version: the paper's hypothesis
    d ≥ 1 is not needed and the paper's hypothesis τ ≤ 1 is not needed either.
  * It therefore *dissolves* the deviation recorded in DEVIATIONS.md R1 at the level of the
    statement.  The paper's proof route fixes an auxiliary integer ν ≥ d τ^{-d} and builds
    D = ν(d-1) + 2d + 1; the artefact's route uses ν > N' τ^{-2N'} with N' = ⌊(d-1)/2⌋ and
    a different D.  Neither ν nor that particular D occurs in the artefact's *statement*, so
    the paper's Lemma 3.1 is a corollary of what the artefact proves: the deviation is a
    difference of proof route, not of statement.

What this card does NOT establish: that the artefact's *proof* of exists_multipliers is the
paper's proof.  The artefact's route is the paper's argument re-run with a different
truncation order (it keeps the N' + 1 terms of degree < q of the series in z²); the
statement-level agreement proved here is compatible with either.

Evidence label: KERNEL_CHECKED for the two theorems below (this file elaborates with no
errors and no sorry); the "what does not transplant" note is SOURCE_LOCATED against
DEVIATIONS.md R1 and Minimal/Lemma1.lean:297. -/

namespace CardC32

open Polynomial

/-- The paper's Lemma 3.1 (multipliers) in the paper's own spelling, paper.tex:53:
for `d ≥ 1` and `τ ∈ (0,1]` there are `D ≥ 2d+1` and complex `u_0 = -1`, `u_{D-1} = 1`,
`|u_j| ≤ τ` otherwise, with `∏_j (1 - u_j z) ≡ 1 (mod z^d)`. -/
def PaperLemma31 : Prop :=
    ∀ (d : ℕ) (hd : 1 ≤ d) (τ : ℝ) (hτ : 0 < τ) (hτ1 : τ ≤ 1),
      ∃ (D : ℕ) (hD : 2 * d + 1 ≤ D) (u : Fin D → ℂ),
        u ⟨0, by omega⟩ = -1 ∧ u ⟨D - 1, by omega⟩ = 1 ∧
        (∀ j, j ≠ ⟨0, by omega⟩ → j ≠ ⟨D - 1, by omega⟩ → ‖u j‖ ≤ τ) ∧
        (X : ℂ[X]) ^ d ∣ (∏ j, (1 - C (u j) * X)) - 1

/-- The same statement without the two hypotheses the paper states and the artefact does not
need: `d ≥ 1` and `τ ≤ 1`.  The artefact's theorem is therefore *stronger* than the
paper's lemma. -/
def PaperLemma31Strong : Prop :=
    ∀ (d : ℕ) (τ : ℝ) (hτ : 0 < τ),
      ∃ (D : ℕ) (hD : 2 * d + 1 ≤ D) (u : Fin D → ℂ),
        u ⟨0, by omega⟩ = -1 ∧ u ⟨D - 1, by omega⟩ = 1 ∧
        (∀ j, j ≠ ⟨0, by omega⟩ → j ≠ ⟨D - 1, by omega⟩ → ‖u j‖ ≤ τ) ∧
        (X : ℂ[X]) ^ d ∣ (∏ j, (1 - C (u j) * X)) - 1

/-- The index transport, which is the whole content of the conversion: in `Fin (d+1)` the
paper's `u_{D-1}` (with `D = d+1`) is `Fin.last d`. -/
theorem idx_last (d : ℕ) : (⟨(d + 1) - 1, by omega⟩ : Fin (d + 1)) = Fin.last d := by
  apply Fin.ext
  simp only [Fin.last]
  omega

/-- **C3.2.**  The paper's Lemma 3.1 follows from the artefact's
`IspMinimal.exists_multipliers` (Minimal/Lemma1.lean:297). -/
theorem card_lemma31 : PaperLemma31 := by
  intro d hd τ hτ hτ1
  obtain ⟨D₀, hD₀, hD₀1, u, hu0, huLast, hunorm, hdiv⟩ :=
    IspMinimal.exists_multipliers d τ hτ
  refine ⟨D₀ + 1, by omega, u, ?_, ?_, ?_, ?_⟩
  · exact hu0
  · exact (congrArg u (idx_last D₀)).trans huLast
  · intro j hj0 hjL
    have hj0' : j ≠ 0 := by
      intro hj
      apply hj0
      exact hj
    have hjL' : j ≠ Fin.last D₀ := by
      intro hj
      apply hjL
      exact hj.trans (idx_last D₀).symm
    exact hunorm j hj0' hjL'
  · simpa using hdiv

/-- **C3.2 (strong form).**  The same conversion, without the hypotheses `d ≥ 1` and
`τ ≤ 1` that the paper states and the artefact does not need. -/
theorem card_lemma31_strong : PaperLemma31Strong := by
  intro d τ hτ
  obtain ⟨D₀, hD₀, hD₀1, u, hu0, huLast, hunorm, hdiv⟩ :=
    IspMinimal.exists_multipliers d τ hτ
  refine ⟨D₀ + 1, by omega, u, ?_, ?_, ?_, ?_⟩
  · exact hu0
  · exact (congrArg u (idx_last D₀)).trans huLast
  · intro j hj0 hjL
    have hj0' : j ≠ 0 := by
      intro hj
      apply hj0
      exact hj
    have hjL' : j ≠ Fin.last D₀ := by
      intro hj
      apply hjL
      exact hj.trans (idx_last D₀).symm
    exact hunorm j hj0' hjL'
  · simpa using hdiv

section APIFacts

/-- The API facts the card relies on, kept as executable statements. -/
example (a b : Fin 7) (h : a.val = b.val) : a = b := by
  exact Fin.ext h
example (n : ℕ) (h : 5 < n + 1) : (⟨5, h⟩ : Fin (n + 1)).val = 5 := by
  rfl
example (n : ℕ) : (Fin.last n : Fin (n + 1)).val = n := by
  rfl
example (n : ℕ) : ((0 : Fin (n + 1)) : ℕ) = 0 := by
  rfl
end APIFacts

end CardC32
-- ==== Card_C4_1.lean ====
/- C4.1 — Theorem card: the tail-sum bound, paper section 4.1, equation (2).

Card statement (paper form):  if gamma_m <= 2^(-m-2) mu_n for every m > n, then
sum_{m>n} gamma_m <= mu_n / 4.

Lean form: the same bound on finite tails, which is what can be checked:
  ∑ j ∈ Finset.range k, γ (n+1+j) ≤ μ * (1/4 - (1/2)^(k+2)),
and the paper's (2) as the corollary ∑ j ∈ Finset.range k, γ (n+1+j) ≤ μ / 4.

The hypothesis is stated here directly, with no record; the artefact obtains it from the field
γ_le of the abstract IspMinimal.Tower record (Minimal/Tower.lean:60), whose content for the
actual construction is discharged by Minimal/Construction.lean:
  Link.γ_le    (Construction.lean:82)
  → linkSeq      (Construction.lean:170)
  → tower.γ_le   (Construction.lean:200).

The induction below mirrors Tower.sum_gam_le (Minimal/Tower.lean:152).  One presentational
difference: the artefact proves the exponent identity (1/2)^(k+2) = 2 * (1/2)^(k+1+2) by ring,
whereas the card derives it from pow_succ and linarith; the mathematics is the same.

Evidence label: KERNEL_CHECKED (this file) for the arithmetic; the provenance chain is recorded in
the card document and is not a theorem. -/

namespace IspMinimal
namespace CardC41

open Polynomial

variable {n k : ℕ}

/-- **C4.1.** Tail-sum bound on the gamma-sequence: a geometric-series estimate, stated
standalone on finite tails. -/
theorem card_sum_gam_le (μ : ℝ) (γ : ℕ → ℝ)
    (hμ : 0 ≤ μ) (hγ : ∀ m, n < m → γ m ≤ (1 / 2) ^ (m + 2) * μ) :
    ∑ j ∈ Finset.range k, γ (n + 1 + j) ≤ μ * (1 / 4 - (1 / 2) ^ (k + 2)) := by
  induction k with
  | zero => norm_num [Finset.sum_range_zero]
  | succ k ih =>
    rw [Finset.sum_range_succ]
    have h := hγ (n + k + 1) (by omega)
    rw [show n + k + 1 + 2 = n + k + 3 by omega] at h
    rw [show n + k + 1 = n + 1 + k by ring] at h
    have h2 : (1 / 2 : ℝ) ^ (n + k + 3) * μ ≤ (1 / 2) ^ (k + 1 + 2) * μ :=
      mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega))
        hμ
    have hpow : (1 / 2 : ℝ) ^ (k + 1 + 2) = (1 / 2) ^ (k + 2) * (1 / 2) := by
      rw [show k + 1 + 2 = (k + 2) + 1 by omega, pow_succ]
    have e2 : (1 / 2 : ℝ) ^ (k + 2) = 2 * (1 / 2) ^ (k + 1 + 2) := by
      linarith
    rw [e2] at ih
    linarith

/-- **C4.1 corollary (paper equation (2)).** The tail of the gamma-sequence is at most mu/4. -/
theorem card_sum_gam_le_quarter (μ : ℝ) (γ : ℕ → ℝ)
    (hμ : 0 ≤ μ) (hγ : ∀ m, n < m → γ m ≤ (1 / 2) ^ (m + 2) * μ) :
    ∑ j ∈ Finset.range k, γ (n + 1 + j) ≤ μ / 4 := by
  have h := card_sum_gam_le (n := n) (k := k) μ γ hμ hγ
  calc ∑ j ∈ Finset.range k, γ (n + 1 + j) ≤ μ * (1 / 4 - (1 / 2) ^ (k + 2)) := h
    _ ≤ μ / 4 := by
      have hpos : 0 ≤ (1 / 2 : ℝ) ^ (k + 2) := by positivity
      have h1 : (1 / 4 : ℝ) - (1 / 2) ^ (k + 2) ≤ 1 / 4 := by linarith [hpos]
      have h2 : μ * (1 / 4 - (1 / 2) ^ (k + 2)) ≤ μ * (1 / 4) :=
        mul_le_mul_of_nonneg_left h1 hμ
      linarith [h2]

end CardC41
end IspMinimal
-- ==== Card_C5_1.lean ====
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
-- ==== axiom audit ====
#print axioms IspMinimal.CardC31.card_commute
#print axioms CardC32.card_lemma31
#print axioms CardC32.card_lemma31_strong
#print axioms IspMinimal.CardC41.card_sum_gam_le
#print axioms IspMinimal.CardC41.card_sum_gam_le_quarter
#print axioms CardC51.card_signspace
#print axioms CardC51.card_markov
#print axioms CardC51.card_chebyshev_quarter
