import Minimal.Lemma1
import Minimal.Lemma2Setup
import Minimal.Lemma2
import Minimal.Tower
import Minimal.Limit
import Minimal.Main
import Statement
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
-- ==== Card_C1_2.lean ====
/- Card C1.2 — the paper's Theorem 1.1 *with* its norm clause (paper §1).

Paper: Theorem 1.1, paper.tex:32-34, and the clause at paper.tex:36: "The operator is
constructed in Section 4 and has ‖T‖ ≤ 1".

Artefact: IspMinimal.exists_no_invariant_subspace (Minimal/Main.lean:30) states Theorem 1.1
*without* the norm clause; the norm clause lives one level down, in the limit operator:
IspMinimal.exists_limit (Minimal/Limit.lean:391) produces T with 𝔗.IsLimit J T, and
IsLimit.norm_le (Minimal/Limit.lean:342) is the field `‖T‖ ≤ 1`.

What this card does: it states the paper's theorem as the paper writes it — with the norm
clause — and proves it, showing that the clause is available in the artefact even though the
artefact's headline theorem does not carry it.

What this card does NOT establish: that the artefact's *main theorem* states the norm clause.
It does not: the card supplies it by re-deriving the limit operator the way Main.lean does.

Evidence label: KERNEL_CHECKED (this file). -/

namespace CardC12

open Polynomial Module
open scoped InnerProductSpace

/-- The paper's Theorem 1.1 (paper.tex:32-34) together with the clause of paper.tex:36,
"the operator is constructed in Section 4 and has ‖T‖ ≤ 1". -/
def PaperThm11WithNorm : Prop :=
    ∃ T : IspMinimal.ℓ2 →L[ℂ] IspMinimal.ℓ2, ‖T‖ ≤ 1 ∧
      ∀ M : Submodule ℂ IspMinimal.ℓ2,
        IsClosed (M : Set IspMinimal.ℓ2) → (∀ x ∈ M, T x ∈ M) → M = ⊥ ∨ M = ⊤

/-- **C1.2.**  The paper's Theorem 1.1, with its norm clause, holds on ℓ². -/
theorem card_thm11_with_norm : PaperThm11WithNorm := by
  obtain ⟨J, hJ⟩ := IspMinimal.exists_embed IspMinimal.tower.K IspMinimal.tower.V
    IspMinimal.tower.rank_lt
  obtain ⟨T, hT⟩ := IspMinimal.tower.exists_limit J hJ
  refine ⟨T, hT.norm_le, ?_⟩
  intro M hM hinv
  exact IspMinimal.tower.no_invariant_subspace J hJ T hT M hM hinv

end CardC12
-- ==== Card_C4_2.lean ====
/- Card C4.2 — paper §4: the estimate (3) and the embeddings, lifted from the Tower.

Paper, §4, eq. (3): "With V_m^± : K_m → K_{m−1} the maps V^± of the step to level m,
V_m^± b = b (b ∈ K_{m−1}), ½ Σ_± ‖V_m^± v‖² = ‖v_0‖² + ‖v_{D−1}‖² ≤ ‖v‖² (v ∈ K_m)."
(paper.tex:95)

Artefact: the Tower record (Minimal/Tower.lean:60) carries the fields Vm_V (Tower.lean:92),
Vp_V (Tower.lean:94) and pyth (Tower.lean:97), each with the paper's (3) in its docstring.

What this card does: it lifts the paper's (3) out of the artefact's record.  The paper's
*equality* ½ Σ_± ‖V_m^± v‖² = ‖v_0‖² + ‖v_{D−1}‖² has **no** Lean counterpart: the artefact
formalises only the inequality.  That is a *partial* row of the concordance table, and it is
recorded as such rather than smoothed over.

Evidence label: KERNEL_CHECKED (this file); the missing equality is SOURCE_LOCATED (read of
Minimal/Tower.lean:97). -/

namespace CardC42

open Polynomial Module
open scoped InnerProductSpace

variable {𝔗 : IspMinimal.Tower}

/-- **C4.2a.**  Paper (3): ½ Σ_± ‖V_m^± v‖² ≤ ‖v‖². -/
theorem card_pyth (n : ℕ) (v : 𝔗.K (n + 1)) :
    (‖𝔗.Vm n v‖ ^ 2 + ‖𝔗.Vp n v‖ ^ 2) / 2 ≤ ‖v‖ ^ 2 :=
  𝔗.pyth n v

/-- **C4.2b.**  Paper (3): V⁻_m b = b for b ∈ K_{m−1}. -/
theorem card_Vm_V (n : ℕ) (b : 𝔗.K n) : 𝔗.Vm n (𝔗.V n b) = b :=
  𝔗.Vm_V n b

/-- **C4.2c.**  Paper (3): V⁺_m b = b for b ∈ K_{m−1}. -/
theorem card_Vp_V (n : ℕ) (b : 𝔗.K n) : 𝔗.Vp n (𝔗.V n b) = b :=
  𝔗.Vp_V n b

end CardC42
-- ==== Card_C5_3.lean ====
/- Card C5.3 — paper §5: the Splitting step and the budget ρ_N, lifted from the Tower.

Paper, §5 "Splitting": "For any family A_s ∈ I₁(T_n), with C = E_s(V^s)*A_sV^s, there is
A ∈ I₁(T_N) with ‖A − C‖ ≤ ρ_N := Σ_{n<m≤N} γ_m."

Artefact: IspMinimal.splitting (Minimal/Tower.lean:374) is the paper's sentence — its docstring
reads "**Splitting** (paper): for any family A_s ∈ I₁(T_n) there is A ∈ I₁(T_N) with
‖A − C‖ ≤ ρ_N" — and IspMinimal.rho (Minimal/Tower.lean:365) is the paper's budget, with its
own docstring "Paper: ρ_N := Σ_{n<m≤N} γ_m with n = b, N = b + k".

What this card does: it lifts the paper's Splitting sentence out of the artefact's record, and
unfolds ρ_N so that the paper's *sum* is visible in the card rather than hidden behind a def.

Evidence label: KERNEL_CHECKED (this file). -/

namespace CardC53

open Polynomial Module
open scoped InnerProductSpace

variable {𝔗 : IspMinimal.Tower}

/-- **C5.3a.**  The paper's Splitting step: for any family A_s ∈ I₁(T_n), with C the averaging,
there is A ∈ I₁(T_N) with ‖A − C‖ ≤ ρ_N. -/
theorem card_splitting (b k : ℕ) (A : (Fin k → Bool) → (𝔗.K b →L[ℂ] 𝔗.K b))
    (hA : ∀ s, A s ∈ IspMinimal.I1 (𝔗.T b)) :
    ∃ A' ∈ IspMinimal.I1 (𝔗.T (b + k)), ‖A' - 𝔗.Cop b k A‖ ≤ 𝔗.rho b k :=
  𝔗.splitting b k A hA

/-- **C5.3b.**  The paper's budget ρ_N := Σ_{n<m≤N} γ_m, with n = b and N = b + k, unfolded. -/
theorem card_rho (b k : ℕ) :
    𝔗.rho b k = ∑ j ∈ Finset.range k, 𝔗.gam (b + 1 + j) := rfl

end CardC53
-- ==== Card_C1_3.lean ====
/- Card C1.3 — the *pairing* of the two Lean copies of the paper's Theorem 1.1 (paper §1).

Paper: Theorem 1.1, paper.tex:32-34, with the norm clause at paper.tex:36.

Two Lean copies of that one sentence exist in the artefact:
  * the interface copy `Statement.OnL2` (Statement.lean:21) — the paper-facing statement;
  * the route copy `IspMinimal.exists_no_invariant_subspace` (Minimal/Main.lean:30) — the
    theorem the development actually proves.
Diffo's pairing rules (i) "every definition gets an explicit status" and (iv) "accepting a
pair triggers a search for other copies" require the two to be *paired*, not merely quoted:
a theorem governs only the copy named in its statement unless the copies are proved equal.
The artefact uses the pairing silently (Solution.lean:18); this card states it.

What this card does:
  * C1.3a: the two copies are the same proposition (a pairing theorem, new formalisation);
  * C1.3b: the paper's Theorem 1.1 *with* its norm clause, in the paper's own interface
    module's notation.

What this card does NOT establish: that the artefact's route copy carries the norm clause — it
does not (the clause lives in `IsLimit.norm_le`, Minimal/Limit.lean:342, and card C1.2
supplies it); and nothing about mathematical correctness.

Evidence label: KERNEL_CHECKED (this file); the copy census is SOURCE_LOCATED. -/

namespace CardC13

open Polynomial Module
open scoped InnerProductSpace

