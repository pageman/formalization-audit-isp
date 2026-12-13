/- Card T2.1 — the derivation chain from the artefact's statements to the paper's Theorem 1.1.

Paper section: §1 (Theorem 1.1, paper.tex:29-36).
Artefact: /workspace/isp_lean/isp-hilbert-spaces (commit 6bb031d7ecd6f25331359cd20e5d4333f389da9b).

What this card certifies, and what it does not:

  * The artefact's `Statement.OnL2` is *the paper's Theorem 1.1*, statement for statement
    (checked here by definitional unfolding, not by reading).
  * If a Hilbert space H carries an operator T whose only closed invariant subspaces are
    ⊥ and ⊤, and H is linearly isomorphic to ℓ², then the transported operator on ℓ² has
    the same property, so the paper's theorem follows.  This is the transport lemma below,
    kernel-checked.  (An *isometric* isomorphism is a special case; nothing in the argument
    uses the isometry, only the continuity of the isomorphism and of its inverse.)
  * The direction the artefact actually uses: the ℓ² theorem implies ¬ISP, because ℓ² is
    itself one of the spaces the invariant subspace problem quantifies over.  That
    derivation is transcribed here, so the direction of the chain is certified rather than
    assumed.
  * The link the artefact does NOT supply: from `¬ ISP` one obtains *some* H, but nothing
    exhibits an isomorphism H ≅ ℓ² for it.  The artefact does not need one: it builds the
    tower directly in ℓ² (Minimal/Limit.lean, the J_n from nested orthonormal bases) and
    proves `IspMinimal.exists_no_invariant_subspace` that way.  So the implication
    "¬ISP ⇒ Theorem 1.1" is NOT a statement the artefact makes; the card makes it
    conditional, and the conditional is what is proved here.

Evidence label: KERNEL_CHECKED for the theorems in this file; REFUSAL_TO_CERTIFY for the
unconditional implication, which is recorded in the card document and not asserted here. -/
import Statement
import Solution

namespace CardT21

open scoped Topology

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

/-- The paper's Theorem 1.1, restated in the card's own words (paper.tex:33): on
`ℓ²(ℕ, ℂ)` there is a bounded operator whose only closed invariant subspaces are `{0}` and `ℓ²`. -/
def PaperThm11 : Prop :=
    ∃ T : Statement.L2 →L[ℂ] Statement.L2, ∀ M : Submodule ℂ Statement.L2,
      IsClosed (M : Set Statement.L2) → (∀ x ∈ M, T x ∈ M) → M = ⊥ ∨ M = ⊤

/-- The artefact's statement `Statement.OnL2` *is* the paper's Theorem 1.1: the two
definitions unfold to the same proposition. -/
theorem onL2_is_paper_thm11 : Statement.OnL2 = PaperThm11 := rfl

/-- The operator on `ℓ²` obtained by transporting `T` along a linear isomorphism
`e : H ≃L ℓ²`: `e ∘ T ∘ e.symm`. -/
noncomputable def conjOp (e : H ≃L[ℂ] Statement.L2) (T : H →L[ℂ] H) : Statement.L2 →L[ℂ] Statement.L2 :=
  e.toContinuousLinearMap.comp (T.comp e.symm.toContinuousLinearMap)

