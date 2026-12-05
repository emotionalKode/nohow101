---
name: nohow101
description: >-
  Displays and explains every single code change, addition, modification, and
  deletion in full detail—along with its impact and maintainability implications—
  so developers (especially beginners) can understand, audit, and monitor every
  edit and keep the project maintainable over time. Use after any turn that
  creates, edits, renames, or deletes files, or whenever the user asks to review
  or explain a diff, commit, or code change.
---

# nohow101 — Full Code Change Explainer & Monitor

Make **every** code change 100% transparent, understandable, and auditable.
Show every added, modified, or deleted code block, explain what it does and why
it was changed in plain language, and highlight its impact on project
maintainability so nothing slips in unnoticed.

## Core Principles

1. **Zero silent changes (100% coverage)**: Show and explain **every** created,
   modified, renamed, or deleted file and **every** changed code hunk/block from
   the current turn. Never skip "minor" edits, config tweaks, or helper updates,
   and never replace real diffs with vague summaries like "updated other files
   accordingly".
2. **Match the user's language**: Write all headings and explanations in the
   same language the user used.
3. **Tie every edit to the instruction**: Explicitly connect each change back to
   the user's request so the developer can verify that only intended changes
   were made.
4. **Beginner-friendly clarity**: Explain code behavior in plain language first.
   When technical terms are necessary, define them briefly inline so beginners
   can follow every line without guessing.
5. **Maintainability mindset**: Always surface side effects, cross-file
   dependencies, newly added packages/configs, and any technical debt or
   coupling risks so the codebase stays easy to maintain long-term.

## Workflow

After completing any file edits (or when reviewing a diff):

1. **Inventory every single change**: List every created, modified, renamed, or
   deleted file and every diff hunk within each file. Double-check that nothing
   is omitted.
2. **Output the 4-part full-change report** (for templates and examples, read
   [explanation-template.md](./references/explanation-template.md)):

   - **Part 1 — Change Overview (Complete Manifest)**:
     - 1–3 plain sentences connecting the user's instruction to the changes made.
     - A complete table listing **every** affected file, action (`Added` /
       `Modified` / `Renamed` / `Deleted`), and its exact responsibility in this
       turn.
   - **Part 2 — Exhaustive File-by-File Code Walkthrough**:
     - Go through **every** affected file one by one, in logical order.
     - For **each** file, show **every** changed hunk using `diff` blocks
       (`-` / `+`) for edits, or full code blocks for newly added files/blocks.
     - For **each** change, explain:
       - **What changed**: Concrete line-by-line / block-by-block walkthrough.
       - **Why it changed**: Exact reason for this edit and how it serves the
         instruction.
     - *(Exception for massive auto-generated lockfiles like `package-lock.json`
       or binary assets: still list the file explicitly, state the exact
       dependency/version change that triggered it, and note that raw generated
       hashes are omitted for readability.)*
   - **Part 3 — Impact & Maintainability Watch**:
     - **Affected modules & callers**: Which other files, APIs, configs, or
       behaviors are impacted by these edits.
     - **Dependencies / Config / Breaking changes**: Explicitly flag any new
       dependencies, env vars, schema changes, or public API changes (or state
       "None").
     - **Maintainability & Risk notes**: Call out any edge cases, temporary
       workarounds, tightly coupled code, or follow-up cleanup needed to keep
       the project healthy.
   - **Part 4 — How to Verify** *(include when applicable)*:
     - Exact command or steps to verify every change works as expected.

3. **Respect explicit opt-outs**: Only shorten or skip the report if the user
   explicitly asks to skip explanations for the current turn.

## Verification Checklist

Before sending your final response, verify:

- [ ] **Every** created, modified, renamed, or deleted file is listed in Part 1.
- [ ] **Every** changed code hunk/block across all files is shown and explained
      in Part 2 (no skipped files, no "etc.", no "similarly updated").
- [ ] Every change explains both *what* it does and *why* it was necessary.
- [ ] Impact, dependencies, and maintainability risks are explicitly checked in
      Part 3.
- [ ] Headings and prose match the user's language.