/-- The artefact's headline theorem (Minimal/Main.lean:30), as a proposition. -/
def ArtThm11 : Prop :=
    ∃ T : IspMinimal.ℓ2 →L[ℂ] IspMinimal.ℓ2, ∀ M : Submodule ℂ IspMinimal.ℓ2,
      IsClosed (M : Set IspMinimal.ℓ2) → (∀ x ∈ M, T x ∈ M) → M = ⊥ ∨ M = ⊤

/-- The paper's Theorem 1.1 as the artefact's *interface* module states it (Statement.lean:21). -/
def PaperThm11 : Prop := Statement.OnL2

/-- **C1.3a (the pairing).**  The two Lean copies of the paper's Theorem 1.1 — the interface
copy `Statement.OnL2` and the route copy `IspMinimal.exists_no_invariant_subspace` — are the
same statement.  This is the equality Diffo's Prop 3.4 ("another copy") asks for: without it,
a verdict computed on one copy says nothing about the other. -/
theorem copies_eq : ArtThm11 ↔ PaperThm11 := by
  constructor
  · intro h
    exact h
  · intro h
    exact h

/-- The paper's Theorem 1.1 together with the clause of paper.tex:36, "the operator is
constructed in Section 4 and has ‖T‖ ≤ 1", in the paper's own interface notation. -/
def PaperThm11Full : Prop :=
    ∃ T : Statement.L2 →L[ℂ] Statement.L2, ‖T‖ ≤ 1 ∧
      ∀ M : Submodule ℂ Statement.L2,
        IsClosed (M : Set Statement.L2) → (∀ x ∈ M, T x ∈ M) → M = ⊥ ∨ M = ⊤

/-- **C1.3b.**  The paper's Theorem 1.1, with its norm clause, on the paper's own ℓ². -/
theorem card_thm11_full : PaperThm11Full := by
  obtain ⟨J, hJ⟩ := IspMinimal.exists_embed IspMinimal.tower.K IspMinimal.tower.V
    IspMinimal.tower.rank_lt
  obtain ⟨T, hT⟩ := IspMinimal.tower.exists_limit J hJ
  refine ⟨T, hT.norm_le, ?_⟩
  intro M hM hinv
  exact IspMinimal.tower.no_invariant_subspace J hJ T hT M hM hinv

end CardC13
-- ==== Card_C3_3.lean ====
/- Card C3.3 — the paper's Lemma 3.2(b) Reach and Lemma 3.2(c) Split, in the paper's own
constants (paper §3).

Paper: Lemma 3.2, paper.tex:59-68; (b) Reach at paper.tex:65, (c) Split at paper.tex:66.

Copies in the artefact (the copy census, cards/diffo_copy_census.md): Reach has FIVE copies
(`IsBlock.reach`, Blocks.lean:445; `Link.reach`, Construction.lean:89; `qual_reach`,
Lemma2Reach.lean:42; `reach_of_qual`, Lemma2Reach.lean:86; `Tower.reach`, Tower.lean:99), and
the Split family has FIFTEEN (including `IspMinimal.split`, Lemma2Split.lean:310,
`Tower.split_op`, Tower.lean:332, and `Tower.splitting`, Tower.lean:374).  The copy quoted
here is the one the tower route uses — `Tower.reach` (Tower.lean:99) and `Tower.split_op`
(Tower.lean:332) — because those are the copies that carry the paper's *content* (the
constant µ of the tower, and the operator norm `24 L_n τ_{n+1}`); the block-level copies
(`qual_reach`, `reach_of_qual`) are the algebraic and compactness halves of the paper's
argument, i.e. a different claim, and `IspMinimal.split` carries fifteen preconditions
where the paper states one.

A convention note: the paper's ⟨·,·⟩ is linear in the first variable (paper.tex:41) while
Mathlib's ⟪·,·⟫ is linear in the second; the artefact's ⟪w, A v⟫ is therefore the conjugate
of the paper's ⟨A v, w⟩.  The quantity the paper bounds is the real part, and the real part
is unaffected by conjugation: the statements are the same.

Evidence label: KERNEL_CHECKED (this file); the copy census is SOURCE_LOCATED. -/

namespace CardC33

open Polynomial Module
open scoped InnerProductSpace

variable {𝔗 : IspMinimal.Tower}

/-- **C3.3a.**  The paper's Lemma 3.2(b) Reach, for the tower's block `(K_{n+1}, T_{n+1})`:
if `‖v‖, ‖w‖ ≤ 2` and `‖V⁻ v‖, ‖V⁺ w‖ ≥ 1/2`, then some `A ∈ I₁(T_{n+1})` has
`Re⟨Av, w⟩ ≥ µ_{n+1}`. -/
theorem card_reach (n : ℕ) (v w : 𝔗.K (n + 1))
    (h1 : ‖v‖ ≤ 2) (h2 : ‖w‖ ≤ 2) (h3 : 1 / 2 ≤ ‖𝔗.Vm n v‖) (h4 : 1 / 2 ≤ ‖𝔗.Vp n w‖) :
    ∃ A ∈ IspMinimal.I1 (𝔗.T (n + 1)), 𝔗.μ (n + 1) ≤ (⟪w, A v⟫_ℂ).re :=
  𝔗.reach n v w h1 h2 h3 h4

/-- **C3.3b.**  The paper's Lemma 3.2(c) Split, with the paper's constant `24 L_n τ_{n+1}`:
for `A_± ∈ I₁(T_n)` some `G ∈ I₁(T_{n+1})` has
`‖G − A₋ ⊕ 0 ⊕ ⋯ ⊕ 0 ⊕ A₊‖ ≤ 24 L τ`, the operator `A₋ ⊕ 0 ⊕ ⋯ ⊕ 0 ⊕ A₊` being the
artefact's `Tower.sep`, i.e. `½((V⁺)*A₊V⁺ + (V⁻)*A₋V⁻)` (Tower.lean:104, 268-299). -/
theorem card_split (n : ℕ) (Ap Am : 𝔗.K n →L[ℂ] 𝔗.K n)
    (hAp : Ap ∈ IspMinimal.I1 (𝔗.T n)) (hAm : Am ∈ IspMinimal.I1 (𝔗.T n)) :
    ∃ G ∈ IspMinimal.I1 (𝔗.T (n + 1)),
      ‖G - 𝔗.sep n Ap Am‖ ≤ 24 * IspMinimal.Lconst (𝔗.T n) * 𝔗.τ (n + 1) := by
  obtain ⟨G, hG, h⟩ := 𝔗.split_op n Ap Am hAp hAm
  refine ⟨G, hG, ?_⟩
  rw [𝔗.gam_succ] at h
  exact h

end CardC33
-- ==== Card_C4_3.lean ====
/- Card C4.3 — the paper's γ-inequality in the paper's own `min` form, and the tail bound (2)
(paper §4).

Paper, §4 (construction):
  `γ_{n+1} := 24 L_n τ_{n+1} ≤ 2^{−n−3} min(µ_0, …, µ_n)`      (paper.tex:89)
  `Σ_{m>n} γ_m ≤ µ_n / 4`                                      (paper.tex:92, eq. (2))

Artefact: the `Tower` record's field `γ_le` (Tower.lean:85) states the *per-index* form
`∀ n k, k ≤ n → 24 * Lconst (T n) * τ (n+1) ≤ (1/2)^(n+3) * µ k`; the paper states the
`min` form.  The two are not the same text, so the campaign's hypothesis-set differential
(cards/diffo_hyp_differential.md) had to classify the difference.  This card *discharges*
it: the paper's `min` form follows from the artefact's per-index field, so the copy is
sufficient for the paper's claim.

The tail bound: the artefact's `Tower.sum_gam_le` (Tower.lean:152) gives the finite form
`Σ_{j<k} γ_{n+1+j} ≤ µ_n (1/4 − 2^{−k−2})`; the paper's (2) is the infinite-tail form
`Σ_{m>n} γ_m ≤ µ_n/4`.  The card states the paper's (2) in the finite form the artefact
supports, with the paper's constant 1/4.

Evidence label: KERNEL_CHECKED (this file) + NEW_FORMALISATION (the `min` form and the 1/4
tail bound are not stated in the artefact). -/

namespace CardC43

open Polynomial Module
open scoped InnerProductSpace

variable {𝔗 : IspMinimal.Tower}

/-- The paper's `min(µ_0, …, µ_n)`. -/
noncomputable def muMin (𝔗 : IspMinimal.Tower) (n : ℕ) : ℝ :=
  Finset.min' ((Finset.range (n + 1)).image 𝔗.μ)
    ⟨𝔗.μ n, Finset.mem_image.mpr ⟨n, Finset.mem_range.mpr (Nat.lt_succ_self n), rfl⟩⟩

/-- **C4.3a.**  The paper's `γ_{n+1} := 24 L_n τ_{n+1}`. -/
theorem card_gam_def (n : ℕ) :
    𝔗.gam (n + 1) = 24 * IspMinimal.Lconst (𝔗.T n) * 𝔗.τ (n + 1) :=
  𝔗.gam_succ n