/-- **T2.1a (transport).**  A linear isomorphism with `ℓ²` transports the property
"every closed invariant subspace is `⊥` or `⊤`". -/
theorem transport (e : H ≃L[ℂ] Statement.L2) (T : H →L[ℂ] H)
    (hT : ∀ M : Submodule ℂ H, IsClosed (M : Set H) → (∀ x ∈ M, T x ∈ M) → M = ⊥ ∨ M = ⊤) :
    ∀ M : Submodule ℂ Statement.L2, IsClosed (M : Set Statement.L2) →
      (∀ x ∈ M, conjOp e T x ∈ M) → M = ⊥ ∨ M = ⊤ := by
  intro M hM hInv
  by_cases hb : M = ⊥
  · exact Or.inl hb
  by_cases ht : M = ⊤
  · exact Or.inr ht
  -- the pullback of M to H
  set M' : Submodule ℂ H := M.comap e.toLinearMap with hM'
  have hmem : ∀ x : H, x ∈ M' ↔ e x ∈ (M : Submodule ℂ Statement.L2) := by
    intro x
    rw [hM']
    exact Submodule.mem_comap
  -- M' is closed: it is the preimage of M under the continuous map e
  have hM'closed : IsClosed (M' : Set H) := by
    exact IsClosed.preimage e.continuous hM
  -- M' is T-invariant
  have hT' : ∀ x ∈ M', T x ∈ M' := by
    intro x hx
    have hin : e x ∈ (M : Submodule ℂ Statement.L2) := (hmem x).mp hx
    have hinv : conjOp e T (e x) ∈ (M : Submodule ℂ Statement.L2) := hInv (e x) hin
    have hone : conjOp e T (e x) = e (T x) := by
      simp [conjOp]
    rw [hmem]
    exact hone ▸ hinv
  -- T has only trivial closed invariant subspaces on H, so M' is trivial
  have htriv := hT M' hM'closed hT'
  rcases htriv with hbot | htop
  · left
    -- M = ⊥: every y ∈ M pulls back to an element of M' = ⊥, hence y = 0
    refine Submodule.eq_bot_iff M |>.2 ?_
    intro y hy
    have hys : e.symm y ∈ M' := by
      refine (hmem _).mpr ?_
      rw [e.apply_symm_apply]
      exact hy
    have hy0 : y = 0 := by
      have hz : e.symm y = 0 := (Submodule.eq_bot_iff M').1 hbot (e.symm y) hys
      have hz2 : e (e.symm y) = e 0 := by rw [hz]
      rw [e.apply_symm_apply] at hz2
      simpa using hz2
    exact hy0
  · right
    -- M = ⊤: every y ∈ ℓ² is e (e.symm y), and e.symm y ∈ M' = ⊤ forces e (e.symm y) ∈ M
    refine Submodule.eq_top_iff' |>.2 ?_
    intro y
    have hxs : e.symm y ∈ M' := (Submodule.eq_top_iff' |>.1 htop) (e.symm y)
    have hym : e (e.symm y) ∈ (M : Submodule ℂ Statement.L2) := (hmem _).mpr hxs
    rw [e.apply_symm_apply] at hym
    exact hym

/-- **T2.1b (the conditional chain).**  If the Hilbert space carrying the operator is
linearly isomorphic to `ℓ²`, then the paper's Theorem 1.1 follows. -/
theorem chain_of_isometry (e : H ≃L[ℂ] Statement.L2) (T : H →L[ℂ] H)
    (hT : ∀ M : Submodule ℂ H, IsClosed (M : Set H) → (∀ x ∈ M, T x ∈ M) → M = ⊥ ∨ M = ⊤) :
    Statement.OnL2 := by
  refine ⟨conjOp e T, ?_⟩
  intro M hM hInv
  exact transport e T hT M hM hInv

/-- **T2.1c (the direction the artefact uses).**  The ℓ² theorem implies that the invariant
subspace problem has a negative answer, because ℓ² is one of the spaces the problem
quantifies over.  This transcribes the derivation of `Solution.not_ISP` (Solution.lean:22-31). -/
theorem not_ISP_of_ell2 (h : ∃ T : Statement.L2 →L[ℂ] Statement.L2,
    ∀ M : Submodule ℂ Statement.L2, IsClosed (M : Set Statement.L2) →
      (∀ x ∈ M, T x ∈ M) → M = ⊥ ∨ M = ⊤) : ¬ Statement.ISP := by
  intro hISP
  obtain ⟨T, hT⟩ := h
  -- ℓ² is separable: the artefact proves this (Minimal/Main.lean:45); Mathlib has no instance
  have hsep := IspMinimal.ℓ2_separable
  obtain ⟨M, h1, h2, h3, h4⟩ := hISP Statement.L2 IspMinimal.ℓ2_not_finiteDimensional T
  rcases hT M h1 h4 with h' | h'
  · exact h2 h'
  · exact h3 h'

end CardT21

-- The card's own axiom audit: the kernel prints the axioms of each theorem.
#print axioms CardT21.onL2_is_paper_thm11
#print axioms CardT21.transport
#print axioms CardT21.chain_of_isometry
#print axioms CardT21.not_ISP_of_ell2
