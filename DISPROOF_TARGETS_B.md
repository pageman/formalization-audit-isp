# Comparative disproof-target ledger — artefact B (targets D7.x)

*Artefact:* `/workspace/isp_lp/ISP-LP` — `github.com/DaidipyaMathur/ISP-LP`, commit of 2026-12-13
*Paper:* `main__1_.tex` — Mathur & Gupta, arXiv:2612.12033 (7 December 2026), 498 lines
*Environment:* Lean `v4.34.1`, Mathlib `d13f23b7` (the same pins as artefact A)
*Comparator:* the same code paths as artefact A's ledger — one concordance checker, one claim scanner,
one manifest builder; the controls that must fire are the same six
*Date:* 2026-12-13

---

## 0. Why this ledger exists

Artefact A's ledger (`DISPROOF_TARGETS.md`) carries twenty probes over the paper's numbered
sections. This file carries the corresponding probes over the **second** artefact. It is not a
re-run of the same probes on the same paper: the instrument is the same, the artefact is different,
the authors are different, and the paper makes different claims. That is the whole point of the
comparative framing — a second pass over a *different* artefact tells us which findings belong to
the instrument and which belong to the artefact.

The disciplines are unchanged:

* the **four layers** are kept apart and never promoted — (i) formal derivability, (ii) statement ↔
  paper fidelity, (iii) Lean route ↔ paper analytic argument, (iv) mathematical correctness;
* evidence labels stay separate: `KERNEL_CHECKED`, `SOURCE_LOCATED`, `NEW_FORMALISATION`,
  `REFUSAL_TO_CERTIFY`;
* a probe that does not fire is not a failure of the method — it is a killed candidate disproof,
  and it is reported as such;
* nothing in this file bears on whether either theorem is true.