/-- **C4.3b.**  The paper's γ-inequality, in the paper's own `min` form:
`γ_{n+1} ≤ 2^{−n−3} min(µ_0, …, µ_n)`.  Derived from the artefact's per-index field
`Tower.γ_le` — this is the discharge of the hypothesis-set difference between the two copies
of the claim. -/
theorem card_gam_le_min (n : ℕ) :
    𝔗.gam (n + 1) ≤ (1 / 2) ^ (n + 3) * muMin 𝔗 n := by
  have hmem : muMin 𝔗 n ∈ (Finset.range (n + 1)).image 𝔗.μ := Finset.min'_mem _ _
  obtain ⟨k, hk, hkmin⟩ := Finset.mem_image.mp hmem
  have hk' : k ≤ n := by
    have h2 := Finset.mem_range.mp hk
    omega
  have h := 𝔗.γ_le n k hk'
  calc 𝔗.gam (n + 1) = 24 * IspMinimal.Lconst (𝔗.T n) * 𝔗.τ (n + 1) := 𝔗.gam_succ n
    _ ≤ (1 / 2) ^ (n + 3) * 𝔗.μ k := h
    _ = (1 / 2) ^ (n + 3) * muMin 𝔗 n := by rw [hkmin]

/-- **C4.3c.**  The paper's (2), `Σ_{m>n} γ_m ≤ µ_n / 4`, in the finite form the artefact
supports: the tail `γ_{n+1} + … + γ_{n+k}` is at most `µ_n / 4`. -/
theorem card_sum_gam_le (n k : ℕ) :
    (∑ j ∈ Finset.range k, 𝔗.gam (n + 1 + j)) ≤ 𝔗.μ n / 4 := by
  have h := 𝔗.sum_gam_le n k
  have hpos : 0 ≤ 𝔗.μ n * (1 / 2 : ℝ) ^ (k + 2) :=
    mul_nonneg (𝔗.μ_pos n).le (by positivity)
  calc (∑ j ∈ Finset.range k, 𝔗.gam (n + 1 + j)) ≤ 𝔗.μ n * (1 / 4 - (1 / 2) ^ (k + 2)) := h
    _ ≤ 𝔗.μ n / 4 := by
        have hrewrite : 𝔗.μ n * (1 / 4 - (1 / 2) ^ (k + 2)) =
            𝔗.μ n / 4 - 𝔗.μ n * (1 / 2) ^ (k + 2) := by ring
        rw [hrewrite]
        linarith

end CardC43
-- ==== Card_C5_2.lean ====
/- Card C5.2 — the paper's `C = E_s (V^s)* A_s V^s` is the artefact's `Cop`: the mean operator,
proved in the artefact's own inner-product calculus (paper §5).

Paper, §5 Splitting (paper.tex:104): "For any family `A_s ∈ I₁(T_n)`, with
`C = E_s(V^s)*A_sV^s`, there is `A ∈ I₁(T_N)` with `‖A − C‖ ≤ ρ_N := Σ_{n<m≤N} γ_m`."

Artefact: `IspMinimal.splitting` (Minimal/Tower.lean:374) concludes
`‖A' − Cop b k A‖ ≤ ρ b k`, where `Cop` is defined by *recursion* on the height
(Minimal/Tower.lean:349-359).  The identity between the paper's `C` (the mean) and the
artefact's `Cop` (the recursion) is `Tower.inner_Cop` (Minimal/Tower.lean:349) — but that is a
statement about *inner products*, not about operators.  The operator-level identity, which is
what the paper's `‖A − C‖` needs, is not stated in the artefact: this is Diffo's reason
"leaves x out", live, for the copy of the Splitting claim.

What this card does: it defines the paper's mean operator `Mean` and proves
  * C5.2a: the two agree in every inner product (from `Tower.inner_Cop`);
  * C5.2b: the two agree *as operators* (by the separation of the inner product);
  * C5.2c: the paper's Splitting sentence, with the paper's `C`;
  * C5.2d: the paper's Fibers conclusion, with the paper's `C`;
so the §5 operator mismatch recorded in the referee report (layer iii) and in the differential
log is closed at the statement level.

What this card does NOT establish: that the artefact's route is the paper's route; and nothing
about mathematical correctness.

Evidence label: KERNEL_CHECKED (this file) + NEW_FORMALISATION (`Mean` and the operator-level
identity are not in the artefact). -/

namespace CardC52

open Polynomial Module
open scoped InnerProductSpace BigOperators

variable {𝔗 : IspMinimal.Tower}

/-- The paper's `C = E_s (V^s)* A_s V^s`, as an operator on `K_{b+k}`: the *mean* over the sign
strings, `E_s` being the average `2^{−k} Σ_s`. -/
noncomputable def Mean (𝔗 : IspMinimal.Tower) (b k : ℕ)
    (A : (Fin k → Bool) → (𝔗.K b →L[ℂ] 𝔗.K b)) : 𝔗.K (b + k) →L[ℂ] 𝔗.K (b + k) :=
  ((2 : ℂ) ^ k)⁻¹ •
    (∑ s ∈ (Finset.univ : Finset (Fin k → Bool)),
      ContinuousLinearMap.adjoint (𝔗.Vs b k s) ∘L (A s) ∘L (𝔗.Vs b k s))

/-- The paper's mean formula, term by term: the inner product of the mean with `w` is the
average of the inner products `⟨A_s V^s v, V^s w⟩`, one per sign string. -/
theorem mean_inner_sum (b k : ℕ) (A : (Fin k → Bool) → (𝔗.K b →L[ℂ] 𝔗.K b))
    (v w : 𝔗.K (b + k)) :
    ⟪w, (∑ s ∈ (Finset.univ : Finset (Fin k → Bool)),
        ContinuousLinearMap.adjoint (𝔗.Vs b k s) ∘L (A s) ∘L (𝔗.Vs b k s)) v⟫_ℂ
      = ∑ s ∈ (Finset.univ : Finset (Fin k → Bool)),
        ⟪𝔗.Vs b k s w, A s (𝔗.Vs b k s v)⟫_ℂ := by
  -- The sum runs over *operators*, so the argument cannot be pushed inside by
  -- Finset.sum_apply' (whose summands must be plain functions).  Push it inside by
  -- induction on the Finset, using the pointwise addition of continuous linear maps.
  have hpush : (∑ s ∈ (Finset.univ : Finset (Fin k → Bool)),
        ContinuousLinearMap.adjoint (𝔗.Vs b k s) ∘L (A s) ∘L (𝔗.Vs b k s)) v
      = ∑ s ∈ (Finset.univ : Finset (Fin k → Bool)),
        (ContinuousLinearMap.adjoint (𝔗.Vs b k s) ∘L (A s) ∘L (𝔗.Vs b k s)) v := by
    classical
    induction (Finset.univ : Finset (Fin k → Bool)) using Finset.induction_on with
    | empty => simp
    | @insert a s ha ih =>
      simp
  rw [hpush, inner_sum]
  simp only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.adjoint_inner_right]

/-- **C5.2a.**  The paper's mean and the artefact's recursion-defined `Cop` agree in every inner
product: the artefact's `Tower.inner_Cop` *is* the paper's mean formula
`⟨Cv, w⟩ = E_s⟨A_s V^s v, V^s w⟩` (paper.tex:104), in Mathlib's convention. -/
theorem mean_inner_eq (b k : ℕ) (A : (Fin k → Bool) → (𝔗.K b →L[ℂ] 𝔗.K b))
    (v w : 𝔗.K (b + k)) :
    ⟪w, Mean 𝔗 b k A v⟫_ℂ = ⟪w, 𝔗.Cop b k A v⟫_ℂ := by
  have hmean : ⟪w, Mean 𝔗 b k A v⟫_ℂ
      = ((2 : ℂ) ^ k)⁻¹ * (∑ s ∈ (Finset.univ : Finset (Fin k → Bool)),
          ⟪𝔗.Vs b k s w, A s (𝔗.Vs b k s v)⟫_ℂ) := by
    rw [Mean, smul_apply, inner_smul_right]
    rw [mean_inner_sum b k A v w]
  have hcop : ⟪w, 𝔗.Cop b k A v⟫_ℂ
      = ((2 : ℂ) ^ k)⁻¹ * (∑ s ∈ (Finset.univ : Finset (Fin k → Bool)),
          ⟪𝔗.Vs b k s w, A s (𝔗.Vs b k s v)⟫_ℂ) := by
    have h := 𝔗.inner_Cop b k A v w
    have hconv : (∑ s : Fin k → Bool, ⟪𝔗.Vs b k s w, A s (𝔗.Vs b k s v)⟫_ℂ)
        = ∑ s ∈ (Finset.univ : Finset (Fin k → Bool)),
            ⟪𝔗.Vs b k s w, A s (𝔗.Vs b k s v)⟫_ℂ := by rfl
    rw [h, hconv]
    field_simp
  rw [hmean, hcop]

