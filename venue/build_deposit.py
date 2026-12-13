#!/usr/bin/env python3
"""Build the two Hexagon uploads from the working bundle, and check the venue's limits.

ZIP 1 -- submission source: the paper's pdfLaTeX source plus the ancillary verification material.
ZIP 2 -- AI-use supplementary material: the record of the work's production.

Rules enforced here (the live guidelines are in venue/hexagon_guidelines_live.txt):
  * no Lean source in either upload, in any form;
  * no code listing inside any shipped document;
  * a ZIP may be at most 100 MiB, and the ZIP plus its extracted files at most 250 MiB;
  * no credential-shaped string in any shipped file.
"""
import hashlib, os, re, sys, zipfile

H = "/workspace/HEXAGON"
V = os.path.join(H, "venue")
W = "/workspace"
OUT1 = os.path.join(V, "hexagon_upload_1_source.zip")
OUT2 = os.path.join(V, "hexagon_upload_2_ai_use.zip")
MIB = 1024 * 1024

LEAN_PROSE = (
    "[The Lean listing of the two statements of the V1 objection is omitted from this copy: the "
    "repository does not accept code such as Lean formalizations as part of a submission. The two "
    "statements are (i) an operator-norm bound for the Lean operator with the zero-extensions in "
    "place of the tensor ones, the bound being the paper's (4), and (ii) the quasinilpotence "
    "statement that (4) would buy. The harness appends them to Minimal/Main.lean; the surrounding "
    "text of the report is unchanged.]"
)

ZIP1 = [
    ("venue/README.md", "README.md"),
    ("method_paper.tex", "method_paper.tex"),
    ("mathlib_decl_index.txt", "mathlib_decl_index.txt"),
    ("concordance_manifest_v3.json", "concordance_manifest_v3.json"),
    ("concordance_manifest_lp.json", "concordance_manifest_lp.json"),
    ("cards/concordance_cards_check.py", "cards/concordance_cards_check.py"),
    ("cards/comparative_claims_scan.py", "cards/comparative_claims_scan.py"),
    ("cards/disproof_d6_scan.py", "cards/disproof_d6_scan.py"),
    ("cards/cards_anchor_check.py", "cards/cards_anchor_check.py"),
    ("cards/artefact_sorry_axiom_scan.py", "cards/artefact_sorry_axiom_scan.py"),
    ("cards/cards_manifest.json", "cards/cards_manifest.json"),
    ("cards/section6_manifest.json", "cards/section6_manifest.json"),
    ("DISPROOF_TARGETS.md", "DISPROOF_TARGETS.md"),
    ("DISPROOF_TARGETS_B.md", "DISPROOF_TARGETS_B.md"),
    ("COMPARATIVE_AUDIT.md", "COMPARATIVE_AUDIT.md"),
    ("PRIORITY_EPISODE.md", "PRIORITY_EPISODE.md"),
    ("PRIOR_ART.md", "PRIOR_ART.md"),
    ("_build_lamport_step.py", "_build_lamport_step.py"),
    ("_build_lp_manifest.py", "_build_lp_manifest.py"),
    ("_lp_serial_elab.sh", "_lp_serial_elab.sh"),
    ("_stage_lp_deps.sh", "_stage_lp_deps.sh"),
]

ZIP2 = [
    ("venue/AI_USE.md", "AI_USE.md"),
    ("METHOD_PAPER_execution.md", "execution/METHOD_PAPER_execution.md"),
    ("DISPROOF_TARGETS_execution.md", "execution/DISPROOF_TARGETS_execution.md"),
    ("axiom_audit_lp2.log", "logs/axiom_audit_lp2.log"),
    ("alpoge_statements_scan.log", "logs/alpoge_statements_scan.log"),
    ("concordance_report.txt", "logs/concordance_report.txt"),
    ("cards/concordance_cards_report.txt", "logs/concordance_cards_report.txt"),
]

