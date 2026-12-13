# Prior art and competitive landscape (checked live, 2026-12-13)

*Why this file exists.* The deposit plan (`DEPOSIT_METHODOLOGY_PLAN.md`) was written on 2026-12-12 without a
check of what else had appeared in the field. A literature check on 2026-12-13 changes three things: the
announcement we were waiting for has already happened, the methodological thesis is not novel, and the field now
contains a second and a third AI-generated claimed counterexample in the same area. This file records the
evidence so that the manuscript's claims can be stated at the right strength.

---

## 1. The announcement has happened — the timing question is moot

| fact | evidence |
|---|---|
| Anthropic's paper is deposited at the venue | `https://hexagonmath.org/abs/2612.00240v1` — *A counterexample to the invariant subspace problem on ℓ²*, Anthropic, **2 December 2026** |
| the artefact's own issue tracker knows | `anthropics/formal-math` issue #75: *"base on Anthropic published a five-page preprint (hexagon:2612.00240v1) and a 3,640-line Lean 4 formalization"* |
| the PDF is served | `https://hexagonmath.org/pdf/2612.00240v1` |
| a related expository paper is there too | Badea's account is `hexagon:2612.00458v1` (cited by the GCY audit) |
| the artefact's README still says | *"[Hexagon](https://hexagonmath.org/) link to appear"* — the README was not updated; the deposit itself is live |
| the venue is active | the live listing shows deposits dated 13 December 2026 (ids `2612.01553v1`–`2612.01562v1`) |

**Consequence.** The priority-hygiene argument for waiting until after the authors' announcement is satisfied:
the announcement is dated 2 December 2026, eleven days before this check. The one-deposit-per-UTC-day slot can be
spent whenever. The watcher (`watch_authors_announcement.py`) watches the *README*, which is the wrong signal; it
should watch the venue's listing for the identifier, or be retired in favour of that check.

---

## 2. The audited artefact has already been audited at the kernel level

**Go Check Yourself, audit identifier `audit-isp-hilbert`, 6 December 2026**
(`https://gocheckyourself.org/open-problems/invariant-subspace/gcy-audit/`). What it did:

* clean-room rebuild from `.lean` sources alone in an isolated WSL2 directory, with an independent declarative
  `lakefile.toml`; 8,941 build jobs; upstream repository scripts deliberately not executed;
* **three independently written kernels**: Lean's C++ `leanchecker`, the Rust `nanoda_bin` (56,579 declarations),
  and Lean-in-Lean `lean4lean --fresh` (785,092 declarations);
* an axiom census over **55,855 reachable constants**, finding only `propext`, `Classical.choice`, `Quot.sound`,
  and no `sorryAx`, no upstream opaques, no `Lean.ofReduceBool`, no `Lean.trustCompiler`;
* binder unfolding, to confirm the statement is the separable complex Hilbert-space problem and not merely a
  Banach-space statement;
* **negative controls** of its own: removing `IsClosed` breaks the proof; and a separate pure-Mathlib proof that
  the stronger *no closedness* claim is **false**;
* SHA-256 digests of the commit and files, with a live errata re-check at `2026-12-06T06:38:16Z`.

**What it explicitly did not do:** `con-leche` and `con-ron` were not run locally; the manuscript was not
peer-reviewed; the claim was not extended to non-closed invariant subspaces.

**Overlap with our work.**

| our layer | their coverage | verdict |
|---|---|---|
| L1 formal derivability | three-kernel replay, axiom census, statement unfolding | **they are stronger**; we report a refusal to certify on the external checkers |
| L2 statement--paper fidelity | the statement is the Hilbert-space problem | partial overlap; they did not check the statement against the *paper's proof* |
| L3 route correspondence | not attempted (manuscript not reviewed) | **no overlap** |
| L4 mathematics | not peer-reviewed | no overlap |

