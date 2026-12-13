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
import Minimal.Limit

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