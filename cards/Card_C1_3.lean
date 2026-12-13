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
import Statement
import Minimal.Main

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