**A second, competing audit.** A line-by-line mathematical audit of Sections 2–6 and `Statement.lean` has been
posted as an issue comment on the artefact's own repository (`anthropics/formal-math` issue #75, opened 4 December
2026, file `STarAGIISPAuditandRenewal.pdf`). It concludes that *"the paper's core argument (Blocks, Multipliers,
Reach, Split, Fibers, Splitting, Limit) is mathematically airtight"* and adds three claimed renewals, including a
Newton-sum lower bound. **This conflicts with our reading of the limit step.** We do not treat the disagreement as
settled: the difference is the one the artefact's own `DEVIATIONS.md` records (the paper's norm limit of
extensions versus the code's strong limit of compressions), and the artefact's README acknowledges it.

---

## 3. The methodological thesis is established; the instrument is the contribution

Several 2026 papers already make the point this deposit makes — a green build is not a correctness argument, and
the formal statement must be checked against the claim it is meant to express.

| work | what it already does |
|---|---|
| **KAPPA**, arXiv:2610.35596 | statement-gated translation for statistics papers; fingerprints; a verdict vocabulary (`Verified unconditionally` / `conditionally` / `Issue recorded` / `Unfinished`) that separates `PAPER_ERROR`, `PAPER_ARGUMENT_GAP`, `DOMAIN_CLARIFICATION` from `ENCODING_ERROR`, `TRANSLATION_BLOCKED` |
| **PhotoLean**, arXiv:2609.32251 | statement authorities, per-theory fidelity probes, weakest-premise discipline, negative results as first-class citizens, "a replicable audit pipeline" |
| **CausalForge**, arXiv:2607.22511 | a statement audit comparing each formal theorem with the informal claim; the kernel/audit two-layer split |
| **Dong–Yang note**, arXiv:2609.10579 | *"a sorry-free build is not, by itself, a complete correctness argument"*; an axiom audit; a catalogue of paper-vs-Lean discrepancies |
| **Benchmarking faults**, arXiv:2606.29493 | a fault taxonomy for Lean benchmarks (formalization-time fidelity failures, evaluation-time loopholes, maintenance decay), static checkers as Lean 4 metaprograms, 4,833 findings with certificates |
| **Auditable harness**, ICML 2026 | a harness schema for AI-assisted formalization, with a statement/context audit guarding against proving a weakened theorem |
| **Diffo**, arXiv:2612.15219 | differential auditing of formalizations of *code*: pairing, harness construction, property-based differential testing, explanation; five exhaustive reasons why proved theorems and a discrepancy can coexist, mechanised in Lean |

**Consequence for the manuscript.** The thesis may not be claimed as new. The claim has been narrowed in the
manuscript (§7.4, *Related work, and what is new here*) to the *instrument*: exact-line anchors, literal quotations
extracted rather than transcribed, six negative controls that must fire, a redundancy subset sweep, and a
falsification ledger whose non-success outcomes are first-class. The related-work subsection now cites all seven.

---

## 4. The mathematics was already out — and has since been overtaken

**The background is old.** Lomonosov (1973), Enflo's Banach-space counterexample (1987), Read's examples (1984,
1985), the scalar-plus-compact space of Argyros--Haydon (2011), Argyros--Motakis's reflexive space with the
invariant subspace property (2014), Popov--Tcaciuc. The general separable Hilbert-space case is the part that was
open; the *quasinilpotent* subcase is also open and distinct, which is exactly where our audit places the
audited construction (Section 4.1 of the manuscript).

**Two 2023 preprints claimed the opposite conclusion** (Enflo arXiv:2305.15442; Neville arXiv:2307.08176); the
audited paper cites the conflict itself.

**A second and third AI-generated counterexample now exist.**

