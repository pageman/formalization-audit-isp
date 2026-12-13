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
import Minimal.Tower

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
