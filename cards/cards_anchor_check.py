#!/usr/bin/env python3
"""Anchor check for the theorem-card campaign (HEXAGON/cards).

Two layers:
  1. every anchor in cards_manifest.json is resolved against the artefact tree and the
     declared symbol is found on the cited line;
  2. every "file.ext:NNN" citation that appears in a card document is resolved and the
     cited line exists.

This checks references only.  A PASS says that the cited text exists at the cited place; it
says nothing about the mathematics, and a KERNEL_CHECKED label in the manifest is a separate
claim, recorded with its own transcript.


Usage: python3 cards/cards_anchor_check.py

The artefact root and the Mathlib tree may be overridden from the environment:
HEXAGON_ARTEFACT_ROOT, HEXAGON_MATHLIB_ROOT.
"""
import json, os, re, sys, pathlib

# Overridable: HEXAGON_ARTEFACT_ROOT, HEXAGON_MATHLIB_ROOT
ARTEFACT = pathlib.Path(os.environ.get("HEXAGON_ARTEFACT_ROOT", "/workspace/isp_lean/isp-hilbert-spaces"))
# the exact Mathlib the cards are checked against; citations into it are checked too,
# because "this lemma exists in this Mathlib" is a claim the campaign makes and uses.
MATHLIB = pathlib.Path(os.environ.get("HEXAGON_MATHLIB_ROOT", "/workspace/isp_lean/build434/.lake/packages/mathlib"))
CARDS = pathlib.Path(__file__).resolve().parent
MANIFEST = CARDS / "cards_manifest.json"

CITE = re.compile(r"([A-Za-z0-9_/.]+\.(?:lean|tex)):(\d+)")

# (file relative to MATHLIB, line, symbol that must be on that line)
MATHLIB_ANCHORS = [
    ("Mathlib/Topology/Algebra/Module/ContinuousLinearMap/Basic.lean", 60, "structure ContinuousLinearMap"),
    ("Mathlib/Topology/Algebra/Module/ContinuousLinearMap/Basic.lean", 62, "extends M"),
    ("Mathlib/Topology/Algebra/Module/ContinuousLinearMap/Basic.lean", 445, "theorem toLinearMap_sum"),
    ("Mathlib/Topology/Algebra/Module/ContinuousLinearMap/Basic.lean", 447, "AddMonoidHom.mk"),
    ("Mathlib/Algebra/Module/Submodule/LinearMap.lean", 269, "theorem sum_apply"),
    ("Mathlib/Algebra/Group/Hom/Defs.lean", 144, "structure AddMonoidHom"),
    ("Mathlib/Algebra/Group/Hom/Defs.lean", 145, "extends ZeroHom M N, AddHom M N"),
    ("Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean", 27, "Finset.sum s f"),
    ("Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean", 172, "Finset.sum s f"),
]


def resolve(rel: str):
    for root in (ARTEFACT, MATHLIB):
        direct = root / rel
        if direct.exists():
            return direct
    for root in (ARTEFACT, MATHLIB):
        hits = [p for p in root.rglob(pathlib.Path(rel).name) if p.is_file()]
        if len(hits) == 1:
            return hits[0]
    return None


def main() -> int:
    manifest = json.loads(MANIFEST.read_text(encoding="utf-8"))
    fails = []
    checked = 0

    for card in manifest["cards"]:
        cid = card["id"]
        for rel in [card["document"]] + card.get("lean_files", []) + card.get("artefacts", []):
            p = CARDS / rel
            if not p.exists():
                fails.append(f"{cid}: missing campaign file {rel}")
            else:
                print(f"PASS {cid}: file {rel} ({p.stat().st_size} bytes)")
        for a in card["anchors"]:
            checked += 1
            p = resolve(a["file"])
            if p is None:
                fails.append(f"{cid}: file not found {a['file']}")
                continue
            lines = p.read_text(encoding="utf-8").splitlines()
            n = a["line"]
            if n > len(lines):
                fails.append(f"{cid}: {a['file']}:{n} beyond EOF ({len(lines)} lines)")
            elif a["symbol"] not in lines[n - 1]:
                fails.append(
                    f"{cid}: {a['file']}:{n} expected '{a['symbol']}' in: {lines[n-1].strip()[:90]}")
            else:
                print(f"PASS {cid}: {a['file']}:{n}  {a['symbol']}")

    for rel, n, sym in MATHLIB_ANCHORS:
        checked += 1
        p = resolve(rel)
        if p is None:
            fails.append(f"mathlib anchor: unresolvable file {rel}")
            continue
        lines = p.read_text(encoding="utf-8").splitlines()
        if n > len(lines):
            fails.append(f"mathlib anchor: {rel}:{n} beyond EOF ({len(lines)} lines)")
        elif sym not in lines[n - 1]:
            fails.append(f"mathlib anchor: {rel}:{n} expected '{sym}' in: {lines[n-1].strip()[:90]}")
        else:
            print(f"PASS mathlib: {rel}:{n}  {sym}")

    docs = sorted(CARDS.glob("CARD_*.md"))
    cites = 0
    for doc in docs:
        text = doc.read_text(encoding="utf-8")
        for m in CITE.finditer(text):
            cites += 1
            rel, n = m.group(1), int(m.group(2))
            p = resolve(rel)
            if p is None:
                fails.append(f"{doc.name}: cites unresolvable file {rel}")
                continue
            lines = p.read_text(encoding="utf-8").splitlines()
            if n > len(lines):
                fails.append(f"{doc.name}: {rel}:{n} beyond EOF ({len(lines)} lines)")
    print(f"PASS citation scan: {cites} file:line citations in {len(docs)} card documents")

    print()
    print(f"manifest anchors checked : {checked}")
    print(f"card documents           : {len(docs)}")
    print(f"failures                 : {len(fails)}")
    for f in fails:
        print("FAIL", f)
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