| work | claim | status |
|---|---|---|
| **Mathur & Gupta**, arXiv:2612.12033 (7 Dec 2026) | for every $1<p<\infty$, a bounded operator of norm $\le 1$ on $L^p(\mathbb{N}\times[0,1),\mathbb{C})$ with only trivial closed invariant subspaces; recovers the $\ell^2$ result at $p=2$ | Lean 4 formalisation public at `github.com/DaidipyaMathur/ISP-LP`, **pinned to the same Lean v4.34.1 and the same Mathlib revision d13f23b7 as the audited artefact**; no `sorry`; the three standard axioms |
| `lua-vr` | a claimed counterexample to the *invariant subset* problem | **not verified**: the URL resolves to a GitHub *user* profile, not a repository; **not cited in the manuscript** |
| OpenAI, October 2026 release | *Backward intertwiners and a transitive commutant*, an AI-generated manuscript | cited as part of the family; mined by Xie, arXiv:2610.17090 |

**Consequence.** The `ISP-LP` formalisation is pinned to our toolchain, so the instrument applies to it without new
infrastructure. A comparative study — one fail-able instrument, several independent AI-generated claimed
counterexamples — is not derivative of anything that exists; it is the natural paper to write now.

---

## 5. The honest summary

* **Derivative:** the *thesis* (green build ≠ correctness); the *kernel-level* audit of this artefact (GCY did it
  better); the *general* statement-vs-proof mismatch literature; the mathematics itself.
* **Ours:** the instrument (fail-able checkers, mechanically extracted quotations, a redundancy sweep, a
  falsification ledger); the paper↔development route concordance for §§2–3, which no public audit attempts; two
  findings we cannot find in the public record — that the reach lemma's Lean statement is weaker than the paper's
  proof requires, and that four manuscript items have no Lean counterpart — together with a documented
  disagreement with the artefact's issue-tracker audit about the limit step.
* **Not ours and not claimed:** the truth of the audited theorem, the priority of the audited result, and the
  mathematics of ISP.

## 6. What this changes in the deposit plan

1. The timing decision is no longer about the announcement; the announcement is dated 2 December 2026.
2. The paper must not claim the methodological point as new; the manuscript has been corrected (§7.4).
3. The strongest remaining option is a *comparative* paper: the instrument applied to the audited artefact and to
   `ISP-LP`, which is the same toolchain. This is new work, not a re-shaping.
4. Independently of the venue: the `D3.1` finding (the reach lemma's statement is weaker than the paper's proof)
   is worth reporting to the artefact's own issue tracker, where an issue claiming airtightness is already open.
   Posting under our names is a decision for the contributor, not for the method. **Taken and executed on
   2026-12-13: the contributor approved it, and the finding was posted as
   [anthropics/formal-math issue #80](https://github.com/anthropics/formal-math/issues/80)** — statement/interface
   scope only, with the #75 cross-reference and the comparative `ISP-LP` point, and with no claim on the truth
   of the theorem or on its priority.

---

## 7. The priority case of 7–12 December 2026 (added 2026-12-13)

**The field's priority criterion is now visible in a live case, and we measured it.** On 7 December 2026
Levent Alpöge (Anthropic) announced a set of number-theoretic results and published the accompanying Lean
material; on 12 December 2026 OpenAI published twelve manuscripts with Lean proofs covering overlapping
ground, with a release note naming the earlier announcement; two groups outside OpenAI completed independent
checks of those proofs within hours.

We downloaded Alpöge's announcement archive and scanned it ourselves: **41 files, 7,424 lines, 41 theorems,
41 `sorry`s, one per file, uniformly of the form `theorem statement : Statement := sorry`, no axioms, no
other placeholder, no proof content.** The statements are precise — the abc statement carries an explicit
constant — so the archive is a machine-checkable table of contents and nothing more.

**Why this is in our prior-art file.** Three reasons. (1) It is the clearest recent demonstration of what
our layer 1 is for: one artefact is *stated but not derivable*, two are derivable and independently replayed,
and the difference is decidable by running a checker. (2) It fixes the standard our own priority hygiene
should be written against: priority attaches to the checkable record. (3) It shows why layer 2 is separate —
the two abc statements differ in their explicit constants, so the two releases are not comparable without
comparing the statements.

**Full record, with the primary sources and the scan output: `HEXAGON/PRIORITY_EPISODE.md`** and
`HEXAGON/alpoge_statements_scan.log`. We take no position on the priority of any of the results involved.