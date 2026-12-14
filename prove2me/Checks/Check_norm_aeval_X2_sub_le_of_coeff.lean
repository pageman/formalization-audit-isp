import Theorems.Thm_IspAudit_Section2_norm_aeval_X2_sub_le_of_coeff
import Solutions.Sol_norm_aeval_X2_sub_le_of_coeff

open IspAudit.Section2 (l1 ell)

-- The solution's type is the card's type, binder for binder: the
-- equality below can only be closed by rfl if the two statements
-- elaborate to the same proposition.
theorem type_identity : @IspAudit.Section2.norm_aeval_X2_sub_le_of_coeff = @solution := rfl

#print axioms solution
