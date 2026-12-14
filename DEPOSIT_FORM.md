# Hexagon submission packet — field-by-field

Everything the venue's deposit form asks for, with the values we would submit. Compiled artefacts are in this
directory; the PDF is `method_paper.pdf` (16 pages, pdfLaTeX, exit 0, zero errors, 0 undefined references,
0 overfull boxes) and is the document itself.

## 1. Form fields

| field | value |
|---|---|
| **Title** | *Auditing AI-generated Lean 4 formalizations: a layered method, applied to two claimed counterexamples to the invariant subspace problem* (superseded values are kept in `DEPOSIT_FRONT_MATTER.md` §1) |
| **Abstract** | the abstract of `method_paper.tex`, verbatim (293 words; a 197-word fallback is in `DEPOSIT_FRONT_MATTER.md`) |
| **Subject classification** | primary `math.FA` (functional analysis, operator theory); secondary `cs.LO` (formal verification), `math.LO` |
| **Keywords** | formalization audit; Lean 4; AI-generated mathematics; verification methodology; concordance checking; Lamport conversion; invariant subspace problem; operator theory |
| **Contributors** | **Paul Pajo** — sole author, *Independent Researcher*, ORCID `0000-0002-0044-3114`,
  `paulamerigo.pajojr@benilde.edu.ph`. One human contributor, ORCID-linked; *AI systems cannot be contributors* |
| **Hexagon account** | `pageman`. The venue takes the ORCID from the ORCID sign-in, so the account must be
  linked to `0000-0002-0044-3114` — the same iD the paper prints |
| **Licence** | CC BY-SA 4.0 (our own material; the audited artefact and any fragment of it we vendor keep Apache-2.0 with their `NOTICE` intact) |
| **TeX source** | `method_paper.tex` — the two-artefact method paper (16 pages, pdfLaTeX, 0 errors, 0 undefined references, 0 overfull boxes); no `.sty`, no `.aux`, no `.log` and no `.pdf` in the upload |
| **Author comments** | the link block below |
| **Disclosure labels** | "Primarily AI-generated text" + "Human understanding: all parts" |

### Author comments (the link block)

The venue's own deposits put DOIs, repository links and a manuscript-to-proof map in this field; ours:

```
Verification bundle, mirror and citable identifier: 10.5281/zenodo.25176953   (https://doi.org/10.5281/zenodo.25176953)
Public mirror with the pinned commit (the bundle's archive: the checkers, the manifests, the ledgers, the
  logs, our own Lean, and the ported development the cards import):
  https://github.com/pageman/formalization-audit-isp @ f7e79f99c4ebd8bb3c9589c522440ce8e6b5d439
Registered formalization record (our own audit propositions, not the audited theorem):
  <PALOMAR-ENTRY-URL>   (https://palomar-registry.org/entry?id=PALOMAR-YYYY-MM-DD-NNNNNN&version=1)
  verification run: <RUN-URL>
Proof-checking service entry for the Lamport-style conversion of the paper's second section:
  https://prove2.me/missions/ISP_Audit_Section2

Manuscript-to-proof map (Table 1 of the PDF): every converted step is anchored to a declaration
name and a file:line in the audited artefact at commit <40-char SHA>; the anchors are verified by
the accompanying checker, which needs no proof assistant. The hardened checker requires the
cited line to *declare* the symbol, requires each paper reference to be a literal quote lying
inside the claimed section of paper.tex, runs six negative controls (each of which must fire)
and a subset sweep (every row load-bearing). The first pilot checker's paper test was vacuous —
it searched for bare digits — so its "82 checks, 0 failures" certified the anchors and citations
only; the corrected table and checker are the ones deposited.

This deposit is a verification note on a public artefact. It asserts nothing about the truth of
the audited theorem; the priority of that result belongs to its authors.
```

### Supplementary material (the AI-use slot)

The venue allows supplementary information about the use of AI. Ours:

- the referee report on the audited artefact (the long-form assessment);
- the concordance manifest and the anchor checker;
- the kernel log of the re-derivation, including the first attempt and its two defects;
- the numeric scripts and the variant logs from the kernel-level protocol.

## 2. The two uploads

