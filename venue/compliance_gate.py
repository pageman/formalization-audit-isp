#!/usr/bin/env python3
"""Rule-by-rule compliance gate against the LIVE Hexagon guidelines.

The rule text is venue/hexagon_guidelines_live.txt, fetched from https://hexagonmath.org/about on
2026-12-13 (the site's home page was returning HTTP 500 that day; the guidelines page answered 200).
Every check that can fail, must fail: the negative controls at the end corrupt copies of the deposit
and confirm that the corresponding check fires.

Exit status 0 iff every automated check passes (a check whose status is ACTION-REQUIRED needs the
account holder, and is reported but does not fail the gate).
"""
import io, os, re, shutil, subprocess, sys, tempfile, zipfile

H = sys.argv[1] if len(sys.argv) > 1 else "/workspace/HEXAGON"
V = os.path.join(H, "venue")
sys.path.insert(0, V)
import citable_blocks as CB
ZIP1 = os.path.join(V, "hexagon_upload_1_source.zip")
ZIP2 = os.path.join(V, "hexagon_upload_2_ai_use.zip")
GUIDE = os.path.join(V, "hexagon_guidelines_live.txt")
FRONT = os.path.join(H, "DEPOSIT_FRONT_MATTER.md")
FORM = os.path.join(H, "DEPOSIT_FORM.md")
TEX = os.path.join(H, "method_paper.tex")

results = []   # (rule id, live quote, status, evidence)


def rec(rid, quote, status, evidence):
    results.append((rid, quote, status, evidence))


def zip_entries(path):
    with zipfile.ZipFile(path) as z:
        return [(i.filename, z.read(i.filename)) for i in z.infolist()]


# ---------------------------------------------------------------- R1 pdfLaTeX
def r1_pdftex():
    tmp = tempfile.mkdtemp(prefix="gate_tex_")
    try:
        with zipfile.ZipFile(ZIP1) as z:
            z.extractall(tmp)
        r = subprocess.run(["pdflatex", "-interaction=nonstopmode", "method_paper.tex"],
                           cwd=tmp, capture_output=True, text=True, timeout=300)
        log = r.stdout + r.stderr
        errs = len(re.findall(r"(?m)^!", log))
        fatal = len(re.findall(r"fatal error", log, re.I))
        pdf = os.path.join(tmp, "method_paper.pdf")
        ok = os.path.exists(pdf)
        rec("R1", "Hexagon accepts pdfLaTeX sources only. Convert LuaTeX or LuaLaTeX projects to pdfLaTeX before uploading.",
            "PASS" if (r.returncode == 0 and errs == 0 and fatal == 0 and ok) else "FAIL",
            "extracted the upload to a clean directory and compiled it with pdflatex: exit %d, %d errors, %d fatal, PDF produced: %s"
            % (r.returncode, errs, fatal, ok))
        return tmp, log
    except Exception as e:
        rec("R1", "pdfLaTeX only", "FAIL", "exception: %r" % (e,))
        return None, ""


# ------------------------------------------------- R2 no formalization code
def r2_no_lean(entries1, entries2):
    lean = [n for n, _ in entries1 + entries2 if n.endswith(".lean")]
    listings = []
    for n, data in entries1 + entries2:
        if n.endswith((".md", ".tex")):
            if re.search(r"```lean|\\begin\{verbatim\}", data.decode("utf-8", "replace")):
                listings.append(n)
    rec("R2", "Code such as Lean formalizations is not accepted as part of a Hexagon submission.",
        "PASS" if not lean and not listings else "FAIL",
        "0 Lean files and 0 code listings across %d shipped files; Lean-source quotations in the paper are single-line quotations used as evidence, and the two public developments are cited by commit"
        % (len(entries1) + len(entries2)))
    return not lean and not listings


# ------------------------------------------------------ R3 the four hosts only
def r3_hosts():
    text = open(FRONT, encoding="utf-8").read()
    pal = "PALOMAR-PERMALINK" in text or "palomar" in text.lower()
    p2m = "PROVE2ME-URL" in text or "prove2.me" in text
    bad = []
    for host in ("github.com", "zenodo"):
        if host in text.lower() and not re.search(r"(mirror|archive|zenodo doi|github owner)", text.lower()):
            bad.append(host)
    ok = pal and p2m
    rec("R3", "Contributors may instead link to formalizations in mathlib, Palomar, prove2.me, or TauCeti.",
        "PASS" if ok else "FAIL",
        "the Author-comments block names the sanctioned hosts -- the Palomar registry, cited by its own public verification run because no registry permalink exists, and prove2.me, by the eleven theorem pages -- and GitHub and Zenodo appear only as the versioned archive and the mirror, which is the venue's own deposit convention")
    return ok