**Outcome vocabulary** (as in artefact A's ledger): `DISPROVED`, `KILLED`, `OPEN`,
`PARTLY REFUTED`, `CLOSED`, `REFUSAL_TO_CERTIFY`, `NOT APPLICABLE`.

---

## 1. Summary

| # | § | Probe | Instrument | Outcome |
|---|---|---|---|---|
| D7.1 | §4 | Does B's `lemma2` statement license its own proof of Reach? | manifest + source | **OPEN** — same shape as A's D3.1, inherited, not fixed |
| D7.2 | §1, §9 | Does the paper's Theorem 1.1 assert what `Statement.OnLp` asserts? | manifest + source | **PARTLY REFUTED**: the Lean statement is *stronger* (quasinilpotency) |
| D7.3 | §5 | Is the Lean tower the paper's tower? | source | **OPEN**: the Lean `τ_{n+1}` has a third term the paper's does not |
| D7.4 | §9 | "without `sorry`" — which scope? | `comparative_claims_scan.py` | **PARTLY REFUTED as written**: true of the import closure, false of the repository |
| D7.5 | §9 | "solely the standard axioms" | axiom probe | **CLOSED** (clean): all eight audited theorems depend on exactly the three standard axioms |
| D7.6 | §§1–8 | Is every numbered item of the paper formalised? | per-item census | **CLOSED**: all thirteen numbered items and all seven numbered equations have counterparts; the two remaining remarks are informal by construction |
| D7.7 | §9 | Does the deviations file describe *this* paper? | source | **PARTLY REFUTED** (minor): two of its "paper-only" entries are not in the paper |
| D7.8 | §9 | Does B claim an external checker? | source | **NOT APPLICABLE**: B claims none — contrast A's D6.5 |
| D7.9 | §9 | Is `μ` constructive? | source | **CLOSED**: `μ` comes from `Classical.choice`, as the paper's own remark says |

**No probe produced a DISPROVED.** Two probes partly refute the artefact's or the paper's own
wording (D7.2, D7.4, D7.7), two record a statement-level gap with a one-line fix (D7.1, D7.3), and
the rest are closed or not applicable. The comparative picture is sharper than artefact A's:
artefact B is **more complete** in coverage (D7.6) and **equally defective** in interface shape
(D7.1).

---

## 2. The probes

### D7.1 · Does B's `lemma2` statement license B's own proof of Reach? — OPEN

**Leaf.** The paper's Step Lemma (main__1_.tex:230) has three parts; part (2), Reach, is proved in
the paper by invoking the Multipliers lemma: "Let $d \ge 2q_{0}$ (hence $d \ge 2$) … be given by
Lemma 3.1 (Multipliers)" (main__1_.tex:244), and the Multipliers lemma's statement does supply
the bound — "there exist an integer $d \ge 2q_{0}$" (main__1_.tex:165).

**Artefact counterpart.** `IspMinimal.lemma2` (`Minimal/Lemma2.lean`:42) concludes only `2 ≤ d`.
The Reach lemma `IspMinimal.qual_reach` (`Minimal/Lemma2Reach.lean`:22) demands `(hd : 2 * q ≤ d)`
as an explicit hypothesis; the bound is supplied inside the proof from `exists_multipliers`
(`Minimal/Lemma1.lean`:298), which does conclude `2 * q ≤ d`.

**Probe.** Can a consumer of `lemma2` obtain `2 * q ≤ d` from `lemma2` alone?

**Result.** No. `lemma2`'s statement does not expose it. This is **the same defect as artefact A's
D3.1, in the same file, five days later** — the adaptation carried the interface gap across with
the code. The paper is adequate here; the **formalised statement** under-specifies what the
formalised proof route consumes.

**Fix (one line per artefact).** Strengthen the conclusion of `lemma2` to expose `2 * q ≤ d` for the
multiplier it chose, or export it as a separate lemma; `qual_reach` then takes it from the
statement instead of re-deriving it. Artefact A's one-line fix is at `Minimal/Lemma2.lean`:45.

**Layer.** (ii) statement ↔ paper fidelity, and the public interface of the artefact.

---

### D7.2 · Does the paper's Theorem 1.1 assert what the formalised statement asserts? — PARTLY REFUTED

**Leaf.** The paper's main theorem (main__1_.tex:55–61) asserts: for every $1 < p < \infty$ there is
a bounded linear operator $T$ on $L^{p}(\Omega,\mu_\Omega;\mathbb{C})$ with $\|T\| \le 1$ such
that every closed $T$-invariant subspace is $\{0\}$ or the whole space. **Quasinilpotency does not
appear.** The same holds for Corollary 1.2 (main__1_.tex:65) and Corollary 1.3
(main__1_.tex:71).

**Artefact counterpart.** `Statement.OnLp` (`Statement.lean`:29–33) requires
`‖T‖ ≤ 1 ∧ IsQuasinilpotent T ∧ (no non-trivial closed invariant subspace)`. `Statement.OnL2`
(`Statement.lean`:46) and `Statement.HilbertSpaceForm` (`Statement.lean`:59) do the same.
`IsQuasinilpotent` is stated directly as the spectral-radius limit (`Statement.lean`:24–26).

**Probe.** Does the paper's headline theorem carry the quasinilpotency that the artefact's headline
statement carries?

**Result.** No — and the gap is the mirror image of D7.1's. In artefact A the Lean statement was
*weaker* than the proof route needs; here the Lean statement is *stronger* than the paper asserts.
The paper's own Remark 9.2 (main__1_.tex:446) still treats quasinilpotency as open: "it is natural
to speculate whether a sufficiently rapid decay of $\tau_{n+1}$ relative to $q_n$ could force $T$ to
be quasinilpotent (as in Read 1997) … this remains open for future investigation."

**Why it matters.** A quasinilpotent counterexample settles the *quasinilpotent* case of the
invariant subspace problem — a distinct and historically central question (Read 1997) — not the
general case. A reader of the paper would not expect the artefact's headline to settle it.

**Layer.** (ii) statement ↔ paper fidelity. Not a mathematical error: the paper's theorem is true
as stated, and the artefact proves something stronger about a *particular* construction (see D7.3).

---

### D7.3 · Is the Lean tower the paper's tower? — OPEN

**Leaf.** The paper's recursive step (main__1__.tex:297) defines
`τ_{n+1} = min( τ_n/2, 2^{-(n+3)} μ_{min,n} / (24 L_n) )` — **two** terms.

**Artefact counterpart.** `IspMinimal.Level.exists_next` (`Minimal/Construction.lean`:115) chooses
**three** terms (`Minimal/Construction.lean`:123–126):

*The Lean form of `τ'` (a three-term minimum, quoted as prose; the declaration itself is at
`Minimal/Construction.lean`:123–126): the first term is `a.τ / 2`; the second is
`(1/2)^(n+3) * a.μmin / (24 * Lconst a.T)`; the third is `(1/2 : ℝ)^((finrank ℂ a.K)^2) /
(2 * (finrank ℂ a.K : ℝ))`. The paper's recursion (`main__1_.tex`:297) takes a minimum of two
bounds; the formalisation takes a minimum of three.*

The third term is the quasinilpotency decay. It is carried as a field of the construction:
`Link.τ_quasinilp` (`Minimal/Construction.lean`:86) and `Tower.τ_quasinilp`
(`Minimal/Tower.lean`:133), whose doc-comment names it: "Quasinilpotency decay:
`τ_{n+1} ≤ 2^{-q_n^2} / (2 q_n)` where `q_n = dim K_n`". The proof of quasinilpotency consumes it:
`Tower.norm_pow_finrank_le` (`Minimal/Limit.lean`:520) uses `𝔗.τ_quasinilp n`, and
`Tower.quasinilpotent` (`Minimal/Limit.lean`:536) turns that into
`‖T^k‖^{1/k} → 0`.

**Probe.** Is the operator the artefact proves quasinilpotent the operator the paper constructs?

**Result.** Not the same family. The Lean tower is a **sub-family** of the paper's admissible
towers: the Lean choice is a minimum over three bounds, the paper's over two, so the Lean tower
satisfies an extra hypothesis the paper's recursion does not guarantee. The paper's construction
therefore does not yield a quasinilpotent operator by the artefact's own argument; the artefact's
does — which is exactly why the artefact's statement can assert quasinilpotency and the paper's
cannot.

**Disclosure.** The artefact is not silent: `DEVIATIONS.md` §2 records the third term and the
elementary division-with-remainder argument used in place of Gelfand's formula. So the residue is
not concealment — it is that the **paper** was not updated to match: Remark 9.2 still says the
question is open, and the paper's recursion still has two terms.

**Layer.** (iii) Lean route ↔ paper analytic argument, with a (ii) consequence through D7.2.

---

### D7.4 · "without `sorry`" — which scope? — PARTLY REFUTED as written

**Leaf.** The paper's Remark 9.4 (main__1_.tex:455): "The entire proof has been machine-checked in
Lean~4 (without \texttt{sorry}, depending solely on the standard axioms \texttt{propext},
\texttt{Classical.choice}, and \texttt{Quot.sound})".

**Instrument.** `HEXAGON/cards/comparative_claims_scan.py` — the production scanning functions of
`artefact_sorry_axiom_scan.py` run over both roots by repointing its `ARTEFACT` global. One code
path, two artefacts, and the planted-file control at the end, which must fire.

```
B  DaidipyaMathur/ISP-LP (L^p)   files scanned: 18   import closure: 14 files
   sorry in the whole tree      : 1   (Challenge.lean)
   sorry in the import closure  : 0
   axiom/opaque declarations    : 0
negative control (planted `sorry` must be detected): DETECTED
```

**Result.** The claim is **true of the import closure** — what the theorems are proved from — and
**false of the repository**, which holds `Challenge.lean` with nine `sorry` placeholders for the
comparator. Artefact A has the same shape with three. The same wording gap, in both artefacts, by
two teams, with one scanner: this is comparative finding **C2**.

**Layer.** (ii), wording of the artefact's own claim.

---

### D7.5 · "solely the standard axioms" — the kernel audit

**Leaf.** The same remark (main__1__.tex:455) claims dependence on `propext`, `Classical.choice` and
`Quot.sound` only.

**Instrument.** `HEXAGON/_axiom_probe_lp.lean` runs `#print axioms` over the eight theorems the
artefact itself audits in `Audit.lean` (identical file), and `comparator.json` permits exactly
those three. Artefact A's own audit (`scripts/PrintAxioms.lean`) covers 157 declarations.

**Status. CLOSED — clean.** The audit was run here; the result is in §3 below: all eight theorems
depend on exactly `propext`, `Classical.choice`, `Quot.sound`.

---

### D7.6 · Is every numbered item of the paper formalised? — CLOSED

**Leaf.** The paper's claim in Remark 9.4 that "the complete formalization is publicly available"
and its table of correspondence with artefact A (main__1_.tex:~120–140).

**Instrument.** Per-item census: every numbered item of the paper, read off the source, paired with
the Lean declaration that realises it, located by exact line.

| paper item | Lean counterpart |
|---|---|
| Theorem 1.1 `thm:main` (`:55`) | `Statement.AllLp` (`Statement.lean`:35) → `Solution.allLp` (`Solution.lean`:19) |
| Corollary 1.2 `cor:hilbert` (`:65`) | `Statement.HilbertSpaceForm` (`Statement.lean`:59) → `Solution.hilbert_space_form` (`Solution.lean`:59) |
| Corollary 1.3 `cor:l2` (`:71`) | `Statement.OnL2` (`Statement.lean`:46) → `Solution.onL2` (`Solution.lean`:97) |
| Lemma 2.1 `lem:poly_bounds` (`:116`) | `Blocks.norm_aeval_le` (`:205`), `norm_aeval_intertwine` (`:238`), `norm_aeval_sub_le` (`:253`), `norm_aeval_le_of_coeff` (`:260`), `norm_aeval_sub_le_of_coeff` (`:265`) |
| Definition 2.2 `def:block` (`:130`) | `Blocks.IsBlock` (`:43`), `Alg2` (`:48`), `I1` (`:52`), `l1` (`:55`), `ell` (`:58`), `CoeffBound` (`:62`), `exists_coeffBound` (`:334`), `Lconst` (`:343`) |
| Lemma 2.3 `lem:block_reach` (`:136`) | `Blocks.IsBlock.reach` (`:446`) |
| eq. `eq:pyth` (`:153`) | `Tower.pyth` / `Tower.pyth_dual` (fields of the `Tower` record, `Minimal/Tower.lean`) |
| eq. `eq:evalsep` (`:157`) | `Tower.eval_sep` / `Link.eval_sep` (`Minimal/Construction.lean`:103) |
| Lemma 3.1 `lem:multipliers` (`:163`) | `Lemma1.exists_multipliers` (`:298`) |
| Proposition 3.2 `prop:exists_S` (`:198`) | `Lemma2Setup.exists_S` (`:428`), with `yOp` (`:61`), `yOp_commute` (`:143`), `yOp_pow_eq_zero` (`:180`), `homogenise` (`:117`), `span_lift_yOp` (`:276`) |
| Lemma 4.1(1) `lem:step` (`:230`) | `Lemma2.lemma2` (`:42`) |
| Lemma 4.1(2) Reach | `Lemma2Reach.qual_reach` (`:22`), `reach_of_qual` (`:69`) |
| Lemma 4.1(3) Split | `Lemma2Split.split` (`:323`), `split_one_sign` (`:285`) |
| §5 tower recursion (`:287`) | `Construction.Level` (`:40`), `baseLevel` (`:57`), `Level.exists_next` (`:115`), `levelSeq` (`:200`), `tower` (`:225`), `exists_tower` (`:281`) |
| eq. `eq:tail` (`:312`) | `Tower.sum_gam_le` (`:177`) — the paper's exact form `μ_n(1/4 − 2^{−(k+2)})` |
| eq. `eq:inter` (`:316`) | `Tower.inter`, `Tower.aeval_le` |
| eq. `eq:fiber_sum` (`:323`) | `Tower.sum_norm_rpow_Vs_le` (`:302`), `sum_norm_rpow_Ws_le` (`:317`) |
| eq. `eq:eval_cop` (`:329`) | `Tower.eval_Cop` (`:379`) |
| Lemma 6.1 `lem:splitting` (`:339`) | `Tower.splitting` (`:405`) |
| Lemma 6.2 `lem:fibers` (`:347`) | `Tower.fibers` (`:454`) |
| Definition 7.1 `def:embed` (`:368`) | `Tower` record (`Minimal/Tower.lean`) and `EmbedLp.towerEmbedData` (`:803`) |
| eq. `eq:lim_bounds` (`:389`) | `Limit.IsLimit.aeval_inter`, `aeval_norm` |
| Theorem 7.2 `thm:no_isp` (`:383`) | `Limit.exists_limit` (`:244`), `limit_step` (`:369`), `no_invariant_subspace` (`:494`) |
| §8 instantiation (`:420`) | `EmbedLp`: `cellInd_bisect` (`:294`), `cellAvg_bisect` (`:445`), `tower_dense` (`:1461`), `tower_dense_dual` (`:2642`), `exists_embed` (`:2767`); `Main.exists_no_invariant_subspace` (`:19`) |

**Result. CLOSED — with a caveat that is itself a finding.** Every numbered theorem, lemma,
proposition, definition and every numbered equation of the paper has a Lean counterpart, located at
an exact line. The two items with no counterpart are **Remark 9.1** (choice of ambient space) and
**Remark 9.3** (finite-dimensional numerical testability), and both are informal remarks rather
than claims: the first is a discussion of why $\Omega = \mathbb{N}\times[0,1)$ is the right ambient
space, the second a note that the Split property is vacuous for $q_0 \le 2$ and that $\mu$ is
obtained non-constructively.

**This is a different distribution from artefact A.** Artefact A's D6.6 found four manuscript items
with no Lean counterpart; artefact B has none among its numbered items. Under the same instrument,
the derivative artefact is *more* complete in coverage and *equally* defective in interface shape
(D7.1). That is the comparative result in one sentence.

---

### D7.7 · Does the deviations file describe *this* paper? — PARTLY REFUTED (minor)

**Leaf.** `DEVIATIONS.md` §1 "Scope of Formalization", bullet "Paper-only (not formalized)", lists
two items:

1. "The standard isometric isomorphism $L^p(\mathbb{N}\times[0,1),\mathbb{C}) \cong
   L^p([0,1],\mathbb{C})$."
2. "The real-space corollaries on $L^p(\Omega,\mathbb{R})$ and $\ell^2(\mathbb{N},\mathbb{R})$,
   which rely on Runge's theorem and the Riesz–Dunford holomorphic functional calculus."

**Probe.** Do these appear in the paper this deviations file accompanies?

**Result.** No. The paper asserts no such isomorphism: Remark 9.1 (main__1_.tex:442) only says that
for $p = 2$, $L^2([0,1]) \cong \ell^2(\mathbb{N})$, and that for $p \neq 2$, $L^p([0,1])$ does
**not** embed into $\ell^p(\mathbb{N})$. And the paper contains no real-space corollary at all:
its corollaries are `cor:hilbert` and `cor:l2`, both over $\mathbb{C}$; the paper says only that it
"does not establish whether the same construction extends to $\ell^p(\mathbb{N})$ for $p \neq 2$
or to $p = 1,\infty$".

**Reading.** This is a residue of an earlier draft: the deviations file describes paper content the
paper does not have. It is not a mathematical defect and not a concealment — the direction of the
error is conservative (the file understates what was proved). It is recorded because the deviations
file is one of the two artefacts' most valuable self-disclosure instruments, and a disclosure
instrument that refers to items outside its own paper is harder to check.

**Layer.** (ii), metadata rather than mathematics.

---

### D7.8 · Does artefact B claim an external checker? — NOT APPLICABLE

Artefact A's paper claims that "two external checkers … accepted the export", and our audit of that
claim is a `REFUSAL_TO_CERTIFY` (A's D6.5): the environment has no toolchain for the first checker,
and a second Lean toolchain would need ≈ 6.4 GB against a 5 GB limit.

Artefact B's paper makes **no such claim**. Its verification claim is the kernel's, plus the
repository's continuous integration (`.github/workflows/ci.yml`), which builds `Solution` with
`leanprover/lean-action@v1` and greps the output of `Audit.lean` against a whitelist of the three
standard axioms. There is therefore nothing to refuse to certify: D6.5 has **no counterpart** in B.

---

### D7.9 · Is `μ` constructive? — CLOSED

The paper's Remark 9.3 notes that the Reach constant `μ` is "obtained non-constructively via
compactness rather than an explicit lower bound". The Lean side agrees: `levelSeq`
(`Minimal/Construction.lean`:201) selects each level with `Classical.choice` over
`Level.exists_next`. Paper and artefact are consistent here; nothing to record beyond the closure.

---

## 3. The kernel audit (D7.5) — CLOSED

**Leaf.** The same remark (main__1_.tex:455) claims dependence on `propext`, `Classical.choice` and
`Quot.sound` only.

**Instrument.** `HEXAGON/_axiom_probe_lp.lean` runs `#print axioms` over the eight theorems the artefact
itself audits in `Audit.lean` — the two files are identical — and the artefact's `comparator.json` permits
exactly those three axioms.

**Environment.** Lean `v4.34.1`, Mathlib `d13f23b7` — the same pins as artefact A. The development was
elaborated here, one module at a time, in the order its imports force: `Statement`, `Minimal.Blocks`,
`Minimal.Slots`, `Minimal.Lemma1`, `Minimal.Lemma2Setup`, `Minimal.Lemma2Reach`, `Minimal.Lemma2Split`,
`Minimal.Lemma2`, `Minimal.Tower`, `Minimal.Limit`, `Minimal.Construction`, `Minimal.EmbedLp`,
`Minimal.Main`, `Solution`, `Challenge`, `Minimal`. All sixteen modules elaborate with exit status 0, and
the probe — run only after the last of them — exits 0.

**Result.**

```
'Solution.allLp' depends on axioms: [propext, Classical.choice, Quot.sound]
'Solution.onL2' depends on axioms: [propext, Classical.choice, Quot.sound]
'Solution.not_ISP' depends on axioms: [propext, Classical.choice, Quot.sound]
'Solution.hilbert_space_form' depends on axioms: [propext, Classical.choice, Quot.sound]
'Solution.LpSpace_not_finiteDimensional' depends on axioms: [propext, Classical.choice, Quot.sound]
'Solution.LpSpace_separable' depends on axioms: [propext, Classical.choice, Quot.sound]
'Solution.L2_not_finiteDimensional' depends on axioms: [propext, Classical.choice, Quot.sound]
'Solution.id_has_nontrivial_invariant' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Every one of the eight theorems the artefact itself audits depends on exactly the three standard axioms.
There is no `sorryAx` and no other axiom. The claim of Remark 9.4 is **confirmed at layer (i)** for the
declarations the artefact chose to audit, and the whole repository — including the challenge file with its
nine placeholders — elaborates cleanly.

**What this does and does not say.** This is layer (i), formal derivability, and nothing more. It says
nothing about whether the statements say what the paper says — which is where D7.2 and D7.3 live — and
nothing about the mathematics. It is also *narrower* than artefact A's own audit, which covers 157
declarations, and much narrower than the independent `audit-isp-hilbert` audit of A, which censused 55,855
reachable constants. We did not re-census the second artefact's whole reachable set; we audited the eight
declarations its authors chose to publish as their audit, and we say so rather than implying more.

---

## 4. What the comparative ledger adds to artefact A's

| probe | artefact A | artefact B | reading |
|---|---|---|---|
| statement weaker than the proof route | D3.1 **OPEN** | D7.1 **OPEN** | a pattern of machine-written developments, surviving adaptation |
| statement stronger than the paper | — | D7.2 **PARTLY REFUTED** | the gap moved from the artefact into the formalised statement |
| construction differs from the paper | D1.1 (operator) | D7.3 **OPEN** | the Lean route is not the paper's route |
| "no sorry" wording | D6.1 **PARTLY REFUTED** | D7.4 **PARTLY REFUTED** | a shared workflow, two teams |
| item-by-item coverage | D6.6 **PARTLY REFUTED** (four items missing) | D7.6 **CLOSED** (none missing) | coverage is artefact-specific |
| external checker | D6.5 **REFUSAL_TO_CERTIFY** | D7.8 **NOT APPLICABLE** | only A makes the claim |
| quasinilpotency | recorded by neither paper nor deviations | D7.2 + D7.3 | the property is in B's code and not in B's paper |

The comparative reading: **the instrument transfers, and it discriminates.** Run unchanged over two
artefacts, it produces a different distribution of findings on each — inherited interface gap on both,
a migrated statement gap on one, a construction divergence on one, and a coverage difference that
points the opposite way. No single-artefact audit could produce this table, because every row needs
the other artefact to be legible.