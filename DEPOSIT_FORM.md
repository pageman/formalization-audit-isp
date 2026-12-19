# Hexagon submission packet — field-by-field

Everything the venue's deposit form asks for, with the values we would submit. Compiled artefacts are in this
directory; the PDF is `method_paper.pdf` (32 pages, pdfLaTeX, exit 0, zero errors, 0 undefined references,
0 overfull boxes) and is the document itself.

## 1. Form fields

| field | value |
|---|---|
| **Title** | *Auditing AI-generated Lean 4 formalizations: a layered method, applied to two claimed counterexamples to the invariant subspace problem* (superseded values are kept in `DEPOSIT_FRONT_MATTER.md` §1) |
| **Abstract** | the abstract of `method_paper.tex`, rendered as plain text (369 words; a 355-word condensation and a 225-word fallback are in `DEPOSIT_FRONT_MATTER.md`) |
| **Subject classification** | primary `math.FA` (functional analysis, operator theory); secondary `cs.LO` (formal verification), `math.LO` |
| **Keywords** | formalization audit; Lean 4; AI-generated mathematics; verification methodology; concordance checking; Lamport conversion; invariant subspace problem; operator theory |
| **Contributors** | **Paul Pajo** — sole author, *Independent Researcher*, ORCID `0000-0002-0044-3114`,
  `paulamerigo.pajojr@benilde.edu.ph`. One human contributor, ORCID-linked; *AI systems cannot be contributors* |
| **Hexagon account** | `pageman`. The venue takes the ORCID from the ORCID sign-in, so the account must be
  linked to `0000-0002-0044-3114` — the same iD the paper prints |
| **Licence** | CC BY-SA 4.0 for this deposit: the venue's licence list offers no non-commercial share-alike option, so the deposit keeps CC BY-SA 4.0. The citable bundle published at Zenodo carries CC BY-NC-SA 4.0 for our own material; the audited artefact and any fragment of it we vendor keep Apache-2.0 with their `NOTICE` intact |
| **TeX source** | `method_paper.tex` — the two-artefact method paper (32 pages, pdfLaTeX, 0 errors, 0 undefined references, 0 overfull boxes); no `.sty`, no `.aux`, no `.log` and no `.pdf` in the upload |
| **Author comments** | the block below, which is what was deposited |
| **Disclosure labels** | "Primarily AI-generated text" + "Human understanding: some parts" — the first version of this deposit carried "all parts"; the revision changes the label |

### Author comments (the block for the revision, 1993 characters; the venue caps the field at 2,000)

The venue's own deposits put DOIs, repository links and a manuscript-to-proof map in this field; ours:

```
Citable identifier and bundle: https://doi.org/10.5281/zenodo.25176952 (concept DOI; the bundle version carrying this PDF is identified by its SHA-256). PDF deposited here: SHA-256 7176ab70c56381d065e21cf0848d96aceab1eade5548056ee6ed533e96603f0e. The earlier bundle version 10.5281/zenodo.25243355 carries the previous PDF (SHA-256 ada74372d2385a1ada07167f64f40d0be274668d246dda4b6a9f56751a18c617); they differ in one sentence: the human-understanding disclosure, all parts then, some parts now. Mirror (checkers, manifests, ledgers, logs, our Lean, the paper's source): https://github.com/pageman/formalization-audit-isp
Registry packages (our own propositions, not the audited theorem): pageman/isp-audit-palomar at 96aacc76a6d683534762c29065c3b1885152d540, pageman/isp-audit-construction at 9488ea75bd112817be5f36e969bd4654bfa392b2. Neither is a registry entry: the editorial reviews found blocking problems, such reviews are not registered, and we did not register them. The registry's own runs over both concluded success, no error, no warning: 49241657554 and 49435376773 of github.com/PalomarRegistry/PalomarSubmission. Third package under editorial review: pageman/isp-audit-construction-2 at c61a7c93f0e58d425188653ea16ead5ac0768d4c, run 49571709435 (success, no error, no warning); not a registry entry.
Proof-checking service copy (eleven block estimates, each proved in the service; Table 5 lists them): https://prove2.me/theorems/7a694edc-3d02-5b46-9a84-721f774d250b
Manuscript-to-proof map: every converted step is anchored to a declaration name and a file:line in the audited artefact, at commit 6bb031d7ecd6f25331359cd20e5d4333f389da9b (Anthropic's formalization) or 8412216e82c9f065ce9e0a5c9c1fd1cf2d9f6d03 (Mathur-Gupta's extension); the checker needs no proof assistant and runs six negative controls that must fire.
This deposit reports a method and two worked examples; it asserts nothing about the truth of either audited theorem; their priority belongs to their authors.```

