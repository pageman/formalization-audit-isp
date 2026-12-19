#!/usr/bin/env python3
"""The bundle's citable-identifier blocks, rendered from one source of truth.

venue/bundle_state.json pins the release identity: the release version, its DOI (once Zenodo has minted
one), the concept DOI, and the table of published releases with their notes. Every citable-identifier
block in the bundle is generated from that file by this module, and the compliance gate's eighteenth
check fails if any block, or any other file in the bundle, names a version or a DOI that disagrees
with it. Nothing else may edit a block: the check compares the file with the rendering.

    python3 venue/citable_blocks.py --apply     rewrite the blocks in place
    python3 venue/citable_blocks.py --check     report drift; exit 1 if there is any
"""
import json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
STATE_REL = os.path.join("venue", "bundle_state.json")
DOI_RE = re.compile(r"10\.5281/zenodo\.\d+")
VER_RE = re.compile(r"v1\.0\.\d+")

MARKER = {
    ".md": ("<!-- CITABLE-BLOCK {name} BEGIN -->", "<!-- CITABLE-BLOCK {name} END -->"),
    ".cff": ("# CITABLE-BLOCK {name} BEGIN", "# CITABLE-BLOCK {name} END"),
    ".tex": ("% CITABLE-BLOCK {name} BEGIN", "% CITABLE-BLOCK {name} END"),
    ".txt": ("# CITABLE-BLOCK {name} BEGIN", "# CITABLE-BLOCK {name} END"),
}

# file, block name, locator (used once, to find the region in the file as it stands),
# template name. The locator is only consulted the first time; after that the markers delimit.
BLOCKS = [
    ("README.md", "readme_citable",
     r"(?s)## Citable identifier\n.*?(?=\n## )", "readme_citable"),
    ("README.md", "readme_citable_row",
     r"\| the citable archive \|.*\n", "readme_citable_row"),
    ("CITATION.cff", "cff_message", r"(?s)\A.*\Z", "cff_message"),
    ("STATUS.md", "status_citable_row",
     r"\| the citable archive \|.*\n", "status_citable_row"),
    ("STATUS.md", "status_zenodo_bullet",
     r"(?s)\* Zenodo \*\*v1\.0\.7\*\* \(.*?DOIs\.\n", "status_zenodo_bullet"),
    ("LINK_CHECKLIST.md", "link_checklist_step2",
     r"(?s)\*\*DONE \(2026-12-15\)\.\*\*.*?(?=\n\*How it was uploaded\.\*)", "link_checklist_step2"),
    ("LINK_CHECKLIST.md", "link_checklist_slot_row",
     r"\| `<ZENODO-DOI>` \|.*\n", "link_checklist_slot_row"),
    ("LINK_SLOTS_SPEC.md", "link_slots_live",
     r"(?s)\*\*Live as of 2026-12-15, 04:2x UTC\.\*\*.*?five files listed above directly\.\n", "link_slots_live"),
    ("LINK_SLOTS_SPEC.md", "link_slots_doi_line",
     r"The Zenodo version DOI is\n`10\.5281/zenodo\.25217583`", "link_slots_doi_line"),
    ("DEPOSIT_FORM.md", "deposit_form_zenodo",
     r"(?s)1\. \*\*The Zenodo DOI .*?their own DOIs\.\n", "deposit_form_zenodo"),
    ("DEPOSIT_FRONT_MATTER.md", "deposit_front_link_slots",
     r"(?s)3\. \*\*The link slots\*\* .*?cited instead\.\n", "deposit_front_link_slots"),
]

DOC_EXT = (".md", ".cff", ".tex", ".txt")
ALL_EXT = DOC_EXT + (".json", ".py")
SKIP_DIRS = {"__pycache__", ".git", "_mp_build", "mirror_stage"}


def load_state(root):
    with open(os.path.join(root, STATE_REL), encoding="utf-8") as fh:
        return json.load(fh)


def known_dois(st):
    out = {st["concept_doi"]}
    for r in st["releases"]:
        if r.get("doi"):
            out.add(r["doi"])
    if st.get("release_doi"):
        out.add(st["release_doi"])
    return out


def known_versions(st):
    return {r["release"] for r in st["releases"]} | {st["release"]}


