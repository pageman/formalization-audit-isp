import Theorems.Thm_IspAudit_Section2_norm_pow_intertwine
import Solutions.Sol_norm_pow_intertwine


-- The solution's type is the card's type, binder for binder: the
-- equality below can only be closed by rfl if the two statements
-- elaborate to the same proposition.
theorem type_identity : @IspAudit.Section2.norm_pow_intertwine = @solution := rfl

#print axioms solution
