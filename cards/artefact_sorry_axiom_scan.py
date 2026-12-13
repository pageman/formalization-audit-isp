#!/usr/bin/env python3
"""
C6.2 — the paper's §6 claim about the development (paper.tex:115):

  "It contains no `sorry`, declares no axioms, and its theorems depend on no axioms other
   than `propext`, `Classical.choice` and `Quot.sound`."

C6.1 covered the four declarations printed in §6.  This card covers the whole artefact tree,
and it separates TWO questions the paper's sentence conflates:

  (A) the *import closure* of the theorem-carrying modules (Statement.lean, Solution.lean) —
      the modules that actually prove anything.  A `sorry` here would be a hole in the proof.
  (B) the *repository as a whole*, including auxiliary files.  A `sorry` here may be
      deliberate (the artefact ships `Challenge.lean`: "the theorems of Solution.lean, with
      sorry in place of their proofs, for the tool Comparator … Nothing imports this file").

The scan strips comments and string literals before matching, so a mention of `sorry` in prose
cannot create a false positive, and it runs a SELF-TEST with planted files so that it is known
to be able to fail.  A checker that cannot fail is worse than no checker.

It does NOT check that the theorems prove what they say, nor the axioms the theorems actually
use (that is the kernel's `#print axioms`, run separately in `CardArtefactAxioms.lean`).


Usage: python3 cards/artefact_sorry_axiom_scan.py

The artefact root may be overridden from the environment: HEXAGON_ARTEFACT_ROOT.
"""
import os
import pathlib
import re
import sys
import tempfile

# Overridable: HEXAGON_ARTEFACT_ROOT
ARTEFACT = pathlib.Path(os.environ.get("HEXAGON_ARTEFACT_ROOT", "/workspace/isp_lean/isp-hilbert-spaces"))
ROOTS = ["Statement.lean", "Solution.lean"]

BANNED = [
    ("sorry", r"(?<![A-Za-z0-9_'])sorry(?![A-Za-z0-9_'])"),
    ("admit", r"(?<![A-Za-z0-9_'])admit(?![A-Za-z0-9_'])"),
    ("sorryAx", r"(?<![A-Za-z0-9_'])sorryAx(?![A-Za-z0-9_'])"),
    ("Lean.ofReduceBool", r"(?<![A-Za-z0-9_'])Lean\.ofReduceBool(?![A-Za-z0-9_'])"),
    ("native_decide", r"(?<![A-Za-z0-9_'])native_decide(?![A-Za-z0-9_'])"),
    ("axiom", r"^[ \t]*axiom[ \t]"),
    ("opaque", r"^[ \t]*opaque[ \t]"),
    ("unsafe", r"^[ \t]*unsafe[ \t]"),
]

LINE_COMMENT = re.compile(r"--[^\n]*")
BLOCK_COMMENT = re.compile(r"/-.*?-/", re.DOTALL)
STRING = re.compile(r'"(?:[^"\\\n]|\\.)*"')
IMPORT = re.compile(r"^[ \t]*import[ \t]+([A-Za-z0-9_.]+)", re.MULTILINE)


def strip_comments_and_strings(text: str) -> str:
    def blank(m):
        return re.sub(r"[^\n]", " ", m.group(0))
    text = BLOCK_COMMENT.sub(blank, text)
    text = LINE_COMMENT.sub(blank, text)
    return STRING.sub(blank, text)


def scan_text(text: str):
    clean = strip_comments_and_strings(text)
    hits = {}
    for name, pat in BANNED:
        rx = re.compile(pat, re.MULTILINE)
        lines = [i + 1 for i, ln in enumerate(clean.splitlines()) if rx.search(ln)]
        if lines:
            hits[name] = lines
    return hits


def lean_files():
    return [p for p in sorted(ARTEFACT.rglob("*.lean"))
            if ".lake" not in p.parts and "build" not in p.parts]


