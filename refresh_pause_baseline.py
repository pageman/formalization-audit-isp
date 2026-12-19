#!/usr/bin/env python3
"""Refresh the integrity baseline over the PUBLISHED bundle.

The baseline is the checksum of what we publish, not of the working directory. Its scope is
the file list embedded below: every file of the public bundle except the baseline itself
(the two Hexagon upload archives travel in the Zenodo record rather than inside the bundle
archive). Paths are relative to the bundle root, so a reader who extracts the archive can run
`sha256sum -c hodge_pause_baseline.sha256` from the extracted root and see the same answer.

When a source is legitimately edited the baseline must be refreshed, or the check reports the
legitimate change as damage. This script refreshes it and prints what changed, so that the
refresh is auditable.
"""
import hashlib
import pathlib
import sys

HEX = pathlib.Path("/workspace/HEXAGON")
BASE = HEX / "hodge_pause_baseline.sha256"
SELF = "hodge_pause_baseline.sha256"

PUBLISHED = [
    "Blocks_lamport.lean",
    "Blocks_lamport_slim.lean",
    "CITATION.cff",
    "COMPARATIVE_AUDIT.md",
    "DEPOSIT_FORM.md",
    "DEPOSIT_FRONT_MATTER.md",
    "DISPROOF_TARGETS.md",
    "DISPROOF_TARGETS_B.md",
    "DISPROOF_TARGETS_execution.md",
    "HEXAGON_COMPLIANCE_AUDIT.md",
    "ISSUE_D3_1_draft.md",
    "LINK_CHECKLIST.md",
    "LINK_SLOTS_SPEC.md",
    "METHOD_PAPER_execution.md",
    "PRIORITY_EPISODE.md",
    "PRIOR_ART.md",
    "PROVE2ME_ENV.md",
    "README.md",
    "STATUS.md",
    "_axiom_probe.lean",
    "_axiom_probe_lp.lean",
    "_axiom_probe_s3.lean",
    "alpoge_statements_scan.log",
    "axiom_audit_lp2.log",
    "cards/CardArtefactAxioms.lean",
    "cards/CardAxiomAudit.lean",
    "cards/CardAxiomAuditAll.lean",
    "cards/CardTranche3.lean",
    "cards/Card_C1_2.lean",
    "cards/Card_C1_3.lean",
    "cards/Card_C3_1.lean",
    "cards/Card_C3_2.lean",
    "cards/Card_C3_3.lean",
    "cards/Card_C4_1.lean",
    "cards/Card_C4_2.lean",
    "cards/Card_C4_3.lean",
    "cards/Card_C5_1.lean",
    "cards/Card_C5_2.lean",
    "cards/Card_C5_3.lean",
    "cards/Card_D1_1.lean",
    "cards/Card_D3_1.lean",
    "cards/Card_D5_1.lean",
    "cards/Card_T2_1.lean",
    "cards/PrintCardAxioms.lean",
    "cards/_c32_api_probe.lean",
    "cards/_diffo_dump.lean",
    "cards/artefact_sorry_axiom_scan.py",
    "cards/cards_anchor_check.py",
    "cards/cards_manifest.json",
    "cards/comparative_claims_scan.py",
    "cards/concordance_cards_check.py",
    "cards/disproof_d6_scan.py",
    "cards/section6_manifest.json",
    "concordance_manifest_lp.json",
    "concordance_manifest_v3.json",
    "concordance_report.txt",
    "construction/README.md",
    "construction/comparator.json",
    "construction/formalization.yaml",
    "issue/ISSUE_D3_1_body_posted.md",
    "method_paper.tex",
    "palomar/PALOMAR_SUBMISSION.md",
    "palomar/README.md",
    "palomar/formalization.yaml",
    "prove2me/Checks/Check_ell_X2_mul_le.lean",
    "prove2me/Checks/Check_ell_nonneg.lean",
    "prove2me/Checks/Check_l1_nonneg.lean",
    "prove2me/Checks/Check_norm_aeval_X2_sub_le_of_coeff.lean",
    "prove2me/Checks/Check_norm_aeval_intertwine.lean",
    "prove2me/Checks/Check_norm_aeval_le.lean",
    "prove2me/Checks/Check_norm_aeval_le_of_coeff.lean",
    "prove2me/Checks/Check_norm_aeval_sub_le.lean",
    "prove2me/Checks/Check_norm_aeval_sub_le_of_coeff.lean",
    "prove2me/Checks/Check_norm_pow_intertwine.lean",
    "prove2me/Checks/Check_norm_pow_le_one.lean",
    "prove2me/Definitions/Def_IspAudit_Section2_ell.lean",
    "prove2me/Definitions/Def_IspAudit_Section2_l1.lean",
    "prove2me/README.md",
    "prove2me/Solutions/Sol_blocks_lamport.lean",
    "prove2me/Solutions/Sol_blocks_lamport_slim.lean",
    "prove2me/Solutions/Sol_ell_X2_mul_le.lean",
    "prove2me/Solutions/Sol_ell_nonneg.lean",
    "prove2me/Solutions/Sol_l1_nonneg.lean",
    "prove2me/Solutions/Sol_norm_aeval_X2_sub_le_of_coeff.lean",
    "prove2me/Solutions/Sol_norm_aeval_intertwine.lean",
    "prove2me/Solutions/Sol_norm_aeval_le.lean",
    "prove2me/Solutions/Sol_norm_aeval_le_of_coeff.lean",
    "prove2me/Solutions/Sol_norm_aeval_sub_le.lean",
    "prove2me/Solutions/Sol_norm_aeval_sub_le_of_coeff.lean",
    "prove2me/Solutions/Sol_norm_pow_intertwine.lean",
    "prove2me/Solutions/Sol_norm_pow_le_one.lean",
    "prove2me/Theorems/Thm_IspAudit_Section2_ell_X2_mul_le.lean",
    "prove2me/Theorems/Thm_IspAudit_Section2_ell_nonneg.lean",
    "prove2me/Theorems/Thm_IspAudit_Section2_l1_nonneg.lean",
    "prove2me/Theorems/Thm_IspAudit_Section2_norm_aeval_X2_sub_le_of_coeff.lean",
    "prove2me/Theorems/Thm_IspAudit_Section2_norm_aeval_intertwine.lean",
    "prove2me/Theorems/Thm_IspAudit_Section2_norm_aeval_le.lean",
    "prove2me/Theorems/Thm_IspAudit_Section2_norm_aeval_le_of_coeff.lean",
    "prove2me/Theorems/Thm_IspAudit_Section2_norm_aeval_sub_le.lean",
    "prove2me/Theorems/Thm_IspAudit_Section2_norm_aeval_sub_le_of_coeff.lean",
    "prove2me/Theorems/Thm_IspAudit_Section2_norm_pow_intertwine.lean",
    "prove2me/Theorems/Thm_IspAudit_Section2_norm_pow_le_one.lean",
    "prove2me/check_payload.py",
    "prove2me/make_prove2me_payload.py",
    "prove2me/p2m_check_links.py",
    "prove2me/p2m_link_check.json",
    "prove2me/p2m_platform_record.json",
    "prove2me/payload_manifest.json",
    "refresh_pause_baseline.py",
    "venue/AI_USE.md",
    "venue/NOTICE.md",
    "venue/README.md",
    "venue/build_deposit.py",
    "venue/bundle_state.json",
    "venue/citable_blocks.py",
    "venue/compliance_gate.py",
    "venue/compliance_gate_report.txt",
    "venue/hexagon_guidelines_live.txt",
]