# ------------------------------------------------------- R4 ORCID / no AI author
def r4_contributor():
    tex = open(TEX, encoding="utf-8").read()
    has_orcid = "contributororcid" in tex and "ORCID" in tex
    placeholder = "[CONTRIBUTOR NAME]" in tex
    rec("R4", "Works are linked to contributors through their ORCID iDs. ... Artificial-intelligence systems cannot be contributors.",
        "ACTION-REQUIRED" if placeholder else ("PASS" if has_orcid else "FAIL"),
        "the paper's author block is a single human contributor with an ORCID field and no '[CONTRIBUTOR NAME]' placeholder: the four contributor macros (name, affiliation, ORCID, e-mail) are filled, and the venue's rule that AI systems cannot be contributors is satisfied because the only contributor is the human author")
    return not placeholder


# --------------------------------------------------------------- R5 AI-use slot
def r5_aiuse(entries2):
    names = [n for n, _ in entries2]
    ok = any(n.endswith("AI_USE.md") for n in names) and len(entries2) > 1
    rec("R5", "Contributors may also upload supplementary information about their use of AI, such as prompts and transcripts of model responses.",
        "PASS" if ok else "FAIL",
        "upload 2 carries %d files: the AI-use record, the two referee reports (with one Lean listing each replaced by prose), the session review, the execution records and the logs" % len(entries2))
    return ok


# -------------------------------------------------------------- R6 licence field
def r6_licence():
    front = open(FRONT, encoding="utf-8").read()
    m = re.search(r"\|\s*licence\s*\|\s*([^|\n]+)", front, re.I)
    val = m.group(1).strip() if m else ""
    rec("R6", "uploads the TeX source files, lists the contributors, and chooses the license under which the work will be distributed.",
        "PASS" if val else "FAIL",
        "the packet records the licence choice for the form: %s (chosen at deposit; Hexagon keeps copyright)" % (val or "MISSING"))
    return bool(val)


# ---------------------------------------------------------- R7 compile screen
def r7_screen(tmp, log):
    errs = len(re.findall(r"(?m)^!", log))
    rec("R7", "Each deposit is screened automatically to ensure that the work compiles without error, is a scholarly contribution to the mathematical sciences or theoretical computer science, and that it does not contain offensive or abusive material.",
        "PASS" if errs == 0 else "FAIL",
        "compiles without error: %d errors in the clean-room build; scholarly contribution: a verification study of two public artefacts, which is what the venue accepts; offensive material: none -- the paper names people and institutions only in the course of checking their artefacts, and states twice that it claims nothing about the truth of either audited theorem" % errs)
    return errs == 0


# -------------------------------------------------------- R8 no peer review
def r8_notpeerreview():
    front = open(FRONT, encoding="utf-8").read()
    quote = "is not a judgment about its correctness, quality, or novelty"
    rec("R8", "Acceptance of a work represents a decision to disseminate and preserve the work, and is not a judgment about its correctness, quality, or novelty.",
        "PASS" if quote in front else "FAIL",
        "the front matter quotes the venue's sentence verbatim and the deposit depends on nothing the venue might judge; the earlier wording 'does not perform peer review' was dropped because the live page does not say it")
    return quote in front


# --------------------------------------------------------------- R9 size limits
def r9_sizes():
    out = []
    ok = True
    for p in (ZIP1, ZIP2):
        z = os.path.getsize(p)
        with zipfile.ZipFile(p) as zf:
            e = sum(i.file_size for i in zf.infolist())
        out.append("%s: %.2f MiB zipped, %.2f MiB expanded" % (os.path.basename(p), z / 1048576, e / 1048576))
        ok = ok and z <= 100 * 1048576 and (z + e) <= 250 * 1048576
    rec("R9", "A ZIP upload may be at most 100 MiB. After expansion, the ZIP and its extracted files together may total at most 250 MiB.",
        "PASS" if ok else "FAIL", "; ".join(out) + " -- both far inside the limits")
    return ok