def resolve_module(mod: str):
    """Map a Lean module name to a file in the artefact tree, or None if it is Mathlib/Lean."""
    direct = ARTEFACT / (mod.replace(".", "/") + ".lean")
    if direct.exists():
        return direct
    nested = ARTEFACT / mod.replace(".", "/") / "Basic.lean"
    if nested.exists():
        return nested
    return None


def import_closure(roots):
    """The set of artefact files transitively imported by the roots."""
    seen, stack = set(), []
    for r in roots:
        stack.append(ARTEFACT / r)
    while stack:
        p = stack.pop()
        if p in seen or not p.exists():
            continue
        seen.add(p)
        text = p.read_text(encoding="utf-8")
        for m in IMPORT.finditer(text):
            target = resolve_module(m.group(1))
            if target is not None and target not in seen:
                stack.append(target)
    return seen


def selftest() -> int:
    cases = [
        ("planted_sorry.lean", "theorem t : True := by\n  sorry\n", {"sorry"}),
        ("planted_comment.lean", "-- mentions sorry and admit in prose\ntheorem t : True := trivial\n", set()),
        ("planted_string.lean", 'theorem t : True := trivial -- "sorry"\n', set()),
        ("planted_native.lean", "theorem t : Nat := by native_decide\n", {"native_decide"}),
        ("planted_axiom.lean", "axiom myAxiom : True\n", {"axiom"}),
        ("planted_blockcomment.lean", "/- sorry -/\ntheorem t : True := trivial\n", set()),
    ]
    failures = []
    with tempfile.TemporaryDirectory() as d:
        d = pathlib.Path(d)
        for name, text, expect in cases:
            (d / name).write_text(text, encoding="utf-8")
            got = set(scan_text((d / name).read_text(encoding="utf-8")))
            if got != expect:
                failures.append(f"{name}: expected {sorted(expect)}, got {sorted(got)}")
    if failures:
        print("SELF-TEST FAILED — the checker cannot be trusted:")
        for f in failures:
            print("  FAIL", f)
        return 1
    print(f"SELF-TEST PASS — {len(cases)} planted files, expected verdicts reproduced")
    return 0


def main() -> int:
    if "--selftest" in sys.argv:
        return selftest()
    if selftest() != 0:
        return 1

    files = lean_files()
    closure = import_closure(ROOTS)
    hits_by_file = {}
    for p in files:
        hits_by_file[p] = scan_text(p.read_text(encoding="utf-8"))

    print("--- (A) import closure of the theorem-carrying modules ---")
    closure_hits = 0
    for p in sorted(closure):
        h = hits_by_file.get(p, {})
        rel = p.relative_to(ARTEFACT)
        if h:
            closure_hits += len(h)
            print(f"FAIL {rel}: {h}")
        else:
            print(f"PASS {rel}: no banned token")
    print(f"closure files: {len(closure)}, banned tokens inside: {closure_hits}")

    print()
    print("--- (B) the repository as a whole ---")
    tree_hits = []
    for p in files:
        h = hits_by_file.get(p, {})
        if h:
            tree_hits.append((p, h))
            rel = p.relative_to(ARTEFACT)
            in_closure = "in-closure" if p in closure else "OUTSIDE-CLOSURE"
            print(f"FAIL {rel} [{in_closure}]: {h}")
    print(f"tree files: {len(files)}, files with a banned token: {len(tree_hits)}")

    print()
    print(f"VERDICT_A (import closure of Statement.lean + Solution.lean): "
          f"{'CLEAN' if closure_hits == 0 else 'HOLES PRESENT'}")
    if tree_hits:
        print("VERDICT_B (repository as a whole): HOLES PRESENT in "
              + ", ".join(str(p.relative_to(ARTEFACT)) for p, _ in tree_hits))
        for p, h in tree_hits:
            if p not in closure:
                print(f"  NOTE {p.relative_to(ARTEFACT)} is outside the import closure; its own "
                      f"docstring says what it is for.")
    else:
        print("VERDICT_B (repository as a whole): CLEAN")
    print("SCOPE LIMIT: static scan of the sources; the axioms the theorems actually use are")
    print("            certified separately by #print axioms over the whole development.")
    return 0 if closure_hits == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
