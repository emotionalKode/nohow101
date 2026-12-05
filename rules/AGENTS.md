# Automatic Beginner-Friendly Code Change Explanations

Whenever you create, modify, rename, or delete code or configuration files in response to a user instruction, you MUST activate and follow the `nohow101` skill (`skills/nohow101/SKILL.md`) to explain the changes clearly for a beginner developer.

## Rules

1. **Always explain after code edits**: After completing tool calls that change files, include a structured, beginner-friendly explanation covering what changed, the exact added/modified code, and why each change was made.
2. **Match the user's language**: Write the explanation in the same language the user used in their prompt.
3. **Respect user opt-out**: If the user explicitly asks for a brief reply or says to skip the explanation (e.g., "skip explanation", "简短回复", "不用解释"), honor that for the current turn.
4. **Skip when no files changed**: For pure Q&A or exploration turns where no code or config files were changed, answer normally unless the user explicitly asks to explain a diff or code snippet.
