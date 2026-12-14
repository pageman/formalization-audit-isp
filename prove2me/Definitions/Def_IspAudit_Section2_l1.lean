import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Normed.Operator.ContinuousLinearMap
import Mathlib.Algebra.Group.Embedding
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open Polynomial Module
open scoped InnerProductSpace

namespace IspAudit.Section2

noncomputable def l1 (p : ℂ[X]) : ℝ := ∑ j ∈ p.support, ‖p.coeff j‖

end IspAudit.Section2