def known_pairs(st):
    out = {}
    for r in st["releases"]:
        if r.get("doi"):
            out[(r["release"], r["doi"])] = True
    return out


def ctx(st):
    hist = ["`%s` (`%s`, %s)" % (r["doi"], r["release"], r["note"])
            for r in st["releases"] if r.get("doi")]
    hist_dois = ["`%s`" % r["doi"] for r in st["releases"] if r.get("doi")]
    older = hist_dois[:-1]
    return {
        "concept": st["concept_doi"],
        "release": st["release"],
        "latest_release": st["latest_published"]["release"],
        "latest_doi": st["latest_published"]["doi"],
        "latest_record": st["latest_published"]["record"],
        "history": ", ".join(hist[:-1]) + " and " + hist[-1],
        "older_dois": ", ".join(older),
    }


def t_readme_citable(st, c):
    return ("## Citable identifier\n\n"
            "The bundle is archived and published on Zenodo under the concept record `{concept}`\n"
            "(https://doi.org/{concept}), which every version of this work shares. **This tree is version\n"
            "`{release}`** --- the release prepared for the next deposit under that concept record; Zenodo\n"
            "mints its version DOI when that deposit is published, and writes it into\n"
            "`venue/bundle_state.json` at that moment.\n\n"
            "The latest published version is `{latest_release}`, version DOI `{latest_doi}`\n"
            "(https://doi.org/{latest_doi}), record at https://zenodo.org/records/{latest_record}. Earlier\n"
            "versions of the same work stay public with their own DOIs: {history}. The paper's `file:line`\n"
            "anchors name the audited artefacts' commits, which do not move; the bundle's own files are frozen\n"
            "in each published version's archive, and every archive carries the integrity baseline that lists\n"
            "the files it carries. This repository grows; the published archives do not.\n")


def t_readme_citable_row(st, c):
    return ("| the citable archive | https://doi.org/{latest_doi} (`{latest_release}`; the concept record is "
            "https://doi.org/{concept}) | the frozen copy of the bundle, with the manuscript's source and PDF. "
            "This tree is {release}, the release prepared for the next deposit under the same concept record |\n")


def t_cff_message(st, c):
    return ("cff-version: 1.2.0\n"
            "title: Auditing AI-generated Lean 4 formalizations --- the audit bundle\n"
            "message: >-\n"
            "  The instrument behind the paper \"Auditing AI-generated Lean 4 formalizations: a layered method,\n"
            "  applied to two claimed counterexamples to the invariant subspace problem\": checkers with negative\n"
            "  controls, concordance manifests, falsification-probe ledgers and kernel logs. The citable identifier\n"
            "  for this bundle is the Zenodo concept record {concept}, which every version of this work shares;\n"
            "  this tree is version {release}, and the latest published version is {latest_release}, version DOI\n"
            "  {latest_doi}. The record archives the bundle tree, the manuscript source and PDF, and the two\n"
            "  Hexagon upload archives as deposited.\n"
            "type: dataset\n"
            "authors:\n"
            "  - family-names: Pajo\n"
            "    given-names: Paul\n"
            "    orcid: \"0000-0002-0044-3114\"\n"
            "    email: paulamerigo.pajojr@benilde.edu.ph\n"
            "date-released: \"2026-12-13\"\n"
            "license: CC-BY-SA-4.0\n"
            "repository-code: \"https://github.com/pageman/formalization-audit-isp\"\n"
            "keywords:\n"
            "  - formalization audit\n"
            "  - Lean 4\n"
            "  - AI-generated mathematics\n"
            "  - verification methodology\n"
            "  - concordance checking\n"
            "  - invariant subspace problem\n")


def t_status_citable_row(st, c):
    return ("| the citable archive | Zenodo [{latest_doi}](https://doi.org/{latest_doi}) (concept `{concept}`; "
            "earlier versions {older_dois}) | public, {latest_release}; this tree is {release}, prepared for the "
            "next deposit |\n")


def t_status_zenodo_bullet(st, c):
    return ("* Zenodo **{release}** is this tree, prepared for the next deposit under the concept record\n"
            "  `{concept}`; the latest published version, **{latest_release}** (`{latest_doi}`), carries the\n"
            "  manuscript deposited with the venue's revision, the two uploads and the bundle archive. The\n"
            "  earlier versions stay public with their own DOIs.\n")


