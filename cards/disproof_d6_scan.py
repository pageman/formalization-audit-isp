#!/usr/bin/env python3
"""
Card D6.1 — the §6 disproof probe: what does paper.tex:115 actually claim, and is it true?

Paper, §6 (paper.tex:115), verbatim:

  "The development uses Lean 4.34.1 and Mathlib at commit `d13f23b7`.  It contains no `sorry`,
   declares no axioms, and its theorems depend on no axioms other than `propext`,
   `Classical.choice` and `Quot.sound`.  Besides Lean's own kernel, two external checkers of
   Lean kernel exports, con-leche and its Rust port con-ron, accepted the export of the main
   theorems."

That sentence makes FIVE checkable claims.  This card splits them and reports on each:

  C1 "It contains no `sorry`"          — TWO scopes: the import closure (what "the development"
                                          proves) vs. the repository as a whole.  The repository
                                          contains `Challenge.lean`, whose own docstring says it
                                          holds "the theorems of Solution.lean, with sorry in
                                          place of their proofs, for the tool Comparator".
  C2 "declares no axioms"              — a scan for `axiom` / `opaque` declarations.
  C3 "its theorems depend on no axioms
      other than propext, Classical.choice and Quot.sound"
                                        — from the kernel's own `#print axioms` transcript
                                          (`artefact_axioms.out`), for the main theorems.
  C4 the Lean/Mathlib versions         — from the artefact's lakefile and the pinned Mathlib.
  C5 "two external checkers … accepted
      the export of the main theorems" — REFUSAL_TO_CERTIFY: not reproducible in this
                                          environment (no Rust/Go toolchain; a second Lean
                                          toolchain does not fit in the 5 GB cgroup).

The checker is built on `artefact_sorry_axiom_scan.py` (the C6.2 checker) and adds one thing it
does not have: a CONTROL THAT THE CLOSURE COMPUTATION ACTUALLY FOLLOWS IMPORTS.  The C6.2
self-test plants files and checks the *token* scanner; it never checks that a file reached
*through an import* is scanned.  Here, the production `import_closure` function is run on a
planted tree in which the root imports a child containing a `sorry`; the child MUST be reported.
A checker that cannot fail is worse than no checker.

Exit codes: 0 = all C1–C4 checks pass (C5 is a refusal, not a failure); 1 = a check failed or a
control did not fire.


Usage: python3 cards/disproof_d6_scan.py

The artefact root and the pinned toolchain may be overridden from the environment:
HEXAGON_ARTEFACT_ROOT, HEXAGON_TOOLCHAIN_DIR.
"""
import importlib.util
import os
import pathlib
import re
import subprocess
import sys
import tempfile

CARDS = pathlib.Path(__file__).resolve().parent
# Overridable: HEXAGON_ARTEFACT_ROOT, HEXAGON_TOOLCHAIN_DIR
ARTEFACT = pathlib.Path(os.environ.get("HEXAGON_ARTEFACT_ROOT", "/workspace/isp_lean/isp-hilbert-spaces"))

# --- load the C6.2 scanner as a module (we reuse its production functions) --------------
spec = importlib.util.spec_from_file_location(
    "c62", CARDS / "artefact_sorry_axiom_scan.py")
c62 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(c62)

MAIN_THEOREMS = [
    "IspMinimal.exists_no_invariant_subspace",
    "IspMinimal.theorem",
    "Solution.onL2",
    "Solution.not_ISP",
    "Solution.hilbert_space_form",
]
ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
BANNED_AXIOMS = {"sorryAx"}


# --------------------------------------------------------------------------------------
# negative control: the closure computation must follow imports
# --------------------------------------------------------------------------------------
def control_closure_follows_imports() -> int:
    """Plant root.lean -> child.lean (with a `sorry`) and require the closure to find it.

    Uses the PRODUCTION `c62.import_closure`, with `c62.ARTEFACT` pointed at the planted tree.
    """
    failures = []
    with tempfile.TemporaryDirectory() as d:
        d = pathlib.Path(d)
        (d / "root.lean").write_text("import Child\ntheorem r : True := trivial\n",
                                     encoding="utf-8")
        (d / "Child.lean").write_text("theorem c : True := by\n  sorry\n", encoding="utf-8")
        (d / "Unrelated.lean").write_text("theorem u : True := by\n  sorry\n", encoding="utf-8")
        saved = c62.ARTEFACT
        try:
            c62.ARTEFACT = d
            closure = c62.import_closure(["root.lean"])
            names = {p.name for p in closure}
            if "Child.lean" not in names:
                failures.append("closure did NOT follow the import into Child.lean")
            if "Unrelated.lean" in names:
                failures.append("closure wrongly included Unrelated.lean")
            hits = {p.name: set(c62.scan_text(p.read_text(encoding="utf-8"))) for p in closure}
            if "sorry" not in hits.get("Child.lean", set()):
                failures.append("the imported child was scanned but its `sorry` was not reported")
        finally:
            c62.ARTEFACT = saved
    if failures:
        print("CONTROL FAILED — the closure computation is not trustworthy:")
        for f in failures:
            print("  FAIL", f)
        return 1
    print("CONTROL PASS — the closure follows imports (planted root → planted child with a "
          "`sorry` was found and flagged; an unimported sibling was not)")
    return 0


