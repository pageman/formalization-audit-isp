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
import Minimal.Main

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