def t_link_checklist_step2(st, c):
    return ("**DONE (2026-12-15).** The bundle is published: the concept record is `{concept}`\n"
            "(https://doi.org/{concept}), and this tree is version `{release}` --- the release prepared for the\n"
            "next deposit under that concept record, whose version DOI Zenodo mints when the deposit is\n"
            "published. The latest published version is `{latest_release}`, version DOI `{latest_doi}`\n"
            "(https://doi.org/{latest_doi}), record at https://zenodo.org/records/{latest_record}, licence CC BY-NC-SA\n"
            "4.0 for our own material, creator the ORCID-linked human.\n\n"
            "Earlier versions of the same work stay public with their own DOIs: {history}. The manuscript of\n"
            "`v1.0.7` --- the manuscript of `v1.0.6` with a third section added: the audited construction\n"
            "modelled, and the seventeen consequences that model yields, in four groups, each stated as a\n"
            "proposition with a Lamport-style proof and each linked to its formal proof in the second registry\n"
            "package --- is the one the venue's first deposit carries, and every published version's archive\n"
            "carries the integrity baseline that lists the files it carries.\n\n")


def t_link_checklist_slot_row(st, c):
    return ("| `<ZENODO-DOI>` | `https://doi.org/{latest_doi}` (`{latest_release}`, the latest published "
            "version; the concept record is `https://doi.org/{concept}`; this tree is `{release}`) | the record's "
            "own API |\n")


def t_link_slots_live(st, c):
    return ("**Live as of 2026-12-15.** **Concept DOI `{concept}`** (https://doi.org/{concept}); this tree is\n"
            "version **{release}**, the release prepared for the next deposit under that concept record, and the\n"
            "slot takes the **version DOI** that Zenodo mints for it when the deposit is published. The latest\n"
            "published version is **{latest_release}**, version DOI `{latest_doi}`\n"
            "(https://doi.org/{latest_doi}), record at https://zenodo.org/records/{latest_record}. Earlier versions\n"
            "of the same work stay public with their own DOIs: {history}. The manuscript of `v1.0.7` --- the\n"
            "manuscript of `v1.0.6` with a third section added: the audited construction modelled, and the\n"
            "seventeen consequences that model yields, in four groups, each stated as a proposition with a\n"
            "Lamport-style proof and each linked to its formal proof in the second registry package --- is the one\n"
            "the venue's first deposit carries, with a bundle archive whose own baseline verifies against every\n"
            "file it carries, and with the source upload reduced to the manuscript's source, its readme and its\n"
            "licence notice. All were uploaded through the REST API rather than the GitHub-integration route, so\n"
            "each record carries the five files listed above directly.\n")


def t_link_slots_doi_line(st, c):
    return ("The Zenodo version DOI is\n"
            "`{latest_doi}` (`{latest_release}`, the latest published version); this tree is `{release}`")


def t_deposit_form_zenodo(st, c):
    return ("1. **The Zenodo DOI --- filled (2026-12-15).** The bundle is published: the concept record is\n"
            "   `{concept}` (https://doi.org/{concept}), and this tree is version `{release}` --- the release\n"
            "   prepared for the next deposit under that concept record, whose version DOI Zenodo mints when the\n"
            "   deposit is published. The latest published version is `{latest_release}`, version DOI\n"
            "   `{latest_doi}` (https://doi.org/{latest_doi}), record at\n"
            "   https://zenodo.org/records/{latest_record}; it was uploaded directly through Zenodo's REST API\n"
            "   rather than through the GitHub-integration route: the record carries the paper's PDF as its\n"
            "   preview, the TeX source, the two Hexagon upload archives exactly as deposited, and the bundle tree\n"
            "   as one archive; licence CC BY-NC-SA 4.0 for our own material, creator the ORCID-linked human, and\n"
            "   the mirror and the two audited commits recorded as related identifiers. The manuscript deposited\n"
            "   with the venue's revision has SHA-256\n"
            "   `7176ab70c56381d065e21cf0848d96aceab1eade5548056ee6ed533e96603f0e`; the earlier PDF,\n"
            "   byte-identical in `v1.0.9`, `v1.0.8` and `v1.0.7`, has SHA-256\n"
            "   `ada74372d2385a1ada07167f64f40d0be274668d246dda4b6a9f56751a18c617`. The earlier versions\n"
            "   stay public with their own DOIs: {history}.\n")


