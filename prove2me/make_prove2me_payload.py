#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Reshape the Lamport conversion into prove2.me's own file layout.

The platform's rules (its own references and the campaign's hard-won rules):

  1. a solution is a *top-level* theorem named 'solution' whose type matches the
     target card's type exactly, binder for binder;
  2. a solution must never import its own target;
  3. a solution carries no 'sorry', and no proof term may depend on one;
  4. helper lemmas live inside a namespace that is closed *before* the solution,
     and every reference to them inside the solution body is qualified;
  5. a proof file carries at most one comment block after the preamble, so every
     prose note here is a line comment.

The platform's module layout is Definitions/, Theorems/, Solutions/, so this script emits

  Definitions/Def_IspAudit_Section2_<name>.lean  -- the shared definitions
  Theorems/Thm_IspAudit_Section2_<name>.lean      -- the card, statement only, by sorry
  Solutions/Sol_<name>.lean                       -- the self-contained proof
  Checks/Check_<name>.lean                        -- the local shadow instrument

Each solution is self-contained on purpose: every helper it needs -- private or
public -- is re-proved inside its own namespace, so the file imports no other
target and no proof term depends on a 'sorry'.  The definitions themselves are
imported from Definitions/, because they are published modules of their own.

Names: a card named IspAudit.Section2.foo is published as the module
Theorems.Thm_IspAudit_Section2_foo; a definition named IspAudit.Section2.bar
is published as Definitions.Def_IspAudit_Section2_bar.
"""
import json
import os
import re
import sys

SRC = sys.argv[1] if len(sys.argv) > 1 else "/workspace/HEXAGON/Blocks_lamport.lean"
OUT = sys.argv[2] if len(sys.argv) > 2 else "/workspace/leanenv"
NS = "IspAudit.Section2"

# The import set the local build needs.  The platform's environment carries the
# whole of Mathlib at the same revision; this set is the one the local shadow
# kernel actually elaborates.
IMPORTS = [
    "import Mathlib.Analysis.SpecialFunctions.Sqrt",
    "import Mathlib.Analysis.Normed.Operator.ContinuousLinearMap",
    "import Mathlib.Algebra.Group.Embedding",
    "import Mathlib.Algebra.Polynomial.AlgebraMap",
    "import Mathlib.Algebra.BigOperators.Group.Finset.Basic",
    "import Mathlib.Analysis.InnerProductSpace.Basic",
    "import Mathlib.Tactic.NormNum",
    "import Mathlib.Tactic.Linarith",
    "import Mathlib.Tactic.Ring",
]

OPENS = ["open Polynomial Module", "open scoped InnerProductSpace"]

# The section-scoped variables of the source, as they must appear in a card's
# own binder list: a published statement cannot rely on a section.
VARS = {
    "E": "{E : Type} [NormedAddCommGroup E] [NormedSpace ℂ E]",
    "F": "{F : Type} [NormedAddCommGroup F] [NormedSpace ℂ F]",
}

DECL_RE = re.compile(
    r"^(?P<priv>private\s+)?(?P<kind>def|theorem|abbrev)\s+"
    r"(?P<name>[A-Za-z_][A-Za-z0-9_']*)"
)

PROVENANCE = [
    "Provenance: the audited artifact anthropics/formal-math, file Minimal/Blocks.lean,",
    "at commit 6bb031d7ecd6f25331359cd20e5d4333f389da9b (Apache-2.0).  The statement and",
    "the proof body are the artifact's, transcribed verbatim; the changes are the",
    "namespace, the prove2.me layout, and the re-proof of the helpers.",
    "--",
    "This file is the proof side of the card %s.%s: it imports no target, carries no",
    "sorry, and every helper it uses is re-proved here.",
]


def find_term(lines, start):
    """Locate the first depth-0 ':=' at or after line 'start'.

    Depth-0 matters: the source has binders such as '(hp : l1 p + ell p <= L)'
    and hypotheses such as '(hs : p.support subset s)' whose colons are not the
    term's ':='.  A scan for lines *ending* in ':=' misses ':= by' entirely,
    which is how the earlier version of this script ran away through the file.
    """
    depth = 0
    for i in range(start, len(lines)):
        line = lines[i]
        for j, ch in enumerate(line):
            if ch in "([{":
                depth += 1
            elif ch in ")]}":
                depth -= 1
            elif ch == ":" and j + 1 < len(line) and line[j + 1] == "=" and depth == 0:
                return i, j
    return None, None


def parse_blocks(text):
    """Split the source into declaration blocks."""
    lines = text.split("\n")
    blocks = []
    index = 0
    while index < len(lines):
        match = DECL_RE.match(lines[index])
        if not match:
            index += 1
            continue
        term = find_term(lines, index)
        if term is None:
            index += 1
            continue
        ti, tj = term
        head = "\n".join(lines[index:ti] + [lines[ti][:tj]]).rstrip()
        body_lines = []
        rest = lines[ti][tj + 2:].strip()
        if rest:
            body_lines.append(rest)
        cursor = ti + 1
        while cursor < len(lines) and lines[cursor].strip() != "":
            body_lines.append(lines[cursor])
            cursor += 1
        doc = ""
        back = index - 1
        while back >= 0 and lines[back].strip() == "":
            back -= 1
        if back >= 0 and lines[back].strip() == "-/":
            start = back
            while start >= 0 and lines[start].strip() != "/--":
                start -= 1
            if start >= 0:
                doc = "\n".join(lines[start:back + 1])
        blocks.append({
            "kind": match.group("kind"),
            "name": match.group("name"),
            "private": bool(match.group("priv")),
            "doc": doc,
            "head": head,
            "body": "\n".join(body_lines).rstrip(),
            "text": head + "\n" + "\n".join(body_lines),
            "line": index + 1,
        })
        index = cursor
    return blocks


def statement_of(block):
    """The binders and the type of a declaration, without the ':='."""
    head = re.sub(
        r"^(private\s+)?(def|theorem|abbrev)\s+[A-Za-z_][A-Za-z0-9_']*\s*",
        "",
        block["head"],
    )
    return head.rstrip()


def mentions(text, name):
    return re.search(
        r"(?<![A-Za-z0-9_'.])%s(?![A-Za-z0-9_'])" % re.escape(name), text
    ) is not None


def vars_for(text):
    out = []
    for key in ("E", "F"):
        if re.search(r"\b%s\b" % key, text):
            out.append(VARS[key])
    return out


def qualify(body, names, namespace):
    """Rewrite unqualified helper references into qualified ones."""
    out = body
    for name in sorted(names, key=len, reverse=True):
        pattern = r"(?<![A-Za-z0-9_'.])%s(?![A-Za-z0-9_'])" % re.escape(name)
        out = re.sub(pattern, "%s.%s" % (namespace, name), out)
    return out


def render(decl_text, body):
    """Join a declaration's head and its term."""
    if body == "by" or body.startswith("by\n"):
        rest = body[2:]
        if rest.startswith("\n"):
            rest = rest[1:]
        return decl_text + " := by\n" + rest
    return decl_text + " := " + body