| upload | built file | contents | size (measured) |
|---|---|---|---|
| ZIP 1 — submission source (limit 100 MiB) | `venue/hexagon_upload_1_source.zip` | `method_paper.tex`, the two concordance manifests, the five shipped checkers, the 21 card statements, the four ledgers (A's probes, B's probes, the comparative audit, the priority record), the prior-art survey, the declaration index, the two manifest builders and the two serial-elaboration scripts | 1.17 MiB zipped, 4.84 MiB expanded |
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
| 1 | title, byline (*Paul Pajo*), abstract; §1 why audit machine-checked mathematics generated by AI |
| 2 | §1 closes; §2 the method; §2.1 four layers, kept apart; §2.2 a control-first variant protocol |
| 3 | §2.2 closes; §2.3 a concordance checker for a proof written in prose. **Table 1**, the four layers |
| 4 | §2.4 a Lamport-style conversion; §2.5 a ledger of falsification probes. **Table 2**, the six negative controls |
| 5 | §2.5 closes; §2.6 a differential-testing harness; §3 the worked examples: two artefacts; §3.1 artefact B: the same claim, generalized |
| 6 | §3.1 closes; §3.2 what was converted, and what it cost; §3.3 the environment, and what the kernel said about it. **Table 3**, coverage of the converted slices |
| 7 | §3.3 closes; §3.4 the artefact's own deviations file; §4 what the method found; §4.1 the operator is not the one the manuscript describes; §4.2 a statement weaker than the proof that uses it |
| 8 | §4.3 two claims of the manuscript's own formalization section that fail their own test; §4.4 machinery the manuscript describes and the code does not build; §4.5 what the kernel certified, and what it refused; §4.6 two attacks that failed |
| 9 | §4.7 numeric results; §4.8 what the comparison adds |
| 10 | §4.9 what the census adds; §4.10 the tally; §5 what the method could not decide; §5.1 the mathematics itself (L4). **Table 4**, the ledger's twenty probes by outcome |
| 11 | §5.1 closes; §5.2 artefact B: what the comparison has not decided; §5.3 the external-kernel claim; §5.4 the operator, and the extensions the manuscript needs; §5.5 the gap between the statement and the proof is recorded, not closed; §5.6 the item-by-item table is incomplete |
| 12 | §5.7 the block-level split is discharged at the tower level; §5.8 two things nobody did for us |
| 13 | §6 reproducibility; §7.1 disclosure; §7.2 what the method does not do |
| 14 | §7.3 related work, and what is new here |
| 15 | §7.4 priority; the references begin |
| 16 | the references (29 entries) and the contributor address block |

## 4. What cannot be filled in yet

One slot was empty by necessity, not by oversight. It is now filled; the other is still open.

1. **The Palomar permalink** — registration ends with a human decision (`POST /register` only after the review has
   been shown to the account holder). Until then the deposit links the mirror and the map.
