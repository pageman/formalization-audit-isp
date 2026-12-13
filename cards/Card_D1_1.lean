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
import Minimal.Main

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