/-- **C5.2b.**  The paper's mean *is* the artefact's `Cop`, as operators.  This is the
operator-level identity the artefact does not state. -/
theorem mean_eq_Cop (b k : ℕ) (A : (Fin k → Bool) → (𝔗.K b →L[ℂ] 𝔗.K b)) :
    Mean 𝔗 b k A = 𝔗.Cop b k A := by
  ext v
  have h : ∀ w : 𝔗.K (b + k), ⟪w, Mean 𝔗 b k A v⟫_ℂ = ⟪w, 𝔗.Cop b k A v⟫_ℂ :=
    fun w => mean_inner_eq b k A v w
  have h0 : ⟪Mean 𝔗 b k A v - 𝔗.Cop b k A v, Mean 𝔗 b k A v - 𝔗.Cop b k A v⟫_ℂ = 0 := by
    have hz := h (Mean 𝔗 b k A v - 𝔗.Cop b k A v)
    calc ⟪Mean 𝔗 b k A v - 𝔗.Cop b k A v, Mean 𝔗 b k A v - 𝔗.Cop b k A v⟫_ℂ
        = ⟪Mean 𝔗 b k A v - 𝔗.Cop b k A v, Mean 𝔗 b k A v⟫_ℂ -
          ⟪Mean 𝔗 b k A v - 𝔗.Cop b k A v, 𝔗.Cop b k A v⟫_ℂ := by rw [inner_sub_right]
        _ = 0 := by rw [hz]; ring
  rw [inner_self_eq_norm_sq_to_K] at h0
  have hn : ‖Mean 𝔗 b k A v - 𝔗.Cop b k A v‖ = 0 := by
    have hz : (‖Mean 𝔗 b k A v - 𝔗.Cop b k A v‖ : ℂ) = 0 := by
      have hz2 : (‖Mean 𝔗 b k A v - 𝔗.Cop b k A v‖ : ℂ) *
          (‖Mean 𝔗 b k A v - 𝔗.Cop b k A v‖ : ℂ) = 0 := by simpa [pow_two] using h0
      rcases mul_eq_zero.mp hz2 with hleft | hright
      · exact hleft
      · exact hright
    have hre : (‖Mean 𝔗 b k A v - 𝔗.Cop b k A v‖ : ℂ).re = 0 :=
      (Complex.ext_iff.mp hz).1
    exact_mod_cast hre
  exact sub_eq_zero.mp (norm_eq_zero.mp hn)

/-- **C5.2c.**  The paper's Splitting sentence, with the paper's `C` (the mean): for any family
`A_s ∈ I₁(T_n)`, there is `A ∈ I₁(T_N)` with `‖A − C‖ ≤ ρ_N`. -/
theorem card_splitting_mean (b k : ℕ) (A : (Fin k → Bool) → (𝔗.K b →L[ℂ] 𝔗.K b))
    (hA : ∀ s, A s ∈ IspMinimal.I1 (𝔗.T b)) :
    ∃ A' ∈ IspMinimal.I1 (𝔗.T (b + k)), ‖A' - Mean 𝔗 b k A‖ ≤ 𝔗.rho b k := by
  obtain ⟨A', hA', hbound⟩ := 𝔗.splitting b k A hA
  refine ⟨A', hA', ?_⟩
  rw [← mean_eq_Cop b k A] at hbound
  exact hbound

/-- **C5.2d.**  The paper's Fibers conclusion, with the paper's `C` (the mean): there is a
family `A_s ∈ I₁(T_n)` whose averaged operator `C` has `Re⟨Cv, w⟩ ≥ µ/2` (paper.tex:102).
The artefact's `Tower.fibers` states this for the recursion-defined `Cop`; card C5.2b
identifies the two. -/
theorem card_fibers (b k : ℕ) (a0 b0 : 𝔗.K b) (ha1 : ‖a0‖ ≤ 1) (ha2 : 7 / 8 ≤ ‖a0‖)
    (hb1 : ‖b0‖ ≤ 1) (hb2 : 7 / 8 ≤ ‖b0‖) (v w : 𝔗.K (b + 1 + k))
    (hv : ‖v - 𝔗.up (b + 1) k (𝔗.V b a0)‖ ≤ 1 / 8)
    (hw : ‖w - 𝔗.up (b + 1) k (𝔗.V b b0)‖ ≤ 1 / 8) :
    ∃ A : (Fin k → Bool) → (𝔗.K (b + 1) →L[ℂ] 𝔗.K (b + 1)),
      (∀ s, A s ∈ IspMinimal.I1 (𝔗.T (b + 1))) ∧
        𝔗.μ (b + 1) / 2 ≤ (⟪w, Mean 𝔗 (b + 1) k A v⟫_ℂ).re := by
  obtain ⟨A, hA, hbound⟩ := 𝔗.fibers b k a0 b0 ha1 ha2 hb1 hb2 v w hv hw
  refine ⟨A, hA, ?_⟩
  rw [← mean_eq_Cop (b + 1) k A] at hbound
  exact hbound

end CardC52
-- ==== Card_D1_1.lean ====
/- Card D1.1 — §1 disproof probe: *which* operator is the operator of Theorem 1.1?

Paper, §1 (paper.tex:33): "There is a bounded operator `T` on `ℓ²` whose only closed invariant
subspaces are `{0}` and `ℓ²`."  Paper, §4 (paper.tex:94-95): "The completion of `⋃ K_m` is
separable and … infinite-dimensional; so it is unitarily equivalent to `ℓ²`.  We fix such an
equivalence and regard `K_0 ⊂ K_1 ⊂ ⋯` as subspaces of `ℓ²`; … `T` is obtained as the *norm limit*
of the `T̂_n`."

The two operators:
  * the **paper's** `T` = the norm limit of the extensions `T̂_n` of `T_n` to `ℓ²`.  Such an operator
    satisfies the *exact* identity `T (J_n b) = J_n (T_n b)` on the dense union, because `T̂_n` is
    the extension of `T_n` and the extension agrees with `T_n` on `K_n`;
  * the **artefact's** `T` = the strong limit of the compressions `T_n P_n`
    (`Minimal/Limit.lean:270`, `exists_limit_op`), which satisfies only the *approximate* identity
    `‖T (J_n b) − J_n (T_n b)‖ ≤ 2 τ_{n+1} ‖b‖`.

So the paper's §5 argument is carried out with an operator the artefact never builds
(DEVIATIONS.md, paper.tex:113: "the operators `Â` are not built").  The question this card asks is
therefore not "is the theorem true?" but:

  **D1.1 (the probe).  Does the artefact's theorem cover the paper's operator?**

