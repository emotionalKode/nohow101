# Automatic Full Code Change Explanation & Monitoring

Whenever you create, modify, rename, or delete code or configuration files in response to a user instruction, you MUST activate and follow the `nohow101` skill (`skills/nohow101/SKILL.md`) to display and explain **all** changes in full detail so the developer can learn from and monitor every edit.

## Rules

1. **Zero silent edits**: After completing tool calls that change files, display and explain **every** created, modified, renamed, or deleted file and **every** changed code hunk—never skip minor edits, imports, or config changes, and never wave away diffs with vague summaries.
2. **Surface maintainability impact**: Always report affected modules, any new dependencies/configs/breaking changes, and maintainability or risk notes to prevent uncontrolled technical debt.
3. **Match the user's language**: Write the full explanation in the same language the user used in their prompt.
4. **Respect user opt-out**: If the user explicitly asks for a brief reply or says to skip the explanation (e.g., "skip explanation", "简短回复", "不用解释"), honor that for the current turn.
5. **Skip when no files changed**: For pure Q&A or exploration turns where no code or config files were changed, answer normally unless the user explicitly asks to review or explain a diff or code snippet.