def t_deposit_front_link_slots(st, c):
    return ("3. **The link slots** --- the Zenodo DOI is filled (concept `{concept}`; the latest published\n"
            "   version is `{latest_release}`, `{latest_doi}`, and this tree is `{release}`); the two registry\n"
            "   permalinks and the prove2.me entry remain account-holder steps, and the two registry verification runs\n"
            "   are cited instead.\n")


TEMPLATES = {
    "readme_citable": t_readme_citable,
    "readme_citable_row": t_readme_citable_row,
    "cff_message": t_cff_message,
    "status_citable_row": t_status_citable_row,
    "status_zenodo_bullet": t_status_zenodo_bullet,
    "link_checklist_step2": t_link_checklist_step2,
    "link_checklist_slot_row": t_link_checklist_slot_row,
    "link_slots_live": t_link_slots_live,
    "link_slots_doi_line": t_link_slots_doi_line,
    "deposit_form_zenodo": t_deposit_form_zenodo,
    "deposit_front_link_slots": t_deposit_front_link_slots,
}


def marker_pair(path, name):
    ext = os.path.splitext(path)[1]
    b, e = MARKER[ext]
    return b.format(name=name), e.format(name=name)


def render(st, tname):
    c = ctx(st)
    return TEMPLATES[tname](st, c).format(**c)


def block_span(text, path, name, locator):
    b, e = marker_pair(path, name)
    i = text.find(b)
    if i != -1:
        j = text.find(e, i)
        if j == -1:
            return None
        return (i, j + len(e))
    m = re.search(locator, text)
    return (m.start(), m.end()) if m else None


def apply_blocks(root, st):
    changed = []
    for path, name, locator, tname in BLOCKS:
        full = os.path.join(root, path)
        with open(full, encoding="utf-8") as fh:
            text = fh.read()
        span = block_span(text, path, name, locator)
        if span is None:
            print("  !! no region found:", path, name)
            continue
        body = render(st, tname)
        b, e = marker_pair(path, name)
        block = b + "\n" + body + ("" if body.endswith("\n") else "\n") + e + "\n"
        new = text[:span[0]] + block + text[span[1]:]
        if new != text:
            with open(full, "w", encoding="utf-8") as fh:
                fh.write(new)
            changed.append("%s:%s" % (path, name))
    return changed


def split_sentences(text):
    store = []

    def _m(mo):
        store.append(mo.group(0))
        return "\x00%d\x00" % (len(store) - 1)

    t = DOI_RE.sub(_m, text)
    t = VER_RE.sub(_m, t)
    parts = re.split(r"(?<=[.;!?])\s+|\n+", t)
    return [re.sub(r"\x00(\d+)\x00", lambda mo: store[int(mo.group(1))], p) for p in parts]


def paragraphs(text):
    return re.split(r"\n\s*\n", text)


def claim_findings(text, st, path):
    out = []
    for para in paragraphs(text):
        strong = [p for p in st["claim_phrases"] if p in para]
        if not strong:
            continue
        names = sorted(set(VER_RE.findall(para)))
        if st["release"] not in names:
            out.append("%s: a paragraph makes a current-release claim (%s) but names %s, not the state's %s"
                       % (path, "; ".join(strong), ", ".join(names) or "no version", st["release"]))
    return out


def scan_text(text, st, path, live):
    out = []
    kv, kd, pairs = known_versions(st), known_dois(st), known_pairs(st)
    for v in sorted(set(VER_RE.findall(text)) - kv):
        out.append("%s: names the version %s, which the state file does not record" % (path, v))
    for d in sorted(set(DOI_RE.findall(text)) - kd):
        out.append("%s: names the DOI %s, which the state file does not record" % (path, d))
    if live:
        out.extend(claim_findings(text, st, path))
        if st["release"] not in set(VER_RE.findall(text)):
            out.append("%s: does not name the current release %s" % (path, st["release"]))
        for v, d in inline_pairs(text, st["concept_doi"]):
            if (v, d) not in pairs:
                out.append("%s: %s is named together with %s, which the state file does not pair with it"
                           % (path, v, d))
    return out


