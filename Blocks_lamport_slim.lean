/- Slim variant of the Lamport pilot: the wholesale `import Mathlib` is replaced by the
   project's narrowed import base (Minimal/Imports.lean, 2120 Mathlib modules), which is what the
   artefact's own Minimal/Blocks.lean uses.  Everything else is byte-identical to
   Blocks_lamport.lean.  Created 2026-12-10 for a slim-vs-wholesale measurement. -/
/-
  Blocks_lamport.lean — the paper's §2 re-derived in the Lamport step scheme.

  DERIVATION NOTICE. This file is derived from the Anthropic artefact
  "isp-hilbert-spaces" (github.com/anthropics/formal-math), file Minimal/Blocks.lean,
  Copyright (c) 2026 Anthropic, PBC, released under the Apache License 2.0 (see the
  artefact's LICENSE and NOTICE).  The statements and the proof bodies are the artefact's,
  transcribed verbatim; the changes are (i) a separate namespace, (ii) comments carrying
  the Lamport step identifiers of lamport_blocks.md with their justification class, and
  (iii) the omission of the finite-dimensionality apparatus, which the rendering does not
  yet cover.

  PURPOSE. This file is the machine-checkable half of a two-tier justification: the Lamport
  text gives the human-readable numbered derivation, this file gives the kernel-checked
  witness for each numbered step.  Nothing in lamport_blocks.md is asserted here beyond
  what the kernel checks.

  The concordance checker (HEXAGON/concordance_check.py) verifies that the Lamport steps
  cite this file's ancestors at the recorded file:line.

  Justification classes: HYP (hypothesis), DEF (definition), LEM (earlier lemma),
  ARITH (explicit arithmetic), CASE (case analysis).
-/
import Minimal.Imports

open Polynomial Module
open scoped InnerProductSpace

noncomputable section