### Supplementary material (the AI-use slot)

The venue allows supplementary information about the use of AI. Ours:

- the referee report on the audited artefact (the long-form assessment);
- the concordance manifest and the anchor checker;
- the kernel log of the re-derivation, including the first attempt and its two defects;
- the numeric scripts and the variant logs from the kernel-level protocol.

## 2. The two uploads

| upload | built file | contents | size (measured) |
|---|---|---|---|
| ZIP 1 — submission source (limit 100 MiB) | `venue/hexagon_upload_1_source.zip` | `method_paper.tex`, the deposit readme (`venue/README.md`) and the licence and attribution notice (`venue/NOTICE.md`) — and nothing else: the venue does not accept code such as Lean formalizations as part of a submission, so the checkers, manifests, cards and ledgers travel with the published bundle and are linked from the manuscript and from the readme | 0.03 MiB zipped, 0.10 MiB expanded |
| ZIP 2 — AI-usage supplementary | `venue/hexagon_upload_2_ai_use.zip` | the AI-use record (`venue/AI_USE.md`), the two referee reports with one Lean listing each replaced by prose, the session review, the two execution records and four logs | 0.09 MiB zipped, 0.24 MiB expanded |

Both are built by `venue/build_deposit.py`, which refuses to write an upload that contains a Lean file, a code
listing in a shipped document or a credential-shaped string, and which measures the limits before it exits.

**No Lean source is in either upload, and no code listing is in any document in them.** That is the venue's
rule, not a stylistic choice: *"Code such as Lean formalizations is not accepted as part of a Hexagon submission.
Contributors may instead link to formalizations in mathlib, Palomar, prove2.me, or Tau Ceti."* Inside the PDF
there are declaration *names* and `file:line` pointers and prose descriptions of the workflows — names and
pointers, not code — and the scripts travel as ancillary files, which is the venue's own deposit convention.

The formalization *links* in the Author comments point at the sanctioned hosts (Palomar, prove2.me); the GitHub
and Zenodo lines are the versioned archive and mirror of the bundle. Neither audited development is uploaded: both
are public and cited by commit.

## 3. The document, page by page

Read off the compiled PDF, with the heading pages extracted from the document itself:

| page | content |
|---|---|
| 1 | §1 Why audit machine-checked mathematics generated by AI |
| 2 | §2 The method; §2.1 Four layers, kept apart; §2.2 A control-first variant protocol |
| 3 | §2.3 A concordance checker for a proof written in prose |
| 4 | §2.4 A Lamport-style conversion; §2.5 A ledger of falsification probes |
| 5 | §2.6 A differential-testing harness; §3 The worked examples: two artefacts; §3.1 Artefact B: the same claim, generalized |
| 6 | §3.2 What was converted, and what it cost; §3.3 The environment, and what the kernel said about it |
| 7 | §3.4 The artefact's own deviations file; §4 The block estimates as propositions and lemmas; §4.1 Notation |
| 8 | the text continues |
| 9 | the text continues |
| 10 | the text continues |
| 11 | §4.8 What these eleven propositions establish, and what they do not |
| 12 | §5 The ten audit propositions |
| 13 | the text continues |
| 14 | §5.4 What these ten propositions establish, and what they do not |
| 15 | §6 The audited construction, modelled, and four groups of consequences |
| 16 | the text continues |
| 17 | the text continues |
| 18 | the text continues |
| 19 | §7 What the method found; §7.1 The operator is not the one the manuscript describes; §7.2 A statement weaker than the proof that uses it |
| 20 | §7.3 Two claims of the manuscript's own formalization section that fail their own test; §7.4 Machinery the manuscript describes and the code does not build; §7.5 What the kernel certified, and what it refused; §7.6 Two attacks that failed |
| 21 | §7.7 Numeric results; §7.8 What the comparison adds |
| 22 | §7.9 What the census adds; §7.10 The tally; §8 What the method could not decide |
| 23 | §8.2 Artefact B: what the comparison has not decided |
| 24 | §9 Reproducibility |
| 25 | the text continues |
| 26 | the text continues |
| 27 | §10 Disclosure, limitations, and references |
| 28 | **Table 5**, The public records, and what each one certifies. |
| 29 | §10.3 Related work, and what is new here |
| 30 | the references begin |
| 31 | the references continue |
| 32 | the references continue |

