/- Card C4.2 — paper §4: the estimate (3) and the embeddings, lifted from the Tower.

Paper, §4, eq. (3): "With V_m^± : K_m → K_{m−1} the maps V^± of the step to level m,
V_m^± b = b (b ∈ K_{m−1}), ½ Σ_± ‖V_m^± v‖² = ‖v_0‖² + ‖v_{D−1}‖² ≤ ‖v‖² (v ∈ K_m)."
(paper.tex:95)

Artefact: the Tower record (Minimal/Tower.lean:60) carries the fields Vm_V (Tower.lean:92),
Vp_V (Tower.lean:94) and pyth (Tower.lean:97), each with the paper's (3) in its docstring.

What this card does: it lifts the paper's (3) out of the artefact's record.  The paper's
*equality* ½ Σ_± ‖V_m^± v‖² = ‖v_0‖² + ‖v_{D−1}‖² has **no** Lean counterpart: the artefact
formalises only the inequality.  That is a *partial* row of the concordance table, and it is
recorded as such rather than smoothed over.

Evidence label: KERNEL_CHECKED (this file); the missing equality is SOURCE_LOCATED (read of
Minimal/Tower.lean:97). -/
import Minimal.Tower

namespace CardC42

open Polynomial Module
open scoped InnerProductSpace

variable {𝔗 : IspMinimal.Tower}

/-- **C4.2a.**  Paper (3): ½ Σ_± ‖V_m^± v‖² ≤ ‖v‖². -/
theorem card_pyth (n : ℕ) (v : 𝔗.K (n + 1)) :
    (‖𝔗.Vm n v‖ ^ 2 + ‖𝔗.Vp n v‖ ^ 2) / 2 ≤ ‖v‖ ^ 2 :=
  𝔗.pyth n v

/-- **C4.2b.**  Paper (3): V⁻_m b = b for b ∈ K_{m−1}. -/
theorem card_Vm_V (n : ℕ) (b : 𝔗.K n) : 𝔗.Vm n (𝔗.V n b) = b :=
  𝔗.Vm_V n b

/-- **C4.2c.**  Paper (3): V⁺_m b = b for b ∈ K_{m−1}. -/
theorem card_Vp_V (n : ℕ) (b : 𝔗.K n) : 𝔗.Vp n (𝔗.V n b) = b :=
  𝔗.Vp_V n b

end CardC42
