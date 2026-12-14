import Theorems.Thm_IspAudit_Section2_ell_nonneg
import Solutions.Sol_ell_nonneg

open IspAudit.Section2 (ell)

-- The solution's type is the card's type, binder for binder: the
-- equality below can only be closed by rfl if the two statements
-- elaborate to the same proposition.
theorem type_identity : @IspAudit.Section2.ell_nonneg = @solution := rfl

#print axioms solution
