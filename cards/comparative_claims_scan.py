#!/usr/bin/env python3
"""The same claim scanner, run on TWO artefacts by ONE code path.

Artefact A: anthropics/formal-math, isp-hilbert-spaces, commit 6bb031d7 (the l^2 claim).
Artefact B: DaidipyaMathur/ISP-LP, arXiv:2612.12033 (the L^p generalisation).

The production scanning functions are reused from artefact_sorry_axiom_scan.py by repointing
its ARTEFACT global -- the same technique the D6.1 card's control uses -- so that the two
artefacts are scanned by identical code.  A planted-file control must fire: a checker that
cannot fail is worse than no checker.

Usage: python3 cards/comparative_claims_scan.py

The two artefact roots may be overridden from the environment, so that the scanner runs against
a reader's own checkouts: HEXAGON_ARTEFACT_ROOT, HEXAGON_PAPER (artefact A), and
HEXAGON_ARTEFACT_B_ROOT, HEXAGON_PAPER_B (artefact B).
"""
import importlib.util
import os
import pathlib
import re
import sys
import tempfile

CARDS = pathlib.Path(__file__).resolve().parent

spec = importlib.util.spec_from_file_location("c62", CARDS / "artefact_sorry_axiom_scan.py")
c62 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(c62)

# The two artefact roots may be overridden from the environment so that the scanner runs
# against a reader's own checkouts:
#   HEXAGON_ARTEFACT_ROOT, HEXAGON_PAPER, HEXAGON_ARTEFACT_B_ROOT, HEXAGON_PAPER_B
ARTEFACTS = [
    ("A  anthropics/formal-math (l^2)",
     pathlib.Path(os.environ.get("HEXAGON_ARTEFACT_ROOT", "/workspace/isp_lean/isp-hilbert-spaces")),
     pathlib.Path(os.environ.get("HEXAGON_PAPER", "/workspace/isp_lean/isp-hilbert-spaces/paper.tex")),
     ["Solution.lean", "Statement.lean"]),
    ("B  DaidipyaMathur/ISP-LP (L^p)",
     pathlib.Path(os.environ.get("HEXAGON_ARTEFACT_B_ROOT", "/workspace/isp_lp/ISP-LP")),
     pathlib.Path(os.environ.get("HEXAGON_PAPER_B", "/workspace/isp_lp/src/main__1_.tex")),
     ["Solution.lean", "Statement.lean"]),
]

SORRY_CLAIM = re.compile(r"without \\texttt\{sorry\}|contains no \\texttt\{sorry\}")
AXIOM_CLAIM = re.compile(r"(depending solely on|depend on no axioms other than|declares no axioms)")


def claim_sentences(paper: pathlib.Path):
    out = []
    for i, line in enumerate(paper.read_text(encoding="utf-8", errors="replace").splitlines(), 1):
        if SORRY_CLAIM.search(line) or AXIOM_CLAIM.search(line):
            out.append((i, line.strip()))
    return out


def scan_artefact(root: pathlib.Path, roots):
    """Return (tree_hits, closure_hits, axiom_hits) using the production functions."""
    saved = c62.ARTEFACT
    c62.ARTEFACT = root
    try:
        files = c62.lean_files()
        tree_hits = []
        axiom_hits = []
        for p in files:
            text = p.read_text(encoding="utf-8", errors="replace")
            for hit in c62.scan_text(text):
                tree_hits.append((str(p.relative_to(root)), hit))
            for m in re.finditer(r"^\s*(axiom|opaque)\s+([A-Za-z_][A-Za-z0-9_'.]*)", text, re.M):
                axiom_hits.append((str(p.relative_to(root)), m.group(0).strip()))
        closure = c62.import_closure(roots)
        closure_hits = []
        for p in sorted(closure):
            text = p.read_text(encoding="utf-8", errors="replace")
            for hit in c62.scan_text(text):
                closure_hits.append((str(p.relative_to(root)), hit))
    finally:
        c62.ARTEFACT = saved
    return tree_hits, closure_hits, axiom_hits, len(files), len(closure)


def control_planted_sorry() -> bool:
    """Plant a file containing `sorry` and require the scan to report it."""
    with tempfile.TemporaryDirectory() as d:
        root = pathlib.Path(d)
        (root / "Solution.lean").write_text("import Mathlib\ntheorem t : True := by sorry\n", encoding="utf-8")
        tree_hits, closure_hits, _a, _n, _m = scan_artefact(root, ["Solution.lean"])
        return bool(tree_hits) and bool(closure_hits)


def main() -> int:
    print("Comparative claim scan -- one code path, two artefacts")
    print("=" * 78)
    ok = True
    for name, root, paper, roots in ARTEFACTS:
        print()
        print(name, "  root:", root)
        if not root.exists():
            print("  MISSING ROOT")
            ok = False
            continue
        tree_hits, closure_hits, axiom_hits, nfiles, nclosure = scan_artefact(root, roots)
        print("  files scanned: %d   import closure of %s: %d files" % (nfiles, roots, nclosure))
        print("  sorry in the whole tree      : %d" % len(tree_hits))
        for f, h in tree_hits[:12]:
            print("      %s: %s" % (f, h))
        print("  sorry in the import closure  : %d" % len(closure_hits))
        for f, h in closure_hits[:12]:
            print("      %s: %s" % (f, h))
        print("  axiom/opaque declarations    : %d" % len(axiom_hits))
        for f, h in axiom_hits[:12]:
            print("      %s: %s" % (f, h))
        print("  the paper's own claims: cited by the scanner, not transcribed")
        for i, line in claim_sentences(paper)[:4]:
            print("      paper:%d  %s" % (i, line[:150] + ("..." if len(line) > 150 else "")))
        verdict_tree = "TRUE of the tree" if not tree_hits else "FALSE of the tree"
        verdict_closure = "TRUE of the import closure" if not closure_hits else "FALSE of the import closure"
        print("  C1 'no sorry'  -> %s ; %s" % (verdict_tree, verdict_closure))
        print("  C2 'declares no axioms' -> %s" % ("TRUE" if not axiom_hits else "FALSE"))
    print()
    print("-" * 78)
    fired = control_planted_sorry()
    print("negative control (planted `sorry` must be detected): %s" % ("DETECTED" if fired else "NOT DETECTED"))
    if not fired:
        ok = False
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