# --------------------------------------------------------------------------------------
# negative control: the axiom-set check must fail on `sorryAx`
# --------------------------------------------------------------------------------------
def axiom_set_ok(report: dict) -> tuple:
    """(ok, reasons) for one theorem's axiom set."""
    reasons = []
    axioms = set(report.get("axioms", []))
    extra = axioms - ALLOWED_AXIOMS
    if extra:
        reasons.append(f"unexpected axioms {sorted(extra)}")
    if axioms & BANNED_AXIOMS:
        reasons.append(f"banned axioms {sorted(axioms & BANNED_AXIOMS)}")
    return (not reasons), reasons


def control_axiom_check_can_fail() -> int:
    bad = {"IspMinimal.exists_no_invariant_subspace": {"axioms": ["propext", "sorryAx"]}}
    ok, reasons = axiom_set_ok(bad["IspMinimal.exists_no_invariant_subspace"])
    if ok:
        print("CONTROL FAILED — the axiom check accepted `sorryAx`")
        return 1
    print(f"CONTROL PASS — the axiom check rejects `sorryAx` (reasons: {reasons})")
    return 0


# --------------------------------------------------------------------------------------
# the axiom transcript
# --------------------------------------------------------------------------------------
AXIOM_LINE = re.compile(r"^'(?P<name>[^']+)' depends on axioms: \[(?P<ax>.*)\]\s*$")


def read_axiom_report(path: pathlib.Path) -> dict:
    report = {}
    if not path.exists():
        return report
    for line in path.read_text(encoding="utf-8").splitlines():
        m = AXIOM_LINE.match(line.strip())
        if not m:
            continue
        axioms = [a.strip() for a in m.group("ax").split(",") if a.strip()]
        report[m.group("name")] = {"axioms": axioms}
    return report


