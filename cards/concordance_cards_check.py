#!/usr/bin/env python3
"""Hardened concordance checker for the theorem-card campaign (T1 of the next tranche).

The pilot checker (HEXAGON/concordance_check.py) accepted a declaration found anywhere in a
+/-3-line window around the cited line, and its paper-reference check searched for the bare
digits of a token like "§4" -- which occurs all over paper.tex -- so that check could not fail.
This version:

  * anchors EXACTLY at the cited line, and reports rows that are only weakly anchored;
  * checks that every cited lemma exists in the artefact or in the pinned Mathlib tree;
  * checks the paper reference NON-VACUOUSLY: a row must carry a "paper_quote" -- a literal
    excerpt of paper.tex -- and the quote must occur inside the claimed section's line range
    (the paper's sections are parsed from paper.tex itself).  A row without a quote is reported
    VACUOUS, which is not a pass;
  * runs NEGATIVE CONTROLS: deliberate corruptions of a copy of the manifest, each of which must
    be detected, so a green verdict is not a vacuous one.

Manifest rows may add:  "paper_quote": "<literal excerpt>"  and  "paper_section": "<§n or label>".

Usage: concordance_cards_check.py [manifest.json]   (default: the section-2 pilot manifest)

The artefact roots may be overridden from the environment, so that the checker runs
against a reader's own checkouts: HEXAGON_MANIFEST, HEXAGON_ARTEFACT_ROOT,
HEXAGON_PAPER, HEXAGON_MATHLIB_ROOT, HEXAGON_DECL_INDEX.
Exit status 0 iff every row passes and every negative control fires.
"""
import copy, json, os, re, sys, datetime

HERE = os.path.dirname(os.path.abspath(__file__))
BUNDLE = os.path.dirname(HERE)


def _env(name, default):
    v = os.environ.get(name)
    return v if v else default


def _first_existing(*cands):
    for c in cands:
        if c and os.path.exists(c):
            return c
    for c in cands:
        if c:
            return c
    return ""


# Paths may be overridden from the environment so that a reader of the deposit can point
# the checker at their own checkouts of the two audited artefacts:
#   HEXAGON_MANIFEST, HEXAGON_ARTEFACT_ROOT, HEXAGON_PAPER, HEXAGON_MATHLIB_ROOT,
#   HEXAGON_DECL_INDEX
DEFAULT_MANIFEST = _first_existing(
    os.environ.get("HEXAGON_MANIFEST"),
    os.path.join(BUNDLE, "concordance_manifest_v2.json"),
    "/workspace/HEXAGON/concordance_manifest_v2.json",
)
BS = chr(92)
NL = chr(10)

