# Full-Change Explanation Template & Examples

Use this reference to format complete, auditable, beginner-friendly change
reports. Translate all section headings into the user's language.

---

## Standard Output Template

### 1. Change Overview / 变更清单总览

> Explain in 1–3 plain sentences what the user asked for and what this turn
> changed overall.

| File | Action | Purpose in This Change |
| :--- | :--- | :--- |
| `path/to/file1` | Added / Modified / Renamed / Deleted | Exact reason this file was touched |
| `path/to/file2` | Modified | Exact reason this file was touched |

*(Every touched file MUST appear in this table.)*

### 2. Exhaustive File-by-File Walkthrough / 逐文件全量改动详解

#### `path/to/file1` — Summary of changes in this file

**Hunk 1 / 改动 1：**

```diff
- old line of code
+ new line of code
```

- **What changed / 改了什么**：Plain-language walkthrough of every added,
  modified, or removed line in this hunk.
- **Why / 为什么这样改**：Exact purpose and what would fail or be harder to
  maintain without it.

*(Repeat for EVERY hunk in `file1`, then repeat for EVERY other changed file.
Do not skip "small" edits like imports, types, or config lines.)*

### 3. Impact & Maintainability Watch / 影响范围与可维护性审查

- **Affected modules & callers / 影响范围**：Which files, functions, or flows
  depend on these changes.
- **New dependencies, configs, or breaking changes / 新增依赖、配置或破坏性变更**：
  Explicitly list them, or write `None / 无`.
- **Maintainability & risk notes / 维护提醒与潜在风险**：Flag any coupling,
  hardcoded values, assumptions, or future cleanup points so the codebase stays
  clean and maintainable.

### 4. How to Verify / 如何验证 *(optional)*

- Exact command or test steps and expected output.

---

## Example (Chinese User Prompt)

Suppose the user asked: *"给登录函数加上空邮箱校验，并把错误提示抽成常量"*

### 1. 变更清单总览

本次指令在登录前增加了邮箱非空校验，并将错误文案抽离到统一常量文件，方便后续统一修改和国际化。本次共涉及 **2 个文件**，所有改动如下：

| 文件 | 变更类型 | 本次作用 |
| :--- | :--- | :--- |
| `src/auth/errors.ts` | 新增 | 集中存放认证模块的错误提示常量 |
| `src/auth/login.ts` | 修改 | 引入错误常量并在发请求前拦截空邮箱 |

### 2. 逐文件全量改动详解

#### `src/auth/errors.ts` — 新增认证错误文案常量

**新增内容：**

```ts
export const AUTH_ERRORS = {
  EMPTY_EMAIL: "请输入有效的邮箱地址",
} as const;
```

- **改了什么**：新建 `AUTH_ERRORS` 对象，定义 `EMPTY_EMAIL` 常量，并用 `as const` 锁定为只读字面量类型。
- **为什么这样改**：避免把中文提示字符串直接硬编码散落在各个函数里，后期修改文案或做多语言只需改这一处。

#### `src/auth/login.ts` — 引入常量并增加邮箱非空校验

**改动 1（顶部导入）：**

```diff
 import { api } from "../http/client";
+import { AUTH_ERRORS } from "./errors";
```

- **改了什么**：导入刚创建的 `AUTH_ERRORS` 常量对象。
- **为什么这样改**：让登录函数直接复用统一的错误文案。

**改动 2（`login` 函数体）：**

```diff
 export async function login(email: string, password: string) {
+  const trimmedEmail = email.trim();
+  if (!trimmedEmail) {
+    throw new Error(AUTH_ERRORS.EMPTY_EMAIL);
+  }
+
-  return api.post("/login", { email, password });
+  return api.post("/login", { email: trimmedEmail, password });
 }
```

- **改了什么**：
  1. 用 `email.trim()` 去除首尾空白字符，得到 `trimmedEmail`。
  2. 如果 `trimmedEmail` 为空，立即抛出 `AUTH_ERRORS.EMPTY_EMAIL` 错误，不再继续执行请求。
  3. 请求参数改为传递清理后的 `trimmedEmail`。
- **为什么这样改**：防止用户输入纯空格 `"   "` 绕过校验并发出无效网络请求；将校验放在函数开头（守卫语句）可以保持主逻辑扁平清晰。

### 3. 影响范围与可维护性审查

- **影响范围**：所有调用 `login(email, password)` 的登录表单或测试代码；当传入空字符串或纯空格时，原本会发起网络请求，现在会直接同步/异步抛出 `Error`。
- **新增依赖、配置或破坏性变更**：无新增外部依赖或配置；仅改变了空邮箱输入时的报错时机（更早拦截）。
- **维护提醒与潜在风险**：目前只校验了“非空”，尚未校验邮箱格式（如是否包含 `@`）；后续若增加密码校验，建议一并把提示语收口到 `src/auth/errors.ts` 中，保持统一。

### 4. 如何验证

- 调用 `login("   ", "123456")`，确认会直接抛出 `"请输入有效的邮箱地址"` 且未触发 `api.post("/login", ...)`。

---

## Handling Edge Cases

- **Deleted files**: Explicitly list the deleted file, summarize what was in it,
  and explain *why* removing it is safe (e.g., confirm no remaining imports).
- **Renamed / moved files**: State both old and new paths, and show every import
  path update caused by the move.
- **Large auto-generated lockfiles** (e.g., `package-lock.json`, `pnpm-lock.yaml`):
  Still list the file in Part 1 and Part 2, explain exactly which package was
  added/upgraded/removed to trigger it, and explicitly state that auto-generated
  hash lines are omitted for readability.
- **Formatting-only changes**: State clearly that no runtime logic changed so
  the reviewer can confirm zero unintended behavior edits.