SANITISED = [
    ("/workspace/ISP_REFEREE_REPORT_2026-12-05.md", "referee/ISP_REFEREE_REPORT_2026-12-05.md"),
    ("/workspace/ISP_REFERREE_REPORT_2026.md", "referee/ISP_REFERREE_REPORT_2026.md"),
    ("/workspace/ISP_SESSION_REVIEW.md", "referee/ISP_SESSION_REVIEW.md"),
]

SECRET_RE = re.compile(r"(HEXAGON_TOKEN|HEXAGON_BEARER|api_key|Bearer\s+[A-Za-z0-9._-]{12,}|sk-[A-Za-z0-9]{16,})")


def sanitize_lean(text):
    n = len(re.findall(r"```lean.*?```", text, re.S))
    text = re.sub(r"```lean.*?```", LEAN_PROSE, text, flags=re.S)
    return text, n


def add(zf, arcname, data):
    if isinstance(data, str):
        data = data.encode("utf-8")
    zf.writestr(arcname, data)


def check_shipped(arcname, data):
    if arcname.endswith(".lean"):
        raise SystemExit("FAIL: Lean source in the upload: %s" % arcname)
    if arcname.endswith((".md", ".tex")):
        if re.search(r"```lean", data.decode("utf-8", "replace")):
            raise SystemExit("FAIL: code listing in a shipped document: %s" % arcname)
    if SECRET_RE.search(data.decode("utf-8", "replace")):
        raise SystemExit("FAIL: credential-shaped string in %s" % arcname)


def build(path, entries, extra=None):
    with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED) as zf:
        for src, arc in entries:
            p = os.path.join(H, src)
            if not os.path.exists(p):
                raise SystemExit("FAIL: missing %s" % p)
            data = open(p, "rb").read()
            check_shipped(arc, data)
            add(zf, arc, data)
        for src, arc in (extra or []):
            text = open(src, encoding="utf-8", errors="replace").read()
            text, n = sanitize_lean(text)
            data = text.encode("utf-8")
            check_shipped(arc, data)
            add(zf, arc, data)
            if n:
                print("   sanitised %d Lean listing(s) out of %s" % (n, os.path.basename(src)))


def report(path):
    z = zipfile.ZipFile(path)
    infos = z.infolist()
    zipped = os.path.getsize(path)
    expanded = sum(i.file_size for i in infos)
    print("  %s" % os.path.basename(path))
    print("    entries            : %d" % len(infos))
    print("    zipped             : %.2f MiB (limit 100 MiB)" % (zipped / MIB))
    print("    expanded           : %.2f MiB (limit 250 MiB with the ZIP)" % (expanded / MIB))
    print("    largest entry      : %.2f MiB" % (max(i.file_size for i in infos) / MIB))
    lean = [i.filename for i in infos if i.filename.endswith(".lean")]
    print("    Lean files         : %d" % len(lean))
    if zipped + expanded > 250 * MIB:
        raise SystemExit("FAIL: upload exceeds the 250 MiB total limit")
    if zipped > 100 * MIB:
        raise SystemExit("FAIL: upload exceeds the 100 MiB ZIP limit")
    if lean:
        raise SystemExit("FAIL: Lean files in the upload")
    return zipped, expanded


import glob
CARDS = sorted(glob.glob(os.path.join(H, "cards", "CARD_*.md")))
ZIP1 = ZIP1 + [(os.path.relpath(c, H), "cards/" + os.path.basename(c)) for c in CARDS]

print("building the two uploads (%d card statements)" % len(CARDS))
build(OUT1, ZIP1)
build(OUT2, ZIP2, SANITISED)
print()
print("limits:")
t1 = report(OUT1)
t2 = report(OUT2)
print()
print("total zipped: %.2f MiB   total expanded: %.2f MiB" % ((t1[0] + t2[0]) / MIB, (t1[1] + t2[1]) / MIB))
print()
for p in (OUT1, OUT2):
    h = hashlib.sha256(open(p, "rb").read()).hexdigest()
    print("sha256 %s  %s" % (h, os.path.basename(p)))