old = {}
if BASE.exists():
    for line in BASE.read_text(encoding="utf-8").splitlines():
        if not line.strip():
            continue
        h, p = line.split(None, 1)
        old[p.strip()] = h


def digest(path):
    return hashlib.sha256(pathlib.Path(path).read_bytes()).hexdigest()


changed, added, missing, dropped = [], [], [], []
lines = []
for rel in PUBLISHED:
    fp = HEX / rel
    if not fp.exists():
        missing.append(rel)
        continue
    h = digest(fp)
    if rel in old and old[rel] != h:
        changed.append(rel)
    if rel not in old:
        added.append(rel)
    lines.append("%s  %s" % (h, rel))
for rel in old:
    if rel not in PUBLISHED:
        dropped.append(rel)

BASE.write_text("\n".join(lines) + "\n", encoding="utf-8")
print("baseline refreshed: %d files" % len(lines))
print("  changed (legitimate edits): %d" % len(changed))
for p in changed:
    print("    ", p)
print("  added (new sources): %d" % len(added))
for p in added:
    print("    ", p)
if dropped:
    print("  dropped (no longer published): %d" % len(dropped))
    for p in dropped:
        print("    ", p)
if missing:
    print("  MISSING (listed but absent):")
    for p in missing:
        print("    ", p)
    sys.exit(1)
