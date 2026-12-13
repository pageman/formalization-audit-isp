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
import Minimal.Tower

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
