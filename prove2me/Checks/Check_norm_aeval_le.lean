import Theorems.Thm_IspAudit_Section2_norm_aeval_le
import Solutions.Sol_norm_aeval_le

open IspAudit.Section2 (l1)

-- The solution's type is the card's type, binder for binder: the
-- equality below can only be closed by rfl if the two statements
-- elaborate to the same proposition.
theorem type_identity : @IspAudit.Section2.norm_aeval_le = @solution := rfl

#print axioms solution