def write(path, content):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w", encoding="utf-8") as handle:
        handle.write(content)


def main():
    text = open(SRC, encoding="utf-8").read()
    blocks = parse_blocks(text)
    by_name = {b["name"]: b for b in blocks}
    order = {b["name"]: i for i, b in enumerate(blocks)}

    definitions = [b for b in blocks if b["kind"] == "def" and not b["private"]]
    items = [b for b in blocks if b["kind"] == "theorem" and not b["private"]]
    helpers = [b for b in blocks if b["private"]]

    print("definitions: %s" % ", ".join(b["name"] for b in definitions))
    print("helpers:     %s" % ", ".join(b["name"] for b in helpers))
    print("items:       %s" % ", ".join(b["name"] for b in items))
    assert len(by_name) == len(blocks), "duplicate declaration names"

    flat = NS.replace(".", "_")
    def_module = {b["name"]: "Definitions.Def_%s_%s" % (flat, b["name"])
                  for b in definitions}
    def_path = {b["name"]: "Definitions/Def_%s_%s" % (flat, b["name"])
                for b in definitions}

    def open_line(names):
        if not names:
            return ""
        return "open %s (%s)\n" % (NS, " ".join(names))

    manifest = {"namespace": NS, "cards": []}

    # ---- Definitions -------------------------------------------------------------------
    for block in definitions:
        name = block["name"]
        body = "\n".join(IMPORTS) + "\n\n" + "\n".join(OPENS) + "\n\n"
        body += "namespace %s\n\n" % NS
        if block["doc"]:
            body += block["doc"] + "\n"
        decl = "noncomputable def %s %s" % (name, statement_of(block))
        body += render(decl, block["body"]) + "\n\n"
        body += "end %s\n" % NS
        write(os.path.join(OUT, def_path[name] + ".lean"), body)

    # ---- Cards and solutions ------------------------------------------------------------
    for block in items:
        name = block["name"]
        slug = "%s_%s" % (flat, name)
        statement = statement_of(block)
        binders = vars_for(statement)
        statement_text = (" ".join(binders + [statement])).rstrip()

        # every declaration the item needs, transitively, by the item's own text
        needed = []
        seen = set()
        work = [block]
        while work:
            current = work.pop(0)
            for other in blocks:
                if other["name"] in seen or other is current:
                    continue
                if other["kind"] == "def" and not other["private"]:
                    continue  # a definition: imported from Definitions/
                if mentions(current["text"], other["name"]):
                    seen.add(other["name"])
                    needed.append(other["name"])
                    work.append(other)
        needed.sort(key=lambda n: order[n])

        # the definitions the card's statement mentions, and the ones the proof needs
        card_defs = [d["name"] for d in definitions if mentions(statement, d["name"])]
        proof_text = block["text"] + "\n" + "\n".join(by_name[n]["text"] for n in needed)
        proof_defs = [d["name"] for d in definitions if mentions(proof_text, d["name"])]

        # --- the card (the platform's published statement) ---
        card_imports = list(IMPORTS) + [
            "import %s" % def_module[d] for d in card_defs
        ]
        card = "\n".join(card_imports) + "\n\n" + "\n".join(OPENS) + "\n"
        card += open_line(card_defs) + "\n"
        card += "-- The platform's published card: the statement, with its sorry.\n"
        card += "theorem %s.%s %s := by\n  sorry\n" % (NS, name, statement_text)
        write(os.path.join(OUT, "Theorems", "Thm_%s.lean" % slug), card)

        # --- the solution ---
        namespace = "%s.Sol_%s" % (NS, name)
        solution_imports = list(IMPORTS) + [
            "import %s" % def_module[d] for d in proof_defs
        ]
        solution = "\n".join(solution_imports) + "\n\n" + "\n".join(OPENS) + "\n"
        solution += open_line(proof_defs) + "\n"
        for line in PROVENANCE:
            solution += "-- " + line.replace("%s.%s", "%s.%s" % (NS, name)) + "\n"
        solution += "\nnamespace %s\n\n" % namespace
        for helper_name in needed:
            helper = by_name[helper_name]
            helper_binders = vars_for(statement_of(helper))
            helper_text = " ".join(helper_binders + [statement_of(helper)]).rstrip()
            decl = "%s %s %s" % (helper["kind"], helper_name, helper_text)
            if helper["kind"] == "def":
                decl = "noncomputable " + decl
            if helper["doc"]:
                solution += helper["doc"] + "\n"
            solution += render(decl, helper["body"]) + "\n\n"
        solution += "end %s\n\n" % namespace
        solution += render("theorem solution %s" % statement_text,
                           qualify(block["body"], needed, namespace)) + "\n"
        write(os.path.join(OUT, "Solutions", "Sol_%s.lean" % name), solution)

        # --- the local shadow instrument ---
        check = "import Theorems.Thm_%s\n" % slug
        check += "import Solutions.Sol_%s\n\n" % name
        check += open_line(card_defs) + "\n"
        check += "-- The solution's type is the card's type, binder for binder: the\n"
        check += "-- equality below can only be closed by rfl if the two statements\n"
        check += "-- elaborate to the same proposition.\n"
        check += "theorem type_identity : @%s.%s = @solution := rfl\n\n" % (NS, name)
        check += "#print axioms solution\n"
        write(os.path.join(OUT, "Checks", "Check_%s.lean" % name), check)

        manifest["cards"].append({
            "name": name,
            "card": "%s.%s" % (NS, name),
            "card_module": "Theorems.Thm_%s" % slug,
            "solution_module": "Solutions.Sol_%s" % name,
            "check_module": "Checks.Check_%s" % name,
            "statement": statement_text,
            "helpers": needed,
            "definitions_used": proof_defs,
        })
        print("  %-28s helpers: %s" % (
            name, ", ".join(needed) or "none"))

    with open(os.path.join(OUT, "payload_manifest.json"), "w", encoding="utf-8") as handle:
        json.dump(manifest, handle, indent=2, ensure_ascii=False)
        handle.write("\n")
    print("manifest: %s" % os.path.join(OUT, "payload_manifest.json"))


if __name__ == "__main__":
    main()
