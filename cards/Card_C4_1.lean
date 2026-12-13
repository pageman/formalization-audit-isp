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
import Minimal.Tower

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
