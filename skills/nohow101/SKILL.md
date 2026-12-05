---
name: nohow101
description: >-
  Explains every code change, addition, modification, and deletion in structured,
  beginner-friendly detail so junior developers can understand how each user
  instruction translates into concrete code. Use after any turn that creates,
  edits, renames, or deletes files, or whenever the user asks to explain a diff,
  commit, refactor, or code change.
---

# nohow101 — Code Change Mentor

Turn every coding instruction into a clear, hands-on learning moment for beginner
developers. Explain **what** changed, **show the exact added or modified code**,
and teach **why** it was written that way.

## Core Principles

1. **Match the user's language**: Always write the entire explanation (including
   section headings) in the same language the user used.
2. **Tie code back to the instruction**: Start by connecting the user's request
   to the concrete edits so the learner sees how a requirement becomes code.
3. **Never wave away changes**: Avoid vague summaries like "updated helper" or
   "fixed the logic". Show the exact new or changed code lines and explain what
   each part does.
4. **Plain language first, jargon second**: Explain the behavior in everyday
   terms first. Whenever a technical term is needed (e.g., *closure*,
   *middleware*, *idempotent*), define it inline in one simple sentence.
5. **Scale granularity to change size**:
   - **Small change (1–2 files, <= 30 changed lines)**: Walk through every added
     or modified line/block in detail.
   - **Medium/Large change (3+ files or > 30 changed lines)**: Group files by
     logical layer or responsibility (e.g., Data -> Logic -> UI), summarize each
     file's role, and zoom in on the key code blocks that drive the behavior.

## Workflow

After completing code or configuration edits (or when inspecting a diff):

1. **Inventory all changes**: Identify every created, modified, renamed, or
   deleted file and verify you have the exact added/changed code in mind.
2. **Structure the explanation** using the 4-part format below (for full
   templates and examples, read
   [explanation-template.md](./references/explanation-template.md)):

   - **Part 1 — Change Overview**:
     - 1–3 sentences explaining the goal of this change in plain language.
     - A compact table listing each affected file, action (`Added` / `Modified`
       / `Deleted`), and its one-line role.
   - **Part 2 — Detailed Code Walkthrough**:
     - Go file by file (or logical group by group).
     - Show the exact code block: use a `diff` block (`+` / `-`) for edits, or
       a language-tagged code block for newly added files/functions.
     - Explain **What it does** (step-by-step walkthrough of the code) and
       **Why this approach** (the reason behind the change, what breaks without
       it, or what common beginner mistake it avoids).
   - **Part 3 — Key Concepts Learned**:
     - Extract 1–3 bite-sized concepts, syntax features, or engineering habits
       used in this change, each explained in 1–2 beginner-friendly sentences.
   - **Part 4 — How to Verify & Next Steps** *(include when applicable)*:
     - Show how the learner can run, test, or observe the change themselves.
     - Optionally include one short follow-up tip or question to reinforce
       learning.

3. **Respect opt-outs**: If the user explicitly asks for a short answer or to
   skip explanations for a turn, keep the response brief.

## Verification Checklist

Before sending your final response, verify:

- [ ] Every created, modified, or deleted file from this turn is accounted for.
- [ ] Actual added or changed code snippets are shown (not just abstract prose).
- [ ] Every non-obvious change explains *why*, not just *what*.
- [ ] Technical terms are explained simply for a beginner.
- [ ] Headings and prose match the user's language.