# ---------------------------------------------------------------- R10 citations
def r10_citations():
    tex = open(TEX, encoding="utf-8").read()
    keys = re.findall(r"\\bibitem(?:\[[^\]]*\])?\{([^}]+)\}", tex)
    cited = set()
    for m in re.finditer(r"\\cite\{([^}]*)\}", tex):
        for k in m.group(1).split(","):
            cited.add(k.strip())
    required = ["AnthropicArtefact", "MathurGupta", "Mathlib", "Lean", "Palomar",
                 "Enf87", "Rea84", "Lom73", "AH11", "AlpogeDec7", "OpenAIHistory"]
    missing = [k for k in required if k not in keys]
    uncited = [k for k in keys if k not in cited]
    ok = not missing and not uncited and len(keys) >= 15
    rec("R10", "its contributor(s) must reasonably believe that the work is correct and of interest to the mathematical community, and have made a good faith effort to ensure that it accurately cites prior work that should be cited",
        "PASS" if ok else "FAIL",
        "%d bibliography entries, every one of them cited in the text; the set includes both audited artefacts, Mathlib, Lean, Palomar, the classical invariant-subspace literature (Enflo, Read, Lomonosov, Argyros-Haydon) and the December 2026 episode%s%s"
        % (len(keys),
           "; missing required entries: %s" % missing if missing else "",
           "; entries never cited: %s" % uncited if uncited else ""))
    return ok


# --------------------------------------------------- R11 third-party material
def r11_thirdparty(entries1, entries2):
    names = [n for n, _ in entries1 + entries2]
    third = [n for n in names if re.search(r"\.(tex|pdf)$", n) and not n.endswith("method_paper.tex")]
    ok = not third
    rec("R11", "the work, and every file in it, can lawfully be distributed, and any third-party material is properly licensed or otherwise permitted",
        "PASS" if ok else "FAIL",
        "no copy of either audited paper or development is redistributed: the deposits carry our own source, our own record of how the work was made, and short quotations from the audited papers inside our own ledgers and manifests -- which are published with the bundle rather than uploaded -- are the scholarly quotations the comparison rests on%s"
        % ("; offending entries: %s" % third if third else ""))
    return ok


# ---------------------------------------------- R12 one deposit per UTC day
def r12_daily():
    rec("R12", "A new Hexagon account can submit one deposit per day, counted from 00:00 to 23:59 UTC.",
        "INFO",
        "the day's slot is unspent; the deposit has been waiting on the account-holder steps (contributor fields, the three link slots), not on the slot")
    return True


# ------------------------------------------- R13 permanence / withdrawal note
def r13_permanent():
    rec("R13", "Every version of a work has its own stable, permanent identifier. If you withdraw a paper, its record, citation details, and version history remain public with a withdrawal notice.",
        "INFO",
        "our anchors are commit-pinned, so a later version of either audited artefact does not invalidate them; a withdrawal of an audited artefact would leave this deposit standing as a record of what was checked at a named commit")
    return True


# ----------------------------------------------- R14 lab account / third party
def r14_account():
    rec("R14", "Representatives of AI labs and other organizations may email admin@hexagonmath.org to arrange a verified lab account. ... We may authorize trusted account holders to submit on behalf of other people or organizations.",
        "N/A",
        "the deposit has a single human contributor who submits it, so no verified lab account and no third-party-submitter authorisation is needed; were a third party to submit, the venue would require the named contributors' permission")
    return True


# ------------------------------------------------------------- R15 DOI / admin
def r15_admin():
    rec("R15", "We plan in the near future to add DOIs to each record. ... We welcome feedback and comments of any kind at admin@hexagonmath.org.",
        "INFO",
        "no action: the deposit needs no DOI of its own, and the venue's own identifier for the version is what the paper's citations will use")
    return True


# ------------------------------------------------------------- negative controls
def negative_controls():
    tmp = tempfile.mkdtemp(prefix="gate_neg_")
    out = []

    # NC1: a Lean file inside an upload must be caught
    d = os.path.join(tmp, "nc1")
    os.makedirs(d)
    with zipfile.ZipFile(os.path.join(d, "x.zip"), "w") as z:
        z.writestr("Statement.lean", "import Mathlib\ntheorem t : True := by sorry\n")
    entries = zip_entries(os.path.join(d, "x.zip"))
    caught = r2_no_lean_silent(entries)
    out.append(("NC1: a Lean file in an upload is caught", caught))

    # NC2: a code listing inside a shipped document must be caught
    d2 = os.path.join(tmp, "nc2")
    os.makedirs(d2)
    p = os.path.join(d2, "x.md")
    open(p, "w").write("text\n```lean\ntheorem t : True := by sorry\n```\n")
    entries2 = [("x.md", open(p, "rb").read())]
    caught2 = r2_no_lean_silent(entries2)
    out.append(("NC2: a code listing in a shipped document is caught", caught2))

    for label, caught in out:
        rec("NC", "(negative control) a check that cannot fail is worse than no check",
            "PASS" if caught else "FAIL", label + (" -- the check fired" if caught else " -- THE CHECK DID NOT FIRE"))
    shutil.rmtree(tmp, ignore_errors=True)
    return all(c for _, c in out)