2. **The Zenodo DOI — filled (2026-12-14).** The bundle is published: version DOI `10.5281/zenodo.25176953`
   (https://doi.org/10.5281/zenodo.25176953), concept DOI `10.5281/zenodo.25176952`. It was uploaded directly through Zenodo's REST
   API rather than through the GitHub-integration route: the record carries the paper's PDF as its preview, the
   TeX source, the two Hexagon upload archives exactly as deposited, and the bundle tree as one archive; licence
   CC BY-SA 4.0, creator the ORCID-linked human, version `v1.0.0`, and the mirror and the two audited commits
   recorded as related identifiers.

The Palomar permalink can still be filled by depositing after registration, or the deposit can carry the mirror
and Zenodo links alone, as other deposits in the listing do.

## 5. Disposition of every artefact — what goes where, and when

| artefact | home | when |
|---|---|---|
| **the port probe** (log, ported `Statement.lean`, the recipe script) | the **audit bundle**: public GitHub mirror at a pinned commit, archived with a Zenodo DOI; and as ancillary files in Hexagon ZIP 1 | done 2026-12-05 — logs `01`–`04`, the ported `Statement.lean`, the recipe scripts and `PROBE_OUTCOME.md` (the ported statement compiles, exit status 0); it is *evidence for* §5 of the deposit, not a registry entry |
| `method_paper.tex` / `method_paper.pdf` | the Hexagon submission (ZIP 1 carries the TeX source; the PDF is what the record page serves) | now |
| `lamport_blocks.md`, `Blocks_lamport.lean` (public mirror only — a Lean file never enters an upload), `concordance_manifest_v2.json` (and the v1 pilot, kept as the record of what the weaker checker did), `cards/concordance_cards_check.py`, `cards/section6_manifest.json`, `cards/section6_concordance_check.py`, `concordance_report.txt`, `kernel_check.txt` | audit bundle + Hexagon ZIP 1 ancillary | now |
| the referee report, the numeric scripts, the variant logs | audit bundle + Hexagon ZIP 2 (AI-use supplementary) | now |
| the **ported Lean development** (Challenge/Solution with module headers, `formalization.yaml`, `comparator.json`) | **Palomar**, as a registry record — once it exists, is checked, and is registered by a human | after the port is finished and the scope rule is met (our own propositions as the registered result) |
| the Lamport decomposition (§§2–3 complete: `lamport_blocks.md` + `lamport_step.md`, `concordance_manifest_v2.json` + `concordance_manifest_v3.json`) | **prove2.me** (captain role), optionally | after the decomposition is final |
| the reusable core (blocks, coefficient estimates, the split operator) | **mathlib**, as a PR | a separate project |
| a library-building roadmap | **Tau Ceti** | not applicable to a verification study |

**Why the probe result is not a Palomar record.** Palomar registers *formal results*: a Challenge/Solution pair whose
proofs are machine-checked and compared. A port probe has no statement/proof pair of its own — its output is a log
and a recipe — and its subject is a diagnostic about somebody else's project. Registering it would be a category
error, and it would fail the registry's own test that the result have a plausible research audience. The probe's
correct home is the citable archive, where it serves as the evidence for the claim the deposit actually makes:
that the port is mechanically possible, with the exact recipe, on the exact toolchain the library pins.

**Why registration is deliberately last.** Registration is a permanent publication: the registry publishes the
snapshot, the metadata and the review, and the final step is an explicit human instruction after reading the
review. Zenodo is cheaper and reversible-ish (a new version rather than a new DOI), so the bundle goes there
first, with the GitHub release tag giving the pinned commit that a later thin-wrapper record can cite.

**We do not have to wait for the registry to deposit.** The venue gives every version of a deposit its own
permanent identifier, so the deposit can go in now carrying the mirror links and the map table, and a later
version can carry the registry permalink in the Author comments.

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

**The deposit now has a body.** `HEXAGON/method_paper.tex` is the seven-section method paper described in
`DEPOSIT_METHODOLOGY_PLAN.md` §3, and `HEXAGON/method_paper.pdf` is its compiled form: 16 pages, pdfLaTeX,
0 errors, 0 warnings, 0 overfull boxes. It carries the front matter of `DEPOSIT_FRONT_MATTER.md` (the same
244-word abstract, the same title), four tables, and a 13-entry bibliography.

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
(arXiv:2612.15219). The manuscript has been corrected: §7.4 (*Related work, and what is new here*) states what is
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
contributor chose the comparative shape: one instrument, two artefacts. `method_paper.tex` is now **16 pages**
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
either; the planted-file control DETECTED. The bundle's integrity baseline: **62 files, all verifying**.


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
kernel-audit procedure in §6. `method_paper.tex` is now **16 pages** (pdfLaTeX, 0 errors, 0 undefined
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
   52 shipped files.
2. **The uploads exist and are measured.** `venue/hexagon_upload_1_source.zip` (42 entries, 1.17 MiB zipped,
   4.84 MiB expanded) and `venue/hexagon_upload_2_ai_use.zip` (10 entries, 0.09 / 0.24 MiB) are built by
   `venue/build_deposit.py`, which refuses to write an upload containing a Lean file, a code listing in a
   document or a credential-shaped string. A clean-room build of the uploaded source compiles with pdfLaTeX:
   exit 0, no errors.
3. **Five uncited bibliography entries.** `AnthropicArtefact`, `Lamport`, `Lean`, `Mathlib` and `Palomar` were
   listed but never cited in the text; all five are now cited where the text discusses them, so all 29 entries
   are cited. The venue's rule — *"as long as appropriate sources are cited"* — is now satisfied visibly.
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