## 4. What is filled, and what cannot be

Every link slot now carries something that exists. One thing cannot exist, and that is the registry permalink.

<!-- CITABLE-BLOCK deposit_form_zenodo BEGIN -->
1. **The Zenodo DOI --- filled (2026-12-15).** The bundle is published: the concept record is
   `10.5281/zenodo.25176952` (https://doi.org/10.5281/zenodo.25176952), and this tree is version `v1.0.11` --- the release
   prepared for the next deposit under that concept record, whose version DOI Zenodo mints when the
   deposit is published. The latest published version is `v1.0.10`, version DOI
   `10.5281/zenodo.25245650` (https://doi.org/10.5281/zenodo.25245650), record at
   https://zenodo.org/records/25245650; it was uploaded directly through Zenodo's REST API
   rather than through the GitHub-integration route: the record carries the paper's PDF as its
   preview, the TeX source, the two Hexagon upload archives exactly as deposited, and the bundle tree
   as one archive; licence CC BY-NC-SA 4.0 for our own material, creator the ORCID-linked human, and
   the mirror and the two audited commits recorded as related identifiers. The manuscript deposited
   with the venue's revision has SHA-256
   `7176ab70c56381d065e21cf0848d96aceab1eade5548056ee6ed533e96603f0e`; the earlier PDF,
   byte-identical in `v1.0.9`, `v1.0.8` and `v1.0.7`, has SHA-256
   `ada74372d2385a1ada07167f64f40d0be274668d246dda4b6a9f56751a18c617`. The earlier versions
   stay public with their own DOIs: `10.5281/zenodo.25176953` (`v1.0.0`, before the public-record layer was added), `10.5281/zenodo.25197684` (`v1.0.1`, which carries the link layer, but whose bundled integrity baseline was one edit behind two of its own files), `10.5281/zenodo.25198446` (`v1.0.2`, whose manuscript PDF is byte-identical to the one in v1.0.3), `10.5281/zenodo.25208043` (`v1.0.3`, whose manuscript carried the by-name card addresses), `10.5281/zenodo.25210364` (`v1.0.4`, which corrected them to the identifiers the platform serves), `10.5281/zenodo.25211435` (`v1.0.5`, which added the eleven block estimates as propositions and lemmas), `10.5281/zenodo.25213525` (`v1.0.6`, which added the ten audit propositions as a second section), `10.5281/zenodo.25217583` (`v1.0.7`, the manuscript with a third section added --- the audited construction modelled, and the seventeen consequences it yields; the manuscript's PDF and source are the ones deposited at the venue), `10.5281/zenodo.25225409` (`v1.0.8`, which differs from v1.0.7 only in the bundle's own documents: they recorded the second registry package as awaiting its editorial review after that review had already arrived and rejected it), `10.5281/zenodo.25243355` (`v1.0.9`, whose manuscript PDF is byte-identical to the one in v1.0.7; the record's isVersionOf identifier names the v1.0.8 tree) and `10.5281/zenodo.25245650` (`v1.0.10`, the first version whose manuscript PDF differs from the earlier ones: the human-understanding disclosure reads *some parts*, and the bundle carries CC BY-NC-SA 4.0 for our own material).
<!-- CITABLE-BLOCK deposit_form_zenodo END -->




**Revised (2026-12-16).** The bundle version that carries the PDF deposited with the revision
is identified by that PDF's SHA-256, `7176ab70c56381d065e21cf0848d96aceab1eade5548056ee6ed533e96603f0e`.
It is published under **CC BY-NC-SA 4.0** for our own material, while the 15 December version
`10.5281/zenodo.25243355` stays published under CC BY-SA 4.0 with the previous PDF
(`ada74372d2385a1ada07167f64f40d0be274668d246dda4b6a9f56751a18c617`); the deposit itself remains
CC BY-SA 4.0, because the venue's licence list has no non-commercial share-alike option.
2. **The public mirror — filled.** `https://github.com/pageman/formalization-audit-isp`, public, carrying the
   bundle, our own Lean, the prove2.me payload and the platform record.
3. **The Palomar slot — filled with what exists, and there is no permalink.** The registry's own verification run
   over our package is public (run `49241657554`, conclusion `success`) and the package is public at its submitted
   commit; but the registry's editorial review identified blocking problems, the registry does not register such
   a review, and there is no route of appeal, so **no registry entry, permalink or badge exists**, and the deposit
   cites the run instead. The paper says so in §9 and in Table 5.
   The registry`s own comment on that package --- that the compared declarations do not establish a
   consequence for the audited construction substantial enough for a research note --- is answered by a
   second package, which models the audited construction itself and draws seventeen consequences from its
   hypotheses, in four groups (paper §6). That package is public at
   `https://github.com/pageman/isp-audit-construction` at the commit
   `9488ea75bd112817be5f36e969bd4654bfa392b2`, and it was submitted to the registry on 15 December 2026
   (submission `jlqe28bfvio4`); the registry's own verification run over that commit is public (run
   `49435376773`, conclusion `success`). Its editorial review arrived the same day, at 04:59:19Z, and
   **rejected it on research-interest grounds** --- the checked estimates leave the construction-specific
   questions open, and each of the review's four comments names what a stronger package would have to
   derive rather than assume. The registry does not register a review that identifies blocking problems,
   and we have not registered it, so there is no permalink to cite. The first package is left exactly as
   the registry judged it.
4. **The prove2.me slot — filled.** Eleven theorem pages, each carrying the platform's status `Proved`, verified at
   the platform's API rather than by their page status (that site returns HTTP 200 for every URL, including slugs
   that cannot exist). The mission that will group them is a Draft proposal and needs one human click.

Nothing here blocks the deposit: the venue says contributors *may* link to formalizations. If the Palomar package
is strengthened and resubmitted, a later version of the deposit can carry the permalink this one does not.

---

## 6. What changed since this packet was written (2026-12-12)

**The scope of the deposit changed.** The first deposit is now a **methodology paper** — auditing
AI-generated Lean, with the ISP artefact as the worked example — rather than an audit *of* the ISP artefact.
The draft title, abstract, section map, acceptance criteria and the honest cost of the reframing are in
`DEPOSIT_METHODOLOGY_PLAN.md`. Everything else in this packet (the form fields, the two uploads, the venue's
no-Lean-source rule, the three empty link slots) is unchanged and still applies.

**The Lamport extent grew from §2 to §§2–3.** The §3 slice is now on disk:

| file | content | size |
|---|---|---|
| `HEXAGON/lamport_step.md` | the paper's §3 as Lamport-style numbered steps (43 steps), each with its justification class, its Lean witness and a **literal** paper quote | 31,043 B |
| `HEXAGON/concordance_manifest_v3.json` | the §2 pilot rows (unchanged) plus the 43 §3 rows — 74 rows in all | 43,510 B |
| `HEXAGON/_lamport_step_rows.py` | the single table both files are generated from, so document and manifest cannot drift | 25,336 B |
| `HEXAGON/_build_lamport_step.py` | the builder: extracts every paper quote mechanically from `paper.tex` and writes both artefacts | 14,549 B |

The hardened checker (`cards/concordance_cards_check.py`) passes on the v3 manifest: **74 rows, 74 exact
anchors, 0 weak, 0 failed, 0 vacuous paper references, all six negative controls DETECTED, and 74 of 74 rows
load-bearing in the subset sweep.** The §2 pilot's rows are untouched; the v2 manifest is kept as the record of
the earlier state.

**A defect in the pilot's own re-check was found and fixed.** `lamport_recheck.sh` ends with an axiom probe
that imports `Blocks_lamport`, but the mirror file lives in the build tree as `Minimal/Blocks_lamport`; the
probe therefore exited 1 (`AXIOM_EXIT=1` in `lamport_recheck.log`) for a *path* reason, not a mathematical
one. The §3 probe (`_axiom_probe_s3.lean`) uses the correct module path and audits every declaration cited as
a witness by the §3 slice.

**The disproof-target ledger is now part of the bundle.** `HEXAGON/DISPROOF_TARGETS.md` (20 probes over the
paper's §§1, 3, 5, 6) and `HEXAGON/DISPROOF_TARGETS_execution.md` are the method's worked output on a second
axis — falsification probes rather than concordance — and the three kernel-checked cards
(`cards/Card_D1_1.lean`, `Card_D3_1.lean`, `Card_D5_1.lean`) and the §6 scanner (`cards/disproof_d6_scan.py`)
are its instruments. They belong in ZIP 1 (the method's evidence) and in the appendix.

**Still empty by necessity.** The three link slots (Zenodo DOI, Palomar permalink, prove2.me entry) and the
**timing decision** — when to spend the venue's one-deposit-per-UTC-day allowance relative to the artefact's
own pending Hexagon announcement.

---

## 7. The manuscript body (2026-12-12)

**The deposit now has a body.** `HEXAGON/method_paper.tex` is the ten-section method paper described in
`DEPOSIT_METHODOLOGY_PLAN.md` §3, and `HEXAGON/method_paper.pdf` is its compiled form: 32 pages, pdfLaTeX,
0 errors, 0 warnings, 0 overfull boxes. It carries the front matter of `DEPOSIT_FRONT_MATTER.md` (the same
the same abstract, the same title), five tables, and a 37-entry bibliography.

**The transport problem is solved.** The manuscript body could not previously be written to disk because every
attempt to move it through a JavaScript template literal failed with *malformed escape sequence in string
literal* — LaTeX commands beginning `\u` or `\x` are invalid JavaScript escapes. The body was written as five
line-arrays with every backslash doubled, then concatenated. `HEXAGON/METHOD_PAPER_execution.md` records the
fix, the re-verified numbers, and the two defects the writing uncovered.

**Two defects in the bundle were found and fixed while writing.** The ledger has **20** probes, not the 19 that
four documents claimed, and **five** probes are KILLED, not the six its prose claimed; the manuscript's tally is
machine-derived from the ledger's own table. See `METHOD_PAPER_execution.md` §5.

**The contributor fields are filled** (2026-12-14): *Paul Pajo*, Independent Researcher, ORCID
`0000-0002-0044-3114`, `paulamerigo.pajojr@benilde.edu.ph` — four macros at the top of `method_paper.tex`, so
the byline, the address block and the PDF metadata carry the same values. The Hexagon account is `pageman` and
must be signed in with that ORCID.

---

## 8. The literature check of 2026-12-13 (new)

**The announcement we were waiting for has happened.** Anthropic's paper is deposited at the venue as
**`2612.00240v1`** (2 December 2026, verified live at `hexagonmath.org/abs/2612.00240v1`); the artefact's README
placeholder was simply never updated. The timing constraint recorded in §7 is therefore void, and the
one-deposit-per-UTC-day slot is free.

**The methodological thesis is no longer novel.** Seven 2026 papers make the same point — KAPPA
(arXiv:2610.35596), PhotoLean (arXiv:2609.32251), CausalForge (arXiv:2607.22511), the Dong–Yang note
(arXiv:2609.10579), the benchmarking-faults paper (arXiv:2606.29493), the ICML auditable-harness paper, and Diffo
(arXiv:2612.15219). The manuscript has been corrected: §10.3 (*Related work, and what is new here*) states what is
prior and narrows our claim to the instrument.

**The audited artefact has already been audited at the kernel level.** `audit-isp-hilbert` (Go Check Yourself,
6 December 2026) rebuilt it clean-room and re-checked it with three independently written kernels, censused 55,855
reachable constants, unfolded every binder, and ran its own negative controls — while explicitly *not* reviewing
the manuscript. Our layer-1 result is weaker than that audit's; at layers 2 and 3 there is no overlap.

**A second, competing audit sits on the artefact's own issue tracker.** Issue #75 (4 December 2026) posts a
line-by-line mathematical audit of §§2–6 and reports the argument *airtight*; our reading of the limit step differs,
and the difference is the one the artefact's own `DEVIATIONS.md` records.

**Our own statement-level observation is on that tracker too.** On 13 December 2026 we opened
`anthropics/formal-math` issue #80: that the formalized Step Lemma's conclusion does not expose the bound
`2 * q ≤ d` that the artefact's own Reach lemma requires as an explicit hypothesis. It is a statement/interface
observation, not a mathematical one — no claim about the truth of the theorem, and the artefact's priority is
unaffected. The body cites the checkable record (our mirror at a pinned commit) and the #75 cross-reference.

**A second claimed counterexample now exists**, with a Lean development pinned to our toolchain:
Mathur–Gupta, arXiv:2612.12033 (7 December 2026), `github.com/DaidipyaMathur/ISP-LP`, all reflexive $L^p$,
$1<p<\infty$.

**The priority case of 7–12 December 2026 (added later the same day).** Alpöge announced a set of
number-theoretic results on 7 December with the Lean *statements* only; OpenAI published manuscripts and Lean
proofs covering overlapping ground on 12 December, naming the earlier announcement in the repository's release
history; two groups outside OpenAI independently re-checked those proofs within hours. We downloaded Alpöge's
archive and scanned it ourselves: 41 files, 7,424 lines, 41 theorems, 41 `sorry`s (one per file), no axioms and
no proof content — a machine-checkable table of contents. **This fixes the standard our own priority hygiene is
written against: priority attaches to the checkable record.** Full record with primary sources:
`HEXAGON/PRIORITY_EPISODE.md`; our own scan output: `HEXAGON/alpoge_statements_scan.log`.

**Full evidence, with URLs and dates, in `HEXAGON/PRIOR_ART.md`.** Two scope decisions follow from it: what the
deposit becomes, and whether the one clearly original finding — that the reach lemma's Lean statement is weaker
than the paper's proof requires — is reported to the artefact's issue tracker.

**The second decision was taken and executed on 2026-12-13: the finding was reported to the artefact's own
tracker as [anthropics/formal-math issue #80](https://github.com/anthropics/formal-math/issues/80)** — under our
names, with no priority claim, with the #75 cross-reference in the text, and with the comparative `ISP-LP` point.
The posted body is byte-identical to `HEXAGON/ISSUE_D3_1_body_posted.md`.

---

## 9. The comparative rewrite (2026-12-13)

**The deposit's scope changed again, and the manuscript with it.** Following the literature check (§8), the
contributor chose the comparative shape: one instrument, two artefacts. `method_paper.tex` is now **32 pages**
(pdfLaTeX, 0 errors, 0 undefined references, 0 overfull boxes) and carries:

* a new title and a new abstract (295 words in the front matter, 197-word fallback), both naming the two
  artefacts and disclaiming the truth of both theorems;
* **§3.2** — artefact B: Mathur–Gupta, arXiv:2612.12033 (7 December 2026), `DaidipyaMathur/ISP-LP`,
  with the lineage stated: same copyright head, same project name, same module names, same Lean and library
  pins, and the paper's own scope remark naming what it adapts and what it adds;
* **§4.9 'What the comparison adds'** — the three comparative findings: **C1** a statement gap
  *inherited* from the first artefact rather than fixed; **C2** the same 'no sorry' wording gap in both
  artefacts, by two teams, one code path; **C3** a gap that has *migrated* from the code into the paper (the Lean
  statement asserts quasinilpotency; the paper's Theorem 1.1 does not);
* **§5.8** — what the comparison has not decided for artefact B (rewritten on 2026-12-13: the second
  artefact now has its own ledger and its own census; what remains open is of the interface kind, not the
  mathematical kind);
* **§6** — the second artefact's commands, the second manifest, and the claim scanner;
* Table 3 extended to both artefacts (87 checked rows in all).

**New artefacts in the bundle.**

| file | content |
|---|---|
| `HEXAGON/COMPARATIVE_AUDIT.md` | the comparative record: lineage, the instrument run on B, findings C1–C3, and what remains open |
| `HEXAGON/concordance_manifest_lp.json` | artefact B's manifest — 13 rows, every quotation extracted mechanically from the paper's LaTeX source by `_build_lp_manifest.py`, every anchor verified against the development |
| `HEXAGON/_build_lp_manifest.py` | the builder; a marker that is absent or ambiguous aborts the build |
| `HEXAGON/cards/comparative_claims_scan.py` | the claim scanner, one code path over both roots, ending with a planted-file control that must fire |
| `HEXAGON/ISSUE_D3_1_draft.md` | the GitHub issue for artefact A and its posting record — **posted 13 December 2026 as [anthropics/formal-math#80](https://github.com/anthropics/formal-math/issues/80)**, body byte-identical to `ISSUE_D3_1_body_posted.md` |
| `HEXAGON/PRIOR_ART.md` | the prior-art and competitive-landscape record with URLs and dates |

**Verified on 2026-12-13.** Concordance checker on artefact B: 13 rows, 13 exact anchors, 13 verified
quotations, 0 vacuous, all six negative controls DETECTED, 13 of 13 rows load-bearing — *CONCORDANCE HOLDS*.
Claim scanner: artefact A 16 files / 13 in the import closure, artefact B 18 / 14; in both, `sorry` is absent
from the import closure and present in the repository's challenge file; 0 axiom or opaque declarations in
either; the planted-file control DETECTED. The bundle's integrity baseline: **113 files, all verifying**.


---

## 10. The second artefact's ledger and census (2026-12-13)

**The two gaps the literature check left open are now closed.** Artefact B now has its own ledger of
falsification probes and its own per-item census, and both ship with the deposit.

**`HEXAGON/DISPROOF_TARGETS_B.md`** — nine probes (D7.1–D7.9) against the second paper, with their
outcomes. No probe produced a DISPROVED. The outcomes:

| # | probe | outcome |
|---|---|---|
| D7.1 | Does `lemma2` license the proof of Reach? | **OPEN** — inherited from A's D3.1 |
| D7.2 | Does Theorem 1.1 assert what `Statement.OnLp` asserts? | **PARTLY REFUTED** — the Lean statement is *stronger* |
| D7.3 | Is the Lean tower the paper's tower? | **OPEN** — the Lean `τ_{n+1}` has a third term the paper's does not |
| D7.4 | "without `sorry`" — which scope? | **PARTLY REFUTED** — true of the import closure, false of the repository |
| D7.5 | "solely the standard axioms" | **CLOSED** (clean) — all eight audited theorems depend on exactly the three standard axioms |
| D7.6 | Is every numbered item of the paper formalised? | **CLOSED** — all of them are |
| D7.7 | Does the deviations file describe *this* paper? | **PARTLY REFUTED** (minor) |
| D7.8 | Does B claim an external checker? | **NOT APPLICABLE** — it claims none |
| D7.9 | Is `μ` constructive? | **CLOSED** — `Classical.choice`, as the paper says |

**Two findings are new with respect to the earlier comparative record.**

* **C4 — the mechanism behind C3.** The paper's recursive step (`main__1_.tex`:297) takes a minimum of
  *two* bounds for `τ_{n+1}`; the formalisation (`Minimal/Construction.lean`:123–126) takes a minimum of
  *three*, the third being a quasinilpotency decay that is carried as a field of the construction
  (`Tower.τ_quasinilp`, `Minimal/Tower.lean`:133) and is exactly what the proof of quasinilpotency consumes
  (`Minimal/Limit.lean`:520 → `:536`). The formalised tower is therefore a sub-family of the paper's
  admissible towers, and the paper's own recursion does not deliver a quasinilpotent operator — which is
  what the paper's Remark 9.2 says and what the artefact's statement asserts. The artefact discloses the
  third term in `DEVIATIONS.md` §2; the paper was not updated to match.
* **D7.6 — the census.** Every theorem, lemma, proposition and definition of the second paper, and every
  one of its seven numbered equations, has a formalised counterpart at an exact line. The only two items
  without one are Remark 9.1 and Remark 9.3, which are informal remarks that make no claim. This is the
  **opposite** of artefact A, where four manuscript items had no Lean counterpart (A's D6.6). Under the same
  instrument, the derivative artefact is *more* complete in coverage and *equally* defective in interface
  shape.

**The manuscript was updated accordingly**: a new **§4.10** ("What the census adds"), a new **C4**
paragraph in §4.9, a rewritten **§5.8**, two rewritten coverage bullets in §7, and the second artefact's
kernel-audit procedure in §6. `method_paper.tex` is now **32 pages** (pdfLaTeX, 0 errors, 0 undefined
references, 0 overfull boxes).

**New files in the bundle:** `PRIORITY_EPISODE.md` (the 7–12 December priority case, measured) and
`alpoge_statements_scan.log` (our own scan of the announcement archive), `DISPROOF_TARGETS_B.md` (the second
ledger), `LINK_CHECKLIST.md` (the
account-holder steps, step by step), `ISSUE_D3_1_body.md` (the text of the issue, posted 13 December 2026 as `anthropics/formal-math#80`; the posted text is `ISSUE_D3_1_body_posted.md`),
`_stage_lp_deps.sh` (reuses the
first artefact's prebuilt dependency oleans, since both pin the same library revision),
`_lp_serial_elab.sh` (the serial elaboration and axiom probe for the second artefact),
`_build_lp_serial.sh` (the lake-level variant), and `lp_serial_build.log` / `build_lp2.log` /
`axiom_audit_lp2.log`.
---

## 11. The compliance pass of 2026-12-13 (new)

**The venue's rules were re-read live, and the deposit was audited against them rule by rule.** The
guidelines page `/about` was fetched on 2026-12-13 (the site's home page was returning HTTP 500 that day)
and the text was kept verbatim in `venue/hexagon_guidelines_live.txt`. The full audit is
`HEXAGON_COMPLIANCE_AUDIT.md`; the machine check is `venue/compliance_gate.py` and its report is
`venue/compliance_gate_report.txt`.

**Fourteen gaps were closed.** The ones that touched the artefacts of the deposit:

1. **No Lean source, and no code listing anywhere.** The paper's three verbatim shell listings became prose
   that names each script and says what it reports, with the exact invocations left to the bundle's
   `README.md`; the two referee reports are uploaded as copies with one Lean listing each replaced by prose;
   the τ′ definition left the second artefact's ledger; three Lean snippets left the priority record; two
   shell listings left the execution record. The uploads now carry 0 Lean files and 0 code listings across
   13 shipped files.
2. **The uploads exist and are measured.** `venue/hexagon_upload_1_source.zip` (3 entries, 0.03 MiB zipped,
   0.10 MiB expanded) and `venue/hexagon_upload_2_ai_use.zip` (10 entries, 0.09 / 0.24 MiB) are built by
   `venue/build_deposit.py`, which refuses to write an upload containing a Lean file, a code listing in a
   document or a credential-shaped string. A clean-room build of the uploaded source compiles with pdfLaTeX:
   exit 0, no errors.
3. **Five uncited bibliography entries.** `AnthropicArtefact`, `Lamport`, `Lean`, `Mathlib` and `Palomar` were
   listed but never cited in the text; all five are now cited where the text discusses them. Six further entries were added for the public records (`AuditMirror`, `ZenodoBundle`, `PalomarPackage`, `PalomarRun`, `Prove2Me`, `Issue80`), so all 35 entries
   are cited. Two further entries were added for the second package and its verification run
   (`ConstructionPackage`, `ConstructionRun`), so all 37 entries are cited. The venue's rule — *"as long as appropriate sources are cited"* — is now satisfied visibly.
4. **Three stale venue statements corrected.** The packet claimed the venue "does not perform peer review" and
   that AI-disclosure labels are *required*; the live page says neither, so both claims are dropped and the
   live sentence about acceptance replacing them. The "PDF ≤ 100 MiB" limit, which the live page does not
   state, is replaced by the limit it does state and the deposit's PDF is not uploaded at all.
5. **The contributor fields are now four macros** at the top of `method_paper.tex`, so one edit sets the name,
   affiliation, ORCID and e-mail in the address block and in the PDF metadata together. The gate reports this
   as the one remaining ACTION-REQUIRED item.
6. **The checkers are path-portable.** Each shipped checker now reads its roots from the environment
   (`HEXAGON_ARTEFACT_ROOT`, `HEXAGON_PAPER`, `HEXAGON_ARTEFACT_B_ROOT`, `HEXAGON_PAPER_B`,
   `HEXAGON_MATHLIB_ROOT`, `HEXAGON_DECL_INDEX`, `HEXAGON_MANIFEST`, `HEXAGON_TOOLCHAIN_DIR`), so a reader can
   run them against their own checkouts. Verified by re-running both concordance manifests and the claim
   scanner against relocated copies of the two artefacts: the verdicts are unchanged (74 rows and 13 rows, all
   six negative controls detected in each, the planted-file control detected) and the concordance verdict is
   still that concordance holds.

**The only rule that cannot be closed by us** is the contributor's ORCID-linked identity: the venue links
contributors through ORCID iDs and forbids AI systems as contributors.

---

## 10. Registry and platform state (2026-12-14)

* **Palomar.** A dedicated public repository, `pageman/isp-audit-palomar`, now holds the
  Challenge/Solution pair, the Comparator configuration, the `formalization.yaml` metadata, the pinned
  project files and the licences. The Challenge imports Mathlib only, because the registry's verifier
  refuses any project-local source in the Challenge's transitive import closure
  (`challenge.untrusted_imports`); the ten audit propositions that name the audited artifact's own
  definitions therefore stay in this bundle, and the repository's README names them as excluded. The
  mechanical preflight has **not** been run: the workflow file could not be pushed by the connector App
  (it cannot write `.github/workflows/`), and it needs a token with the `workflow` scope or a browser
  paste. Nothing has been submitted to the registry, and no registration exists.
* **prove2.me.** No mission exists, so there is no prove2.me URL to cite here. The only
  self-contained, already-proved unit is `Blocks_lamport.lean` (11 declarations, no `sorry`,
  `import Mathlib` only); the intended mission name is `ISP_Audit_Section2`. Creating it needs a
  prove2.me account and an API key, and the statements must be re-anchored to the platform's Mathlib
  revision.
* The dated state of everything else is in `STATUS.md`.
