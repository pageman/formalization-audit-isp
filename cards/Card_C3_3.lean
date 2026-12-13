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
import Minimal.Tower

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
