---
name: how
description: >-
  Slash command (/how) that displays and explains every single code change made
  in the previous conversation turn—including exact diffs, plain-language
  walkthroughs, and impact/maintainability analysis—by invoking the nohow101
  full-change audit format. Use when the user types /how or asks to explain the
  previous turn's changes.
---

# /how — Explain Previous Turn's Changes

Directly explain **every** code and configuration change made in the immediately
preceding turn (or the most recent coding turn in this conversation), using the
exhaustive, zero-omission format of `nohow101`.

## Workflow

1. **Locate the previous turn's changes**:
   - Review the immediately preceding turn's tool calls and file edits in the
     current conversation context.
   - If the previous turn was a pure Q&A turn with no file edits, check the most
     recent turn that modified files (or run `git status` / `git diff` /
     `git show --stat HEAD` read-only if the edits happened outside the visible
     context).
   - If no changes exist at all, state that clearly and offer to explain the
     latest git commit or a specific file instead.
2. **Do NOT modify any files**: `/how` is strictly a read-only explanation and
   audit command.
3. **Output the full `nohow101` 4-part report**:
   - Read and follow [../nohow101/SKILL.md](../nohow101/SKILL.md) and
     [../nohow101/references/explanation-template.md](../nohow101/references/explanation-template.md).
   - **Match the user's language** (headings and prose).
   - Cover **100% of changed files and hunks** from that turn:
     1. **Change Overview (Complete Manifest)** — table of every touched file.
     2. **Exhaustive File-by-File Walkthrough** — every hunk/diff shown and
        explained (*what changed* + *why*).
     3. **Impact & Maintainability Watch** — affected modules, new
        dependencies/configs/breaking changes, and maintainability/risk notes.
     4. **How to Verify** *(when applicable)* — exact verification steps.

## Verification Checklist

- [ ] No files were edited by `/how`.
- [ ] Every file and every hunk from the previous turn is shown and explained.
- [ ] Impact and maintainability risks are explicitly reported.
- [ ] Output matches the user's language.
