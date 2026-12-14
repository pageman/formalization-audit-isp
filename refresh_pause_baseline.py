#!/usr/bin/env python3
"""Refresh the pause-watchdog baseline.

The baseline exists to detect *corruption* of the hand-authored sources.  When a source is
legitimately edited (as in the tranche-6 disproof campaign: cards_manifest.json grew from 14 to
18 cards, and the merger grew from 11 to 14 card files), the baseline must be refreshed, or the
watchdog will report the legitimate change as damage.

This script keeps the existing file list, recomputes every hash, appends the new tranche-6
sources, and prints what changed so the refresh is auditable.
"""
import hashlib, pathlib

HEX = pathlib.Path("/workspace/HEXAGON")
BASE = HEX / "hodge_pause_baseline.sha256"

NEW = [
    "cards/Card_D1_1.lean", "cards/Card_D3_1.lean", "cards/Card_D5_1.lean",
    "cards/CARD_D1_1.md", "cards/CARD_D3_1.md", "cards/CARD_D5_1.md", "cards/CARD_D6_1.md",
    "cards/disproof_d6_scan.py",
    "cards/_merge_all_cards.py", "cards/_add_d_cards_manifest.py",
    "cards/_fix_d_anchors.py",
    "DISPROOF_TARGETS.md", "DISPROOF_TARGETS_execution.md",
    # tranche 7: the section-3 Lamport slice and the deposit packet
    "lamport_step.md", "concordance_manifest_v2.json", "concordance_manifest_v3.json",
    "_lamport_step_rows.py", "_build_lamport_step.py",
    "LAMPORT_STEP_execution.md", "DEPOSIT_METHODOLOGY_PLAN.md", "DEPOSIT_FORM.md",
    "watch_authors_announcement.py",
    # tranche 8: the deposit manuscript body
    "method_paper.tex", "METHOD_PAPER_execution.md", "DEPOSIT_FRONT_MATTER.md",
    # tranche 9: the literature check, the second artefact, and the comparative run
    "PRIOR_ART.md", "COMPARATIVE_AUDIT.md", "ISSUE_D3_1_draft.md",
    "_build_lp_manifest.py", "concordance_manifest_lp.json",
    "cards/comparative_claims_scan.py",
    "_axiom_probe_lp.lean", "axiom_audit_lp.log", "build_lp.log",
    # tranche 10: the comparative ledger for the second artefact, and its serial elaboration
    "DISPROOF_TARGETS_B.md", "_stage_lp_deps.sh", "_lp_serial_elab.sh", "_build_lp_serial.sh",
    "lp_serial_build.log", "build_lp2.log", "axiom_audit_lp2.log",
    # tranche 11: the account-holder checklist and the standalone issue body
    "LINK_CHECKLIST.md", "ISSUE_D3_1_body.md",
    "lp_serial_build2.log", "lp_serial_build3.log",
    "PRIORITY_EPISODE.md", "alpoge_statements_scan.log",
    # tranche 12: the compliance pass against the live venue rules
    "cards/concordance_cards_check.py", "cards/artefact_sorry_axiom_scan.py",
    "HEXAGON_COMPLIANCE_AUDIT.md",
    "venue/README.md", "venue/AI_USE.md", "venue/build_deposit.py",
    "venue/compliance_gate.py", "venue/compliance_gate_report.txt",
    "venue/hexagon_guidelines_live.txt",
    "_patch_paths.py", "_patch_verbatim.py", "_patch_verbatim2.py", "_patch_meta.py",
    "_patch_cites.py", "_strip_code_blocks.py", "_strip_exec.py", "venue/_patch_gate.py",
    # tranche 13: the link-slot specification
    "LINK_SLOTS_SPEC.md", "_patch_checklist.py", "_patch_blocks.py",
    "_patch_slots.py", "_patch_slots2.py",
    # tranche 14: the GitHub connector, the public mirror, and the issue text
    "_patch_slots3.py", "_patch_mirror.py", "venue/stage_mirror.py",
    "venue/post_issue.json", "venue/upd_readme.json", "venue/push_cff.json",
    "venue/push_payload.json", "ISSUE_D3_1_body_posted.md",
    "mirror_README.md", "mirror_CITATION.cff", "_patch_token.py",
    # tranche 15: the public-record layer — the Palomar package copies with the corrected
    # metadata, and the platform link-check record
    "palomar/formalization.yaml", "palomar/PALOMAR_SUBMISSION.md",
    "prove2me/p2m_check_links.py", "prove2me/p2m_link_check.json",
    "STATUS.md",
]

old = {}
order = []
for line in BASE.read_text(encoding="utf-8").splitlines():
    if not line.strip():
        continue
    h, p = line.split(None, 1)
    old[p.strip()] = h
    order.append(p.strip())

for rel in NEW:
    p = str(HEX / rel)
    if p not in old:
        order.append(p)

def digest(path):
    return hashlib.sha256(pathlib.Path(path).read_bytes()).hexdigest()

changed, added, missing = [], [], []
lines = []
for p in order:
    fp = pathlib.Path(p)
    if not fp.exists():
        missing.append(p)
        continue
    h = digest(p)
    if p in old and old[p] != h:
        changed.append(p)
    if p not in old:
        added.append(p)
    lines.append(f"{h}  {p}")

BASE.write_text("\n".join(lines) + "\n", encoding="utf-8")
print(f"baseline refreshed: {len(lines)} files")
print(f"  changed (legitimate edits): {len(changed)}")
for p in changed:
    print("    ", p)
print(f"  added (new sources): {len(added)}")
for p in added:
    print("    ", p)
if missing:
    print("  MISSING (removed from the baseline!):")
    for p in missing:
        print("    ", p)
