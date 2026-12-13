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
import Minimal.Lemma2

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