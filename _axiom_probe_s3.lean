import Minimal.Lemma2

-- axiom audit for the section-3 Lamport slice: every declaration cited as a
-- witness by lamport_step.md / concordance_manifest_v3.json
#print axioms IspMinimal.exists_multipliers
#print axioms IspMinimal.lemma2
#print axioms IspMinimal.qual_reach
#print axioms IspMinimal.reach_of_qual
#print axioms IspMinimal.split
#print axioms IspMinimal.homogenise
#print axioms IspMinimal.yOp_pow_eq_zero
#print axioms IspMinimal.span_lift_yOp
#print axioms IspMinimal.exists_chain
#print axioms IspMinimal.exists_S
#print axioms IspMinimal.norm_y_sub_Z_le
#print axioms IspMinimal.norm_W_sub_le
#print axioms IspMinimal.split_one_sign
#print axioms IspMinimal.Wop_mem
#print axioms IspMinimal.Z_sq_add_smul_xZ
#print axioms IspMinimal.sigma_rel_plus
#print axioms IspMinimal.sigma_rel_minus
#print axioms IspMinimal.norm_yOp_le_two
#print axioms IspMinimal.yOp_commute
#print axioms IspMinimal.yOp_apply
#print axioms IspMinimal.yOp_pow_apply_zero
#print axioms IspMinimal.yOp_pow_sing_last
-- rescale_phase is PRIVATE in Minimal/Lemma2Reach.lean:65 and has no exported name;
-- its axiom dependencies are inherited by reach_of_qual, which is audited below.
#print axioms IspMinimal.sigma
#print axioms IspMinimal.Zop
#print axioms IspMinimal.Wop
#print axioms IspMinimal.flagProd
#print axioms IspMinimal.yOp_pow_eq_zero