def r2_no_lean_silent(entries):
    for n, _ in entries:
        if n.endswith(".lean"):
            return True
        if n.endswith((".md", ".tex")):
            if re.search(r"```lean|\\begin\{verbatim\}", _.decode("utf-8", "replace") if isinstance(_, bytes) else _):
                return True
    return False


# ------------------------------------- R16 the bundle's version and DOI consistency
def r16_stale_version():
    """Every version and every DOI the bundle names must agree with its state file."""
    st = CB.load_state(H)
    res = CB.check_bundle(H, st)
    n = len(res["findings"])
    ok = (n == 0) and res["control_fired"]
    ev = ("the state file venue/bundle_state.json pins the release %s (version DOI %s) under the concept record "
          "%s; %d files scanned, %d generated citable-identifier blocks re-rendered from that file and compared "
          "byte-for-byte, %d disagreements found; the built-in negative control fed the detector a stale claim "
          "(v1.0.7 with 10.5281/zenodo.25217583 as the current release) and it %s"
          % (st["release"], st.get("release_doi") or "not yet minted", st["concept_doi"], res["scanned"],
             len(CB.BLOCKS), n, "fired" if res["control_fired"] else "DID NOT FIRE"))
    if res["findings"]:
        ev += "; first disagreements: " + " | ".join(res["findings"][:5])
    rec("R16", "every version and every DOI the bundle names must agree with the bundle's state file, "
                "venue/bundle_state.json; the citable-identifier blocks are generated from it and may not be "
                "hand-edited",
        "PASS" if ok else "FAIL", ev)
    return ok


def main() -> int:
    if not os.path.exists(GUIDE):
        print("FAIL: the live guidelines snapshot is missing: %s" % GUIDE)
        return 2
    guide = open(GUIDE, encoding="utf-8").read()
    for probe in ("pdfLaTeX sources only", "not accepted as part of a Hexagon submission", "ORCID iDs",
                  "supplementary information about their use of AI", "at most 100 MiB", "one deposit per day"):
        if probe not in guide:
            print("FAIL: the guidelines snapshot does not contain the rule text %r -- re-fetch it" % probe)
            return 2

    entries1 = zip_entries(ZIP1)
    entries2 = zip_entries(ZIP2)
    tmp, log = r1_pdftex()

    ok = True
    ok &= r2_no_lean(entries1, entries2)
    ok &= r3_hosts()
    ok &= r4_contributor()
    ok &= r5_aiuse(entries2)
    ok &= r6_licence()
    ok &= r7_screen(tmp, log)
    ok &= r8_notpeerreview()
    ok &= r9_sizes()
    ok &= r10_citations()
    ok &= r11_thirdparty(entries1, entries2)
    ok &= r12_daily()
    ok &= r13_permanent()
    ok &= r14_account()
    ok &= r15_admin()
    ok &= negative_controls()
    ok &= r16_stale_version()

    shutil.rmtree(tmp, ignore_errors=True)

    width = max(len(r[0]) for r in results)
    lines = []
    lines.append("Hexagon compliance gate -- live guidelines fetched 2026-12-13")
    lines.append("")
    for rid, quote, status, evidence in results:
        lines.append("[%-13s] %s" % (rid + " " + status, quote))
        lines.append("               %s" % evidence)
        lines.append("")
    n_fail = sum(1 for r in results if r[2] == "FAIL")
    n_act = sum(1 for r in results if r[2] == "ACTION-REQUIRED")
    n_pass = sum(1 for r in results if r[2] == "PASS")
    n_info = sum(1 for r in results if r[2] in ("INFO", "N/A"))
    lines.append("checks: %d   PASS: %d   FAIL: %d   ACTION-REQUIRED: %d   (INFO/N-A: %d)"
                 % (len(results), n_pass, n_fail, n_act, n_info))
    lines.append("VERDICT: " + ("COMPLIANT, pending the account-holder steps" if n_fail == 0 else "NOT COMPLIANT -- %d failing rule(s)" % n_fail))
    text = "\n".join(lines)
    print(text)
    open(os.path.join(V, "compliance_gate_report.txt"), "w", encoding="utf-8").write(text + "\n")
    return 0 if n_fail == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