def walk(root, exts):
    for dp, dn, fn in os.walk(root):
        dn[:] = [d for d in dn if d not in SKIP_DIRS]
        for f in sorted(fn):
            if f.endswith(exts):
                yield os.path.join(dp, f)


def block_findings(root, st):
    out = []
    for path, name, locator, tname in BLOCKS:
        full = os.path.join(root, path)
        with open(full, encoding="utf-8") as fh:
            text = fh.read()
        span = block_span(text, path, name, locator)
        if span is None:
            out.append("%s: the block %s is missing" % (path, name))
            continue
        b, e = marker_pair(path, name)
        body = render(st, tname)
        want = b + "\n" + body + ("" if body.endswith("\n") else "\n") + e
        if text[span[0]:span[1]] != want:
            out.append("%s: the block %s does not match the rendering from the state file "
                       "(hand-edited or stale)" % (path, name))
    return out


def control(st):
    """The detector must fire on a stale claim. A check that cannot fail is no check."""
    stale = ("The bundle is archived and published on Zenodo: **version DOI `10.5281/zenodo.25217583`**\n"
             "(https://doi.org/10.5281/zenodo.25217583), concept DOI `10.5281/zenodo.25176952`.\n"
             "`v1.0.7` is the version deposited.\n")
    return bool(claim_findings(stale, st, "<negative control>"))


def check_bundle(root, st):
    findings = []
    live = set(st["release_documents"])
    frozen = [f["path"] for f in st["frozen"]]
    scanned = 0
    for full in walk(root, ALL_EXT):
        rel = os.path.relpath(full, root)
        try:
            with open(full, encoding="utf-8", errors="replace") as fh:
                text = fh.read()
        except Exception:
            continue
        scanned += 1
        findings.extend(scan_text(text, st, rel, rel in live))
        if rel.endswith(DOC_EXT) and any(p in text for p in st["claim_phrases"]):
            if rel not in live and not any(rel == f or rel.startswith(f) for f in frozen):
                findings.append("%s: makes a current-release claim but is neither a release document "
                                "nor a declared frozen file" % rel)
    findings.extend(block_findings(root, st))
    return {"findings": findings, "scanned": scanned, "control_fired": control(st)}


def main(argv):
    args = [a for a in argv[1:]]
    root = os.path.dirname(HERE)
    if args and not args[0].startswith("--"):
        root = args.pop(0)
    st = load_state(root)
    rc = 0
    if "--apply" in args:
        for c in apply_blocks(root, st):
            print("rewrote", c)
    if "--check" in args:
        res = check_bundle(root, st)
        print("scanned files: %d | findings: %d | negative control fired: %s"
              % (res["scanned"], len(res["findings"]), res["control_fired"]))
        for f in res["findings"]:
            print("  -", f)
        if res["findings"] or not res["control_fired"]:
            rc = 1
    return rc




def inline_pairs(text, concept):
    """Pairs the state file can be checked against: a version named next to a version DOI.

    Two shapes count: a DOI immediately followed by its version, and a sentence that names
    exactly one version and exactly one version DOI.
    """
    pairs = set()
    dois = [(m.start(), m.end(), m.group(0)) for m in DOI_RE.finditer(text)]
    vers = [(m.start(), m.end(), m.group(0)) for m in VER_RE.finditer(text)]
    for ds, de, d in dois:
        for vs, ve, v in vers:
            if 0 <= vs - de <= 10:
                pairs.add((v, d))
    for vs, ve, v in vers:
        for ds, de, d in dois:
            if 0 <= ds - ve <= 10:
                pairs.add((v, d))
    for sent in split_sentences(text):
        sv = sorted(set(VER_RE.findall(sent)))
        sd = sorted({d for d in DOI_RE.findall(sent) if d != concept})
        if len(sv) == 1 and len(sd) == 1:
            pairs.add((sv[0], sd[0]))
    return sorted(pairs)


if __name__ == "__main__":
    sys.exit(main(sys.argv))