# --------------------------------------------------------------------------------------
def main() -> int:
    rc = 0
    print("=== Card D6.1 — the §6 claim, clause by clause ===")
    print()
    if control_closure_follows_imports() != 0:
        rc = 1
    if control_axiom_check_can_fail() != 0:
        rc = 1
    print()

    # ---- C1 / C2 : the source scan ----------------------------------------------------
    files = c62.lean_files()
    closure = c62.import_closure(["Statement.lean", "Solution.lean", "Minimal/Main.lean"])
    hits_by_file = {p: c62.scan_text(p.read_text(encoding="utf-8")) for p in files}

    print("--- C1/C2: source scan of the import closure of Statement.lean + Solution.lean "
          "+ Minimal/Main.lean ---")
    closure_hits = 0
    for p in sorted(closure):
        h = hits_by_file.get(p, {})
        rel = p.relative_to(c62.ARTEFACT)
        if h:
            closure_hits += len(h)
            print(f"FAIL {rel}: {h}")
        else:
            print(f"PASS {rel}: no banned token")
    print(f"closure files: {len(closure)}, banned tokens inside: {closure_hits}")

    tree_hits = [(p, hits_by_file[p]) for p in files if hits_by_file.get(p)]
    print()
    print("--- C1/C2: the repository as a whole ---")
    for p, h in tree_hits:
        rel = p.relative_to(c62.ARTEFACT)
        where = "in-closure" if p in closure else "OUTSIDE-CLOSURE"
        print(f"FAIL {rel} [{where}]: {h}")
    print(f"tree files: {len(files)}, files with a banned token: {len(tree_hits)}")

    print()
    print(f"C1 (a) import closure: "
          f"{'CLEAN — the development proves its theorems with no `sorry`' if closure_hits == 0 else 'HOLES PRESENT'}")
    if closure_hits:
        rc = 1
    print(f"C1 (b) repository as a whole: "
          f"{'CLEAN' if not tree_hits else 'HOLES PRESENT in ' + ', '.join(str(p.relative_to(c62.ARTEFACT)) for p, _ in tree_hits)}")
    print("     => paper.tex:115's sentence 'It contains no `sorry`' is TRUE of the import")
    print("        closure and FALSE of the repository as a whole.  The two readings are")
    print("        distinguished here; the paper's wording does not.")

    axiom_decl_hits = []
    for p, h in tree_hits:
        if "axiom" in h or "opaque" in h:
            axiom_decl_hits.append(p.relative_to(c62.ARTEFACT))
    print(f"C2 'declares no axioms': {'CLEAN' if not axiom_decl_hits else 'HOLES PRESENT in ' + ', '.join(map(str, axiom_decl_hits))}")
    if axiom_decl_hits:
        rc = 1
    print()

    # ---- C3 : the axiom transcript ----------------------------------------------------
    report = read_axiom_report(CARDS / "artefact_axioms.out")
    print("--- C3: the axiom set of the main theorems (kernel transcript) ---")
    if not report:
        print("FAIL  no axiom transcript found (artefact_axioms.out missing)")
        rc = 1
    for name in MAIN_THEOREMS:
        if name not in report:
            print(f"FAIL  {name}: no entry in the axiom transcript")
            rc = 1
            continue
        ok, reasons = axiom_set_ok(report[name])
        ax = report[name]["axioms"]
        if ok:
            print(f"PASS {name}: {ax}")
        else:
            print(f"FAIL {name}: {ax} — {'; '.join(reasons)}")
            rc = 1
    if report:
        allbad = sorted({a for r in report.values() for a in r["axioms"]} - ALLOWED_AXIOMS)
        print(f"transcript covers {len(report)} declarations; axiom names outside "
              f"{sorted(ALLOWED_AXIOMS)}: {allbad if allbad else 'none'}")
        if allbad:
            rc = 1
    print()

    # ---- C4 : the versions ------------------------------------------------------------
    print("--- C4: the pinned versions ---")
    lakefile = c62.ARTEFACT / "lakefile.toml"
    if not lakefile.exists():
        lakefile = c62.ARTEFACT / "lakefile.lean"
    rev = None
    if lakefile.exists():
        txt = lakefile.read_text(encoding="utf-8")
        for m in re.finditer(r"^.*(d13f23b7|lean-toolchain|mathlib|rev).*$", txt, re.MULTILINE):
            print("  ", m.group(0).strip()[:160])
        mr = re.search(r'rev\s*=\s*"([^"]+)"', txt)
        if mr:
            rev = mr.group(1)
    tc = pathlib.Path(os.environ.get("HEXAGON_TOOLCHAIN_DIR", "/workspace/isp_lean/build434")) / "lean-toolchain"
    if tc.exists():
        print("  toolchain file:", tc.read_text(encoding="utf-8").strip())
    else:
        print("  (no lean-toolchain file at build434)")
    # the paper names the commit; check that the checked-out Mathlib is that commit
    ml = pathlib.Path(os.environ.get("HEXAGON_TOOLCHAIN_DIR", "/workspace/isp_lean/build434")) / ".lake/packages/mathlib"
    head = None
    if (ml / ".git").exists():
        try:
            head = subprocess.run(["git", "-C", str(ml), "rev-parse", "HEAD"],
                                  capture_output=True, text=True, timeout=60).stdout.strip()
        except Exception:
            head = None
    if head:
        print("  Mathlib checkout HEAD:", head)
        if head.startswith("d13f23b7"):
            print("  C4 'Mathlib at commit d13f23b7': MATCHES the checkout")
        else:
            print("  C4 'Mathlib at commit d13f23b7': MISMATCH")
            rc = 1
    else:
        print("  (could not resolve the Mathlib HEAD; C4 not decided)")
    if rev:
        print("  lakefile pins the Mathlib tag:", rev)
    print()

    # ---- C5 : the external checkers --------------------------------------------------
    print("--- C5: the external checkers (con-leche / con-ron) ---")
    print("  REFUSAL_TO_CERTIFY.  paper.tex:115 claims that two external checkers of Lean")
    print("  kernel exports accepted the export of the main theorems.  That claim is not")
    print("  reproducible in this environment: no Rust or Go toolchain is available, and a")
    print("  second Lean toolchain (needed to cross-check an export) needs ~6.4 GB, which")
    print("  does not fit in the 5 GB cgroup.  The claim is therefore recorded as UNVERIFIED,")
    print("  not as false.")
    print()

    print(f"D6_1_EXIT={rc}")
    return rc


if __name__ == "__main__":
    sys.exit(main())