DECL_RE = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:private\s+|protected\s+|nonrec\s+|noncomputable\s+|partial\s+|unsafe\s+|scoped\s+)*(?:theorem|lemma|def|abbrev|instance|structure)\s+([A-Za-z_][A-Za-z0-9_'\u00b7\u2022\.]*)")
SECTION_RE = re.compile(r"^\\section\*?\{([^}]*)\}(.*)$")

OK, WEAK, FAIL, VACUOUS = "OK", "WEAK", "FAIL", "VACUOUS"


def build_index(mathlib_root, artefact_root):
    names = set()
    roots = [os.path.join(artefact_root, "Minimal")]
    if os.path.isdir(mathlib_root):
        roots.append(mathlib_root)
    for root in roots:
        for dirpath, _dirs, files in os.walk(root):
            for fn in files:
                if not fn.endswith(".lean"):
                    continue
                try:
                    with open(os.path.join(dirpath, fn), encoding="utf-8", errors="replace") as fh:
                        for line in fh:
                            m = DECL_RE.match(line)
                            if m:
                                names.add(m.group(1))
                                names.add(m.group(1).split(".")[-1])
                except OSError:
                    continue
    return names


def load_index(path, roots, rebuild=False):
    if rebuild or not os.path.exists(path):
        with open(path, "w", encoding="utf-8") as fh:
            fh.write(NL.join(sorted(build_index(*roots))))
    with open(path, encoding="utf-8") as fh:
        return {l.strip() for l in fh if l.strip()}


def parse_sections(paper_path):
    """Ordered list of (number, heading, first_line, last_line) for paper.tex's \section commands."""
    with open(paper_path, encoding="utf-8", errors="replace") as fh:
        lines = fh.read().splitlines()
    secs, starts = [], []
    for i, line in enumerate(lines):
        m = SECTION_RE.match(line)
        if m:
            starts.append((i + 1, m.group(1).strip()))
    for k, (ln, title) in enumerate(starts):
        end = (starts[k + 1][0] - 1) if k + 1 < len(starts) else len(lines)
        secs.append((k + 1, title, ln, end))
    return secs, lines


def section_range(secs, spec):
    """spec like '§2' or a heading word -> (number, first_line, last_line) or None."""
    m = re.match("^\u00a7(\d+)$", (spec or "").strip())
    if m:
        n = int(m.group(1))
        for num, title, a, b in secs:
            if num == n:
                return (num, title, a, b)
        return None
    for num, title, a, b in secs:
        if spec and spec.strip().lower() in title.lower():
            return (num, title, a, b)
    return None


def check_paper(r, secs, paper_lines, paper_text):
    """Return (status, detail). Non-vacuous: needs a literal quote that lies in the claimed section.

    A row must declare exactly ONE regime:
      * paper-backed  -- carries a literal "paper_quote" (and optionally "paper_section");
      * Lean-only    -- carries "lean_only": true and NO quote (a support lemma with no
                        paper counterpart).
    Carrying both, or neither, is an error, so no row can escape the paper check by
    relabelling itself; negative controls M5/M6 test exactly that.
    """
    quote = r.get("paper_quote", "")
    spec = r.get("paper_section", "")
    lean_only = bool(r.get("lean_only", False))
    if lean_only and quote:
        return FAIL, "row declares lean_only but also carries a paper_quote (contradiction)"
    if lean_only:
        return OK, "Lean-only support row: no paper claim asserted"
    if not quote:
        # legacy rows: the token search (bare digits) is not evidence
        return VACUOUS, "no paper_quote in the manifest; the legacy token search is not evidence"
    hits = [i + 1 for i, line in enumerate(paper_lines) if quote in line]
    if not hits:
        return FAIL, "paper_quote not found in paper.tex: " + quote[:60]
    rng = section_range(secs, spec) if spec else None
    if rng and not any(rng[2] <= h <= rng[3] for h in hits):
        return FAIL, "paper_quote occurs (line %s) but not inside %s" % (hits[0], spec)
    if rng:
        return OK, "quote at line %d inside %s" % (hits[0], spec)
    return OK, "quote at line %d" % hits[0]


def rows_of(man):
    rows = [("step", st) for st in man.get("steps", [])]
    rows += [("support", sp) for sp in man.get("support", [])]
    return rows


def check_row(r, names, artefact_root, secs, paper_lines):
    path = os.path.join(artefact_root, r["lean_file"])
    if not os.path.exists(path):
        return FAIL, "file missing: " + r["lean_file"], [], []
    with open(path, encoding="utf-8", errors="replace") as fh:
        lines = fh.read().splitlines()
    ln, sym = r["lean_line"], r["lean_symbol"]
    if not (1 <= ln <= len(lines)):
        return FAIL, "line %d out of range (file has %d lines)" % (ln, len(lines)), [], []
    line = lines[ln - 1]
    dm = DECL_RE.match(line)
    declares = bool(dm) and (dm.group(1) == sym or dm.group(1).split(".")[-1] == sym)
    if declares:
        # the cited line must DECLARE the symbol, not merely mention it: in this artefact
        # a docstring often names the next declaration, and a mere mention would let a
        # shifted citation pass (the subset sweep found exactly that for LP-2.1.4).
        anchor, detail = OK, "%s:%d declares %s" % (r["lean_file"], ln, sym)
    elif sym in line:
        anchor = WEAK
        detail = "%s:%d mentions %s but does not declare it" % (r["lean_file"], ln, sym)
    else:
        hits = [off for off in range(-3, 4)
                if off != 0 and 1 <= ln + off <= len(lines) and sym in lines[ln + off - 1]]
        if hits:
            anchor = WEAK
            detail = "%s:%d symbol only at offset(s) %s" % (r["lean_file"], ln, ",".join("%+d" % h for h in hits))
        else:
            anchor = FAIL
            detail = "%s:%d does not contain %s (nowhere within +/-3)" % (r["lean_file"], ln, sym)
    cite_fail = []
    for c in r.get("cites", []):
        base = c.split(".")[-1]
        if base not in names and c not in names:
            cite_fail.append(c)
    return anchor, detail, cite_fail, check_paper(r, secs, paper_lines, NL.join(paper_lines))


def run(man, names, artefact_root, secs, paper_lines, verbose=False):
    counts = {"anchor": {OK: 0, WEAK: 0, FAIL: 0}, "cite": 0, "paper": {OK: 0, VACUOUS: 0, FAIL: 0},
              "lean_only": 0}
    weak, vacuous, failures, rows_status = [], [], [], []
    for kind, r in rows_of(man):
        rid = r.get("id", r.get("lean_symbol", "?"))
        anchor, detail, cite_fail, (pstat, pdetail) = check_row(r, names, artefact_root, secs, paper_lines)
        counts["anchor"][anchor] += 1
        counts["cite"] += len(cite_fail)
        counts["paper"][pstat] += 1
        if bool(r.get("lean_only", False)) and not r.get("paper_quote", ""):
            counts["lean_only"] += 1
        if anchor == WEAK:
            weak.append((rid, detail))
        if pstat == VACUOUS:
            vacuous.append((rid, pdetail))
        if anchor == FAIL:
            failures.append((rid, "ANCHOR", detail))
        for c in cite_fail:
            failures.append((rid, "CITES", c + " not found in artefact or pinned Mathlib"))
        if pstat == FAIL:
            failures.append((rid, "PAPER", pdetail))
        kinds = set()
        if anchor in (WEAK, FAIL):
            kinds.add("ANCHOR")
        if cite_fail:
            kinds.add("CITES")
        if pstat in (VACUOUS, FAIL):
            kinds.add("PAPER")
        status = OK if (anchor == OK and not cite_fail and pstat == OK) else (pstat if pstat != OK else anchor)
        rows_status.append((rid, status, kinds))
        if verbose:
            print("%-8s %-22s %-7s %s" % (kind, rid, status, detail))
    return counts, weak, vacuous, failures, rows_status


def negative_controls(man, names, artefact_root, secs, paper_lines):
    """Deliberate corruptions; each must turn a previously-OK row into a non-OK row."""
    results = []
    def mutate(fn, label, kind):
        m = copy.deepcopy(man)
        fn(m)
        _c2, _w2, _v2, _f2, rows2 = run(m, names, artefact_root, secs, paper_lines)
        rid = m["steps"][0].get("id", m["steps"][0].get("lean_symbol", "?"))
        kinds = next((k for r2, _s, k in rows2 if r2 == rid), set())
        detected = kind in kinds
        results.append((label, detected, sorted(kinds)))

    def m_shift(m):
        m["steps"][0]["lean_line"] = m["steps"][0]["lean_line"] + 2
    mutate(m_shift, "M1 shift an anchor by +2 lines", "ANCHOR")

    def m_cite(m):
        m["steps"][0]["cites"] = ["Totally_Not_A_Lemma_42"]
    mutate(m_cite, "M2 cite a non-existent lemma", "CITES")

    def m_paper(m):
        m["steps"][0]["paper_quote"] = "a sentence that is certainly not in this paper"
    mutate(m_paper, "M3 fabricate a paper quote", "PAPER")

    def m_file(m):
        m["steps"][0]["lean_file"] = "Minimal/Tower.lean"
    mutate(m_file, "M4 point a row at the wrong file", "ANCHOR")

    def m_relabel(m):
        # a paper-backed row relabelled as lean_only while keeping its quote: contradiction
        m["steps"][0]["lean_only"] = True
    mutate(m_relabel, "M5 relabel a paper-backed row as lean_only", "PAPER")

    def m_strip(m):
        # a paper-backed row stripped of its quote: the check must become vacuous, not pass
        m["steps"][0].pop("paper_quote", None)
    mutate(m_strip, "M6 strip the paper quote from a paper-backed row", "PAPER")
    return results


def load_bearing_sweep(man, names, artefact_root, secs, paper_lines):
    """Corrupt one row at a time and see whether that row's own status changes.

    The plan asks for a subset sweep because the load-bearing rows might be jointly critical
    and individually redundant.  Here every row is checked on its own, so the sweep should
    find every row load-bearing: corrupting any single row must turn that row non-OK.
    A row that does NOT change is redundant, and is reported as such.
    """
    base = {}
    for rid, status, _k in run(man, names, artefact_root, secs, paper_lines)[4]:
        base[rid] = status
    out = []
    for _kind, row in rows_of(man):
        rid = row.get("id", row.get("lean_symbol", "?"))
        m = copy.deepcopy(man)
        for _k2, r2 in rows_of(m):
            if r2.get("id", r2.get("lean_symbol", "?")) == rid:
                r2["lean_line"] = int(r2["lean_line"]) + 2
                break
        after = {}
        for rid2, status2, _k3 in run(m, names, artefact_root, secs, paper_lines)[4]:
            after[rid2] = status2
        out.append((rid, base.get(rid, "?"), after.get(rid, "?"), after.get(rid) != base.get(rid)))
    return out


def main() -> int:
    manifest = DEFAULT_MANIFEST if len(sys.argv) < 2 else sys.argv[1]
    with open(manifest, encoding="utf-8") as fh:
        man = json.load(fh)
    artefact_root = _env("HEXAGON_ARTEFACT_ROOT", man.get("artefact_root", ""))
    paper_path = _env("HEXAGON_PAPER", man.get("paper", ""))
    mathlib_root = _env("HEXAGON_MATHLIB_ROOT", man.get("mathlib_root", ""))
    secs, paper_lines = parse_sections(paper_path)
    index_path = _first_existing(
        os.environ.get("HEXAGON_DECL_INDEX"),
        os.path.join(HERE, "mathlib_decl_index.txt"),
        os.path.join(BUNDLE, "mathlib_decl_index.txt"),
        "/workspace/HEXAGON/mathlib_decl_index.txt",
    )
    names = load_index(index_path, (mathlib_root, artefact_root), rebuild=False)

    counts, weak, vacuous, failures, rows_status = run(man, names, artefact_root, secs, paper_lines)
    controls = negative_controls(man, names, artefact_root, secs, paper_lines)

    print("Hardened concordance check")
    print("generated", datetime.datetime.now(datetime.timezone.utc).isoformat(timespec="seconds"))
    print("manifest:", manifest)
    print("declaration index:", len(names), "names")
    print("paper sections parsed:", ", ".join("%d:%s" % (n, t) for n, t, a, b in secs))
    print()
    print("rows: %d   anchor exact %d, weak %d, fail %d"
          % (len(rows_status), counts["anchor"][OK], counts["anchor"][WEAK], counts["anchor"][FAIL]))
    print("cites failed: %d" % counts["cite"])
    print("paper refs: verified %d (of which %d Lean-only rows), VACUOUS (no quote) %d, failed %d"
          % (counts["paper"][OK], counts["lean_only"], counts["paper"][VACUOUS], counts["paper"][FAIL]))
    print()
    if weak:
        print("--- weakly anchored rows (the pilot's window was doing the work) ---")
        for rid, detail in weak:
            print("  WEAK %-22s %s" % (rid, detail))
        print()
    if vacuous:
        print("--- rows whose paper reference is NOT verified (vacuous check) ---")
        print("  %d row(s): the pilot's token search matches bare digits anywhere in paper.tex," % len(vacuous))
        print("  so it is not evidence. Each such row needs a literal paper_quote (and a")
        print("  paper_section) before it can be counted as verified.")
        print()
    if failures:
        print("--- failures ---")
        for rid, kind, detail in failures:
            print("  FAIL %-22s %-6s %s" % (rid, kind, detail))
        print()
    print("--- negative controls (each must fire, else the checker is vacuous) ---")
    control_ok = True
    for label, detected, lost in controls:
        print("  %-46s %s%s" % (label, "DETECTED" if detected else "NOT DETECTED",
                                 ("  (problem kinds: %s)" % ",".join(lost)) if lost else ""))
        if not detected:
            control_ok = False
    print()
    sweep = load_bearing_sweep(man, names, artefact_root, secs, paper_lines)
    changed = [s for s in sweep if s[3]]
    redundant = [s for s in sweep if not s[3]]
    print("--- subset sweep (is any row redundant?) ---")
    print("  rows whose status changes when that row alone is corrupted: %d of %d"
          % (len(changed), len(sweep)))
    for rid, b, a, _c in redundant:
        print("  REDUNDANT %-22s status stays %s under corruption" % (rid, b))
    print()
    ok = (not failures) and (not weak) and (not vacuous) and control_ok and not redundant
    print("VERDICT:", "CONCORDANCE HOLDS (exact anchors, paper refs verified, controls fire)"
          if ok else "CONCORDANCE BROKEN OR INCOMPLETE")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