Sub-questions, all machine-checkable here:
  * D1.1a — is the operator pinned down by its action on the dense union?  (If yes, the two
    operators are the same operator *provided* they agree there; the paper's operator does, the
    artefact's does not.  This is the formal content of "We fix such an equivalence".)
  * D1.1b — the artefact's operator: the approximate identity, restated.
  * D1.1c — **the transfer**: an operator with the paper's *exact* identity satisfies the
    artefact's `IsLimit` interface (hence `Tower.no_invariant_subspace` applies to it), so the
    artefact's theorem does cover the paper's operator even though that operator is not built.
  * D1.1d — **the firing negative control**: the approximate identity does *not* entail the exact
    one, so D1.1c is not vacuous and the gap is real.

What this card does NOT establish: that the paper's `T̂_n` exist (they are not built); that the
artefact's route is the paper's route; and nothing about mathematical correctness.

Evidence label: KERNEL_CHECKED (this file) + NEW_FORMALISATION (D1.1a, D1.1c, D1.1d); the
artefact's side is SOURCE_LOCATED (Minimal/Limit.lean:128, 270, 348). -/

namespace CardD11

open Polynomial Module
open scoped InnerProductSpace BigOperators

noncomputable section

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

/-- **The density device.**  If `S ⊆ H` is closed and contains the union `⋃ₙ J n (K n)`, then
`S = H`.  This is the formal content of paper.tex:94 ("We fix such an equivalence and regard
`K_0 ⊂ K_1 ⊂ ⋯` as subspaces of `ℓ²`"): the union of the levels is dense in `H`.

NEW_FORMALISATION: the artefact uses `IsEmbed.dense` only in the ε-form
(`Minimal/Limit.lean:60`), and never in this closed-set form. -/
theorem card_closed_contains_dense {𝔗 : IspMinimal.Tower}
    (J : ∀ n, 𝔗.K n →ₗᵢ[ℂ] H) (hJ : IspMinimal.IsEmbed 𝔗.V J)
    (S : Set H) (hS : IsClosed S) (hsub : ∀ n (v : 𝔗.K n), J n v ∈ S) : S = Set.univ := by
  have hdense : ∀ x : H, x ∈ closure S := by
    intro x
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨N, hN⟩ := hJ.dense x (ε / 2) (by linarith)
    obtain ⟨v, hv⟩ := hN N le_rfl
    refine ⟨J N v, hsub N v, ?_⟩
    rw [dist_eq_norm]
    linarith [hv]
  rw [hS.closure_eq] at hdense
  ext x
  constructor
  · intro _
    trivial
  · intro _
    exact hdense x

/-- **D1.1a.**  *Density determines the operator.*  Two bounded operators on `H` that agree on the
union `⋃ₙ J n (K n)` agree everywhere.

NEW_FORMALISATION: not in the artefact; it is the formal content of the paper's "We fix such an
equivalence", and it is what makes the paper's operator and the artefact's operator comparable
at all. -/
theorem card_dense_determines_operator {𝔗 : IspMinimal.Tower}
    (J : ∀ n, 𝔗.K n →ₗᵢ[ℂ] H) (hJ : IspMinimal.IsEmbed 𝔗.V J)
    (T T' : H →L[ℂ] H) (h : ∀ n (v : 𝔗.K n), T (J n v) = T' (J n v)) : T = T' := by
  ext x
  have hzero : ∀ n (v : 𝔗.K n), (T - T') (J n v) = 0 := by
    intro n v
    rw [sub_apply, h n v, sub_self]
  have hS : IsClosed {y : H | (T - T') y = 0} :=
    isClosed_singleton.preimage (T - T').continuous
  have hall : {y : H | (T - T') y = 0} = Set.univ :=
    card_closed_contains_dense J hJ _ hS (fun n v => hzero n v)
  have hx : (T - T') x = 0 := by
    have : x ∈ ({y : H | (T - T') y = 0} : Set H) := by rw [hall]; trivial
    exact this
  exact sub_eq_zero.mp hx

/-- **D1.1b.**  The artefact's operator: the approximate identity on the dense union.
`Minimal/Limit.lean:270`, `exists_limit_op`, with `‖T‖ ≤ 1`.  SOURCE_LOCATED. -/
theorem card_artefact_operator_approximate_identity {𝔗 : IspMinimal.Tower}
    (J : ∀ n, 𝔗.K n →ₗᵢ[ℂ] H) (hJ : IspMinimal.IsEmbed 𝔗.V J) :
    ∃ T : H →L[ℂ] H, ‖T‖ ≤ 1 ∧
      ∀ n (v : 𝔗.K n), ‖T (J n v) - J n (𝔗.T n v)‖ ≤ 2 * 𝔗.τ (n + 1) * ‖v‖ := by
  obtain ⟨T, hT, hi⟩ := 𝔗.exists_limit_op J hJ
  exact ⟨T, hT, hi⟩

/-- **D1.1c.**  *The transfer.*  An operator satisfying the **paper's** defining property — the
exact identity `Tpaper (J n b) = J_n (T_n b)` on the dense union, which is what "the extension
`T̂_n` of `T_n`" buys (paper.tex:94) — satisfies the artefact's `IsLimit` interface, with **zero**
error.  Hence `Tower.no_invariant_subspace` applies to the paper's operator, even though that
operator is never built (paper.tex:113).

NEW_FORMALISATION: the artefact proves `IsLimit` only for its own strong-limit operator
(`Minimal/Limit.lean:391`, `exists_limit`); the statement "the paper's operator satisfies the
same interface" is nowhere in the artefact. -/
theorem card_paper_operator_satisfies_interface {𝔗 : IspMinimal.Tower}
    (J : ∀ n, 𝔗.K n →ₗᵢ[ℂ] H) (hJ : IspMinimal.IsEmbed 𝔗.V J)
    (Tpaper : H →L[ℂ] H) (hex : ∀ n (v : 𝔗.K n), Tpaper (J n v) = J n (𝔗.T n v)) :
    𝔗.IsLimit J Tpaper := by
  -- ‖Tpaper‖ ≤ 1 : Tpaper contracts the dense union, and {x | ‖Tpaper x‖ ≤ ‖x‖} is closed.
  have hS : IsClosed {x : H | ‖Tpaper x‖ ≤ ‖x‖} :=
    isClosed_le Tpaper.continuous.norm continuous_norm
  have hall : {x : H | ‖Tpaper x‖ ≤ ‖x‖} = Set.univ :=
    card_closed_contains_dense J hJ _ hS (fun n v => by
      change ‖Tpaper (J n v)‖ ≤ ‖J n v‖
      rw [hex n v]
      have h2 : ‖J n (𝔗.T n v)‖ = ‖𝔗.T n v‖ := (J n).norm_map _
      have h3 := ContinuousLinearMap.le_opNorm (𝔗.T n) v
      have h4 : ‖𝔗.T n‖ ≤ 1 := 𝔗.norm_T_le_one n
      have h6 : ‖𝔗.T n‖ * ‖v‖ ≤ ‖v‖ := by
        have h6' := mul_le_mul_of_nonneg_right h4 (norm_nonneg v)
        simpa using h6'
      have h3' : ‖𝔗.T n v‖ ≤ ‖v‖ := h3.trans h6
      have h5 : ‖J n v‖ = ‖v‖ := (J n).norm_map v
      linarith)
  have hnorm : ‖Tpaper‖ ≤ 1 := by
    refine ContinuousLinearMap.opNorm_le_bound _ (by norm_num) (fun x => ?_)
    have hx : x ∈ {x : H | ‖Tpaper x‖ ≤ ‖x‖} := by rw [hall]; trivial
    simpa using hx
  -- the compression estimate, with zero error
  have hhi : ∀ n (v : 𝔗.K n), ‖Tpaper (J n v) - J n (𝔗.T n v)‖ ≤ 2 * 𝔗.τ (n + 1) * ‖v‖ := by
    intro n v
    rw [hex n v, sub_self, norm_zero]
    have hτ : 0 ≤ 𝔗.τ (n + 1) := (𝔗.τ_pos _).le
    have hv : 0 ≤ ‖v‖ := norm_nonneg v
    positivity
  exact 𝔗.isLimit_of_inter J hJ Tpaper hnorm hhi

/-- **D1.1c′.**  The corollary the referee wants: *for the operator the paper actually builds*
(i.e. any operator with the paper's exact identity on the dense union), the artefact's theorem
gives the paper's Theorem 1.1 — with the paper's quantifier "only closed invariant subspaces
are `{0}` and `H`". -/
theorem card_paper_operator_has_no_invariant_subspace {𝔗 : IspMinimal.Tower}
    (J : ∀ n, 𝔗.K n →ₗᵢ[ℂ] H) (hJ : IspMinimal.IsEmbed 𝔗.V J)
    (Tpaper : H →L[ℂ] H) (hex : ∀ n (v : 𝔗.K n), Tpaper (J n v) = J n (𝔗.T n v))
    (M : Submodule ℂ H) (hM : IsClosed (M : Set H)) (hinv : ∀ x ∈ M, Tpaper x ∈ M) :
    M = ⊥ ∨ M = ⊤ := by
  have hT : 𝔗.IsLimit J Tpaper := card_paper_operator_satisfies_interface J hJ Tpaper hex
  exact 𝔗.no_invariant_subspace J hJ Tpaper hT M hM hinv

/-- **D1.1d (the firing negative control).**  The artefact's *approximate* identity does **not**
entail the paper's *exact* one: there is an operator on a one-dimensional space which satisfies
the analogue of the compression estimate `‖Tpaper v − Tn v‖ ≤ 2 τ ‖v‖` and fails the identity.
So the gap of D1.1b is real, and D1.1c is not a tautology.

The statement is over `ℝ` rather than `ℂ` because the interface estimate is field-agnostic; the
point is logical (an approximate hypothesis does not entail an exact conclusion).

NEW_FORMALISATION. -/
theorem card_control_approximate_does_not_force_exact :
    ∃ (Tpaper : ℝ →L[ℝ] ℝ) (Tn : ℝ →L[ℝ] ℝ) (τ : ℝ),
      (∀ (v : ℝ), ‖Tpaper v - Tn v‖ ≤ 2 * τ * ‖v‖) ∧
      ¬ (∀ (v : ℝ), Tpaper v = Tn v) := by
  have hest : ∀ (v : ℝ),
      ‖((3 : ℝ) • ContinuousLinearMap.id ℝ ℝ) v - (ContinuousLinearMap.id ℝ ℝ) v‖
        ≤ 2 * (1 : ℝ) * ‖v‖ := by
    intro v
    have h2 : ‖3 * v - v‖ = 2 * ‖v‖ := by
      have heq : 3 * v - v = 2 * v := by ring
      rw [heq, norm_mul, Real.norm_of_nonneg (by norm_num : (0:ℝ) ≤ 2)]
    rw [show ((3 : ℝ) • ContinuousLinearMap.id ℝ ℝ) v = 3 * v by simp [smul_apply],
      show (ContinuousLinearMap.id ℝ ℝ) v = v by rfl, h2]
    linarith
  have hne : ¬ (∀ (v : ℝ), ((3 : ℝ) • ContinuousLinearMap.id ℝ ℝ) v
      = (ContinuousLinearMap.id ℝ ℝ) v) := by
    intro h
    have hcontra := h 1
    simp [smul_apply] at hcontra
  exact ⟨(3 : ℝ) • ContinuousLinearMap.id ℝ ℝ, ContinuousLinearMap.id ℝ ℝ, (1 : ℝ), hest, hne⟩

end

end CardD11
-- ==== Card_D3_1.lean ====
/- Card D3.1 — §3 disproof probe: Lemma 3.2 as *stated* versus what the paper's *proof* of Reach needs.

Paper, §3, Lemma 3.2 (paper.tex:60-68):

> **Lemma 3.2 (step).** Let `(K,t)` be a block of dimension `d`, `L = L(t)`, `τ > 0`, `‖t‖ + τ ≤ 1`.
> There are `D ≥ 3`, a block `(K^D, S)` and `µ > 0` with: (a) `‖S − t⊗1‖ ≤ τ`, hence `‖S‖ ≤ 1`.
> (b) *Reach.* If `‖v‖, ‖w‖ ≤ 2` and `‖V^-v‖, ‖V^+w‖ ≥ ½`, some `A ∈ I₁(S)` has
> `Re⟨Av, w⟩ ≥ µ`.  (c) *Split.* …

Paper, §3, the proof of (b) (paper.tex:79) uses the inequality

> … `I(S)v = S^2C[S]v = ran S^{k+2}` with `k < d²`, which contains `ran S^{d²+1} ⊇ ran S^{Q−d²}`
> because `Q − d² ≥ d² + d`.

With `Q = d·D` this reads `D ≥ 2d + 1` — i.e. the proof needs **twice** the strength that the
statement announces (`D ≥ 3`).  In the artefact's indexing (the paper's `d` is the artefact's `q`;
the paper's `D` is the artefact's `d + 1`; the new block has dimension `Q = q·(d+1)`), the
inequality becomes `2q ≤ d`.

The artefact: `IspMinimal.lemma2` (Minimal/Lemma2.lean:48) states `2 ≤ d` — only `D ≥ 3`.  The
bound `2q ≤ d` *is* available (`IspMinimal.exists_multipliers`, Minimal/Lemma1.lean:297, gives
`2q ≤ d`), and `IspMinimal.qual_reach` (Minimal/Lemma2Reach.lean:42) *explicitly requires* it as
a hypothesis — so the artefact's **proof** is sound, while its **statement** of Lemma 3.2 is
weaker than the paper's proof of Reach needs.  That gap is the §3 disproof target, and it is
closed here in both directions:

  * D3.1a — the paper's Lemma 3.2, (a), (b), (c), verbatim in the artefact's terms, derived from
    the artefact's `lemma2` (the pairing; NEW_FORMALISATION).
  * D3.1b — the proof-critical inequality is *equivalent* to `2q ≤ d` (NEW_FORMALISATION).
  * D3.1c — **the firing negative control**: the artefact's `lemma2` *statement* (`2 ≤ d` only) is
    NOT sufficient; `q = 3, d = 2` is a counterexample.  The statement is genuinely weaker.
  * D3.1d — but the bound *is* available and *is* used: `exists_multipliers` supplies `2q ≤ d`,
    and `qual_reach` demands it.  The artefact is therefore sound; the statement is what should
    be strengthened (the actionable recommendation).
  * D3.1e — Lemma 3.1's shape: the artefact's `2q ≤ d` is exactly the paper's `D ≥ 2d + 1`.

Evidence label: KERNEL_CHECKED (this file) + NEW_FORMALISATION (D3.1a, D3.1b, D3.1c);
the artefact's side is SOURCE_LOCATED (Minimal/Lemma2.lean:48; Minimal/Lemma1.lean:297;
Minimal/Lemma2Reach.lean:42). -/

namespace CardD31

open Polynomial Module
open scoped InnerProductSpace BigOperators

noncomputable section

variable {K : Type} [NormedAddCommGroup K] [InnerProductSpace ℂ K] [FiniteDimensional ℂ K]

/-- **D3.1a.**  *The pairing.*  The paper's Lemma 3.2 — the existence of `D ≥ 3`, a block
`(K^D, S)`, a constant `µ > 0`, and the three clauses (a), (b) *Reach*, (c) *Split* — follows
from the artefact's `IspMinimal.lemma2` (Minimal/Lemma2.lean:48).  The artefact's `d` is the
paper's `D − 1`; the paper's `d` is the artefact's `q`.

NEW_FORMALISATION: the pairing is nowhere stated in the artefact. -/
theorem card_paper_lemma32 (t : K →L[ℂ] K) (q : ℕ) (ht : IspMinimal.IsBlock t q)
    (hq : 1 ≤ q) (τ : ℝ) (hτ : 0 < τ) (hn : ‖t‖ + τ ≤ 1) :
    ∃ d : ℕ, 2 ≤ d ∧ ∃ (S : IspMinimal.Pw d K →L[ℂ] IspMinimal.Pw d K) (μ : ℝ), 0 < μ ∧
      IspMinimal.IsBlock S (q * (d + 1)) ∧
      -- (a) `‖S − t⊗1‖ ≤ τ`, hence `‖S‖ ≤ 1`
      ‖S - IspMinimal.lift d t‖ ≤ τ ∧ ‖S‖ ≤ 1 ∧
      -- (b) Reach
      (∀ v w : IspMinimal.Pw d K, ‖v‖ ≤ 2 → ‖w‖ ≤ 2 → 1 / 2 ≤ ‖IspMinimal.Vminus d K v‖ →
        1 / 2 ≤ ‖IspMinimal.Vplus d K w‖ → ∃ A ∈ IspMinimal.I1 S, μ ≤ (⟪w, A v⟫_ℂ).re) ∧
      -- (c) Split
      (∀ Ap Am : K →L[ℂ] K, Ap ∈ IspMinimal.I1 t → Am ∈ IspMinimal.I1 t →
        ∃ G ∈ IspMinimal.I1 S, ‖G - IspMinimal.sepOp d Ap Am‖ ≤ 24 * IspMinimal.Lconst t * τ) := by
  obtain ⟨d, hd, S, μ, hμ, hblock, ha, hS1, hreach, hsplit⟩ :=
    IspMinimal.lemma2 t q ht hq τ hτ hn
  exact ⟨d, hd, S, μ, hμ, hblock, ha, hS1, hreach, hsplit⟩

/-- **D3.1b.**  *The proof-critical inequality.*  The paper's proof of Reach (paper.tex:79) needs
`Q − d² ≥ d² + d`, where `Q = d·D` is the dimension of the new block.  In the artefact's
indexing (`d` = paper's `d` = artefact's `q`; `D` = artefact's `d + 1`; `Q = q·(d+1)`) this is

      `q·(d+1) − q² ≥ q² + q`   ⟺   `2q ≤ d`,

i.e. exactly the paper's `D ≥ 2d + 1`, and exactly what `exists_multipliers` supplies.

NEW_FORMALISATION: the paper states only `D ≥ 3`; the artefact states only `2 ≤ d`. -/
theorem card_reach_needs_two_q_le_d (q d : ℝ) (hq : 0 < q) :
    ((q : ℝ) * ((d : ℝ) + 1) - (q : ℝ) ^ 2 ≥ (q : ℝ) ^ 2 + (q : ℝ)) ↔ (2 * (q : ℝ) ≤ (d : ℝ)) := by
  constructor
  · intro h
    nlinarith
  · intro h
    have hb : (0 : ℝ) ≤ (d : ℝ) - 2 * (q : ℝ) := by linarith
    have h' : (0 : ℝ) ≤ (q : ℝ) * ((d : ℝ) - 2 * (q : ℝ)) := mul_nonneg (le_of_lt hq) hb
    nlinarith

/-- **D3.1c (the firing negative control).**  The artefact's `lemma2` **statement** — which
announces only `2 ≤ d`, i.e. the paper's `D ≥ 3` — does *not* license the paper's proof of Reach:
the proof-critical inequality fails for `q = 3, d = 2`.  So the statement really is weaker than
the proof needs, and this is not a cosmetic remark.

NEW_FORMALISATION. -/
theorem card_control_lemma32_statement_is_insufficient :
    ¬ (∀ q d : ℝ, 0 < q → 2 ≤ d →
        ((q : ℝ) * ((d : ℝ) + 1) - (q : ℝ) ^ 2 ≥ (q : ℝ) ^ 2 + (q : ℝ))) := by
  intro h
  have hcontra := h 3 2 (by norm_num) (by norm_num)
  norm_num at hcontra

/-- **D3.1d.**  *The bound is available.*  The artefact's Lemma 3.1 (`exists_multipliers`,
Minimal/Lemma1.lean:297) delivers exactly `2q ≤ d`; and the artefact's algebraic half of Reach
(`qual_reach`, Minimal/Lemma2Reach.lean:42) *takes* `2q ≤ d` as an explicit hypothesis.  So the
artefact's **proof** of Lemma 3.2 is sound — the bound is present, it is simply not exposed by
the statement.

SOURCE_LOCATED (restatement of the artefact's statement). -/
theorem card_multipliers_supply_the_bound (q : ℕ) (r : ℝ) (hr : 0 < r) :
    ∃ d : ℕ, 2 * q ≤ d ∧ 1 ≤ d ∧ ∃ u : Fin (d + 1) → ℂ, u 0 = -1 ∧ u (Fin.last d) = 1 ∧
      (∀ t, t ≠ 0 → t ≠ Fin.last d → ‖u t‖ ≤ r) ∧
      (X : ℂ[X]) ^ q ∣ (∏ t, (1 - C (u t) * X)) - 1 := by
  obtain ⟨d, h1, h2, u, h3, h4, h5, h6⟩ := IspMinimal.exists_multipliers q r hr
  exact ⟨d, h1, h2, u, h3, h4, h5, h6⟩

/-- **D3.1d′.**  The algebraic half of Reach, with the bound displayed: `qual_reach` requires
`2q ≤ d` as an explicit hypothesis — this is the *dependency* the paper's proof of (b) has and
the artefact's `lemma2` statement hides.  SOURCE_LOCATED (restatement). -/
theorem card_qual_reach_requires_the_bound {d : ℕ}
    (T : K →L[ℂ] K) (q : ℕ) (hT0 : T ^ q = 0) (hq : 1 ≤ q) (hd : 2 * q ≤ d)
    (u : Fin (d + 1) → ℂ) (η ε : ℂ)
    (S : IspMinimal.Pw d K →L[ℂ] IspMinimal.Pw d K)
    (hB : IspMinimal.IsBlock S (q * (d + 1))) (hpow : S ^ q = ε • IspMinimal.yOp T u η)
    (ξ ζ : IspMinimal.Pw d K) (hξ : ξ 0 ≠ 0) (hζ : ζ (Fin.last d) ≠ 0) :
    ∃ A ∈ IspMinimal.Alg2 S, ⟪ζ, A ξ⟫_ℂ ≠ 0 := by
  exact IspMinimal.qual_reach T q hT0 hq hd u η ε S hB hpow ξ ζ hξ hζ

/-- **D3.1e.**  Lemma 3.1's shape, in the paper's indexing: the artefact's `2q ≤ d` is exactly the
paper's `D ≥ 2d + 1` (the paper's `d` is the artefact's `q`; the paper's `D` is the artefact's
`d + 1`).  NEW_FORMALISATION. -/
theorem card_lemma31_bound_in_paper_indexing (q : ℕ) (d : ℕ) (hd : 2 * q ≤ d) :
    2 * q + 1 ≤ d + 1 := by
  omega

end

end CardD31
-- ==== Card_D5_1.lean ====
/- Card D5.1 — §5 disproof probe: the margin of the Fibers step, and the fate of `2δ_N`.

Paper, §5, Fibers (paper.tex:102):

> … by Chebyshev, `‖V^sv − a‖ ≥ ¼` for at most a quarter of the `s`, and likewise for `w, b`.
> For the remaining `s` (at least half), `‖V^sv‖ ≤ 5/4` and, as `V_n^-a = a` and `‖V_n^-‖ = √2`,
> `‖V_n^-V^sv‖ ≥ 7/8 − √2/4 > ½`; likewise for `w` with `V_n^+`.

This is the **tightest numerical leaf of the whole paper**: `7/8 − √2/4 > ½` is equivalent to
`2√2 < 3`, and it is the only thing standing between the Fibers step and the Reach hypothesis
failing.  The card computes it, and — more usefully — computes the *exact* range of the constant
in which the whole step survives.

The perturbation is `ε`: the paper takes `a = P_{n−1}ξ` within `ε = 1/8` of `ξ`, so
`‖a‖ ≥ 1 − ε`; Chebyshev with threshold `θ = 2ε` keeps at most a quarter of the sign strings bad
(the count works out to an integer only because `θ = 2ε`); for a good `s`,
`‖V_n^-V^sv‖ ≥ ‖a‖ − √2·θ = 1 − ε − 2√2·ε`, and the Reach hypothesis asks for `> ½`.  Hence:

      the Fibers step works **iff** `ε·(1 + 2√2) < 1/2`, i.e. `ε < 1/(2 + 4√2) ≈ 0.130612`,

and the paper's `ε = 1/8 = 0.125` leaves a relative slack of ≈ 4.5 %.  This is the quantitative
certificate a referee should ask for: any disproof of the paper must push the constant past that
threshold.

Paper, §5, Limit (paper.tex:106-107) and the artefact's `Tower.limit_step`
(Minimal/Limit.lean:451): the paper concludes `Re⟨q(T)ξ, ζ⟩ ≥ µ/4 − δ_N > 0`; the artefact
concludes `µ/4 ≤ 2δ_N` (the `2δ_N` is a documented deviation, paper.tex:113).  The candidate
disproof "the factor 2 breaks the Limit step" is checked here and **fails**: the artefact's
inequality still forces `δ_N ≥ µ/8`, which contradicts `δ_N → 0`.

Theorems in this card:
  * D5.1a — the paper's leaf: `7/8 − √2/4 > ½` (and `2√2 < 3`).
  * D5.1b — the stability lemma: `ε·(1 + 2√2) < ½ ⟹ 1 − ε − 2√2·ε > ½`.
  * D5.1c — the *exact* range: the condition is equivalent, not merely sufficient.
  * D5.1d — the paper's `ε = 1/8` satisfies it (so the paper's step is certified, with slack).
  * D5.1e — the artefact's `limit_step` forces `δ_N ≥ µ/8`.
  * D5.1f — **the contradiction is still obtained**: from the artefact's `2δ_N` and the paper's
    hypotheses one still derives `False` (this *kills* the candidate disproof).
  * D5.1g — **the firing negative control**: the artefact's bound does *not* imply the paper's
    stronger bound, so the factor 2 is real (the deviation is genuine even though harmless).

Evidence label: KERNEL_CHECKED (this file) + NEW_FORMALISATION (D5.1b, D5.1c, D5.1f, D5.1g);
the artefact's side is SOURCE_LOCATED (Minimal/Limit.lean:451, 406; Minimal/Tower.lean:412). -/

namespace CardD51

open Polynomial Module Filter Topology
open scoped InnerProductSpace BigOperators

noncomputable section

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

/-- `√2 < 3/2`, i.e. `2√2 < 3`.  The artefact has this as a *private* lemma
(`Minimal/Tower.lean`, `sqrt2_lt`); it is re-derived here because it is the load-bearing
numerical fact of §5. -/
theorem card_sqrt2_lt_three_halves : Real.sqrt 2 < 3 / 2 := by
  rw [show (3 / 2 : ℝ) = Real.sqrt ((3 / 2) ^ 2) by rw [Real.sqrt_sq (by norm_num)]]
  exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)

/-- **D5.1a.**  The paper's leaf, verbatim: `7/8 − √2/4 > ½` (paper.tex:102).  Equivalently
`2√2 < 3`; the slack is `(3 − 2√2)/8 ≈ 0.0214`. -/
theorem card_reach_margin : (7 / 8 : ℝ) - Real.sqrt 2 / 4 > 1 / 2 := by
  have h := card_sqrt2_lt_three_halves
  nlinarith

/-- **D5.1b.**  *Stability of the Fibers step.*  If the constants of §5 are perturbed so that
`a` is within `ε` of `ξ` (instead of `1/8`), then the Reach hypothesis
`‖V_n^-V^sv‖ > ½` is still met whenever `ε·(1 + 2√2) < ½`.

This is the derivation: `‖a‖ ≥ 1 − ε`; the Chebyshev threshold is `θ = 2ε` (so that at most a
quarter of the sign strings are bad); for a good `s`,
`‖V_n^-V^sv‖ ≥ ‖a‖ − √2·‖V^sv − a‖ > 1 − ε − 2√2·ε`.

NEW_FORMALISATION: the paper states the case `ε = 1/8` only. -/
theorem card_reach_margin_stable (ε : ℝ) (hcond : ε * (1 + 2 * Real.sqrt 2) < 1 / 2) :
    1 - ε - 2 * Real.sqrt 2 * ε > 1 / 2 := by
  nlinarith

/-- **D5.1c.**  *The range is exact.*  The condition of D5.1b is not merely sufficient: it is
equivalent to the Fibers step's conclusion.  So the admissible range of the constant is exactly

      `ε < 1 / (2 + 4√2) ≈ 0.130612`,

and the paper's `ε = 1/8` sits at ≈ 96 % of the way to the boundary (relative slack ≈ 4.5 %).

NEW_FORMALISATION. -/
theorem card_reach_margin_exact (ε : ℝ) :
    (1 - ε - 2 * Real.sqrt 2 * ε > 1 / 2) ↔ (ε * (1 + 2 * Real.sqrt 2) < 1 / 2) := by
  constructor
  · intro h
    nlinarith
  · intro h
    nlinarith

/-- **D5.1d.**  The paper's `ε = 1/8` satisfies the condition (so the paper's own step is
certified, with the slack quantified by D5.1c). -/
theorem card_paper_epsilon_ok : (1 / 8 : ℝ) * (1 + 2 * Real.sqrt 2) < 1 / 2 := by
  have h := card_sqrt2_lt_three_halves
  nlinarith

/-- **D5.1e.**  The artefact's Limit step (`Minimal/Limit.lean:451`, `Tower.limit_step`) forces
`δ_N ≥ µ/8`: from `µ/4 ≤ 2δ_N` and `µ > 0`.  This is the quantitative form of "the `2δ_N` is
still a contradiction". -/
theorem card_limit_step_forces_delta {𝔗 : IspMinimal.Tower}
    (J : ∀ n, 𝔗.K n →ₗᵢ[ℂ] H) (hJ : IspMinimal.IsEmbed 𝔗.V J)
    (T : H →L[ℂ] H) (hT : 𝔗.IsLimit J T) (ξ ζ : H) (hξ : ‖ξ‖ = 1) (hζ : ‖ζ‖ = 1)
    (horth : ∀ q : ℂ[X], ⟪ζ, aeval T q ξ⟫_ℂ = 0) (b : ℕ)
    (hb1 : ‖ξ - IspMinimal.proj (J b) ξ‖ ≤ 1 / 8) (hb2 : ‖ζ - IspMinimal.proj (J b) ζ‖ ≤ 1 / 8)
    (k : ℕ) :
    𝔗.μ (b + 1) / 8 ≤
      ‖ξ - IspMinimal.proj (J (b + 1 + k)) ξ‖ + ‖ζ - IspMinimal.proj (J (b + 1 + k)) ζ‖ := by
  have h := 𝔗.limit_step J hJ T hT ξ ζ hξ hζ horth b hb1 hb2 k
  have hμ : 0 < 𝔗.μ (b + 1) := 𝔗.μ_pos _
  linarith

/-- **D5.1f.**  *The contradiction is still obtained.*  The artefact's `2δ_N` (a documented
deviation, paper.tex:113) does **not** break the Limit step: from the paper's hypotheses
(`⟨q(T)ξ, ζ⟩ = 0` for all polynomials, unit `ξ`, `ζ`, `a = P_bξ` within `1/8`) the artefact's own
`limit_step` together with `proj_tendsto` yields `False`.

**This kills the candidate disproof** "the Artefact's `2δ_N` in place of `δ_N` breaks the Limit
step".  The deviation is real (see D5.1g) but harmless.

NEW_FORMALISATION. -/
theorem card_limit_step_still_contradicts {𝔗 : IspMinimal.Tower}
    (J : ∀ n, 𝔗.K n →ₗᵢ[ℂ] H) (hJ : IspMinimal.IsEmbed 𝔗.V J)
    (T : H →L[ℂ] H) (hT : 𝔗.IsLimit J T) (ξ ζ : H) (hξ : ‖ξ‖ = 1) (hζ : ‖ζ‖ = 1)
    (horth : ∀ q : ℂ[X], ⟪ζ, aeval T q ξ⟫_ℂ = 0) (b : ℕ)
    (hb1 : ‖ξ - IspMinimal.proj (J b) ξ‖ ≤ 1 / 8) (hb2 : ‖ζ - IspMinimal.proj (J b) ζ‖ ≤ 1 / 8) :
    False := by
  have h1 := 𝔗.proj_tendsto J hJ ξ
  have h2 := 𝔗.proj_tendsto J hJ ζ
  have hμ : 0 < 𝔗.μ (b + 1) := 𝔗.μ_pos _
  have hshift : Tendsto (fun k : ℕ => b + 1 + k) atTop atTop :=
    Filter.tendsto_atTop_atTop.mpr fun n => ⟨n, fun k hk => by omega⟩
  have hsum : Tendsto (fun k : ℕ =>
      ‖ξ - IspMinimal.proj (J (b + 1 + k)) ξ‖ + ‖ζ - IspMinimal.proj (J (b + 1 + k)) ζ‖)
      atTop (𝓝 0) := by
    simpa [Function.comp_def] using ((h1.comp hshift).add (h2.comp hshift))
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hsum (𝔗.μ (b + 1) / 8) (by linarith)
  have hsmall := hN N le_rfl
  have hnn : 0 ≤ ‖ξ - IspMinimal.proj (J (b + 1 + N)) ξ‖ + ‖ζ - IspMinimal.proj (J (b + 1 + N)) ζ‖ :=
    add_nonneg (norm_nonneg _) (norm_nonneg _)
  rw [Real.dist_eq, abs_of_nonneg (by linarith)] at hsmall
  have hlim := card_limit_step_forces_delta J hJ T hT ξ ζ hξ hζ horth b hb1 hb2 N
  linarith

/-- **D5.1g (the firing negative control).**  The artefact's bound does **not** imply the paper's
stronger bound: `µ/4 ≤ 2δ` does not give `µ/4 ≤ δ`.  So the factor 2 in `Minimal/Limit.lean:451`
is a genuine weakening of the paper's statement (paper.tex:107) — it is only *harmless* because
`δ_N → 0` (D5.1f).

NEW_FORMALISATION. -/
theorem card_control_2delta_is_not_delta :
    ¬ (∀ (μ δ : ℝ), 0 < μ → μ / 4 ≤ 2 * δ → μ / 4 ≤ δ) := by
  intro h
  have hcontra := h (1 : ℝ) (1 / 5) (by norm_num) (by norm_num)
  norm_num at hcontra

end

end CardD51
-- ==== axiom audit ====
#print axioms IspMinimal.CardC31.card_commute
#print axioms CardC32.card_lemma31
#print axioms CardC32.card_lemma31_strong
#print axioms IspMinimal.CardC41.card_sum_gam_le
#print axioms IspMinimal.CardC41.card_sum_gam_le_quarter
#print axioms CardC51.card_signspace
#print axioms CardC51.card_markov
#print axioms CardC51.card_chebyshev_quarter
#print axioms CardC12.card_thm11_with_norm
#print axioms CardC42.card_pyth
#print axioms CardC42.card_Vm_V
#print axioms CardC42.card_Vp_V
#print axioms CardC53.card_splitting
#print axioms CardC53.card_rho
#print axioms CardC13.copies_eq
#print axioms CardC13.card_thm11_full
#print axioms CardC33.card_reach
#print axioms CardC33.card_split
#print axioms CardC43.card_gam_def
#print axioms CardC43.card_gam_le_min
#print axioms CardC43.card_sum_gam_le
#print axioms CardC52.mean_inner_sum
#print axioms CardC52.mean_inner_eq
#print axioms CardC52.mean_eq_Cop
#print axioms CardC52.card_splitting_mean
#print axioms CardC52.card_fibers
#print axioms CardD11.card_closed_contains_dense
#print axioms CardD11.card_dense_determines_operator
#print axioms CardD11.card_artefact_operator_approximate_identity
#print axioms CardD11.card_paper_operator_satisfies_interface
#print axioms CardD11.card_paper_operator_has_no_invariant_subspace
#print axioms CardD11.card_control_approximate_does_not_force_exact
#print axioms CardD31.card_paper_lemma32
#print axioms CardD31.card_reach_needs_two_q_le_d
#print axioms CardD31.card_control_lemma32_statement_is_insufficient
#print axioms CardD31.card_multipliers_supply_the_bound
#print axioms CardD31.card_qual_reach_requires_the_bound
#print axioms CardD31.card_lemma31_bound_in_paper_indexing
#print axioms CardD51.card_sqrt2_lt_three_halves
#print axioms CardD51.card_reach_margin
#print axioms CardD51.card_reach_margin_stable
#print axioms CardD51.card_reach_margin_exact
#print axioms CardD51.card_paper_epsilon_ok
#print axioms CardD51.card_limit_step_forces_delta
#print axioms CardD51.card_limit_step_still_contradicts
#print axioms CardD51.card_control_2delta_is_not_delta
