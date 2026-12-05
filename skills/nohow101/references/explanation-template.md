# Explanation Template & Examples

Use this reference when formatting beginner-friendly code change explanations.
Translate section headings into the user's language (English and Chinese
headings are shown below as examples).

---

## Standard Output Template

### 1. Change Overview / 变更总览

> Explain in 1–3 plain sentences what the user asked for and how this change
> solves it.

| File | Action | Role |
| :--- | :--- | :--- |
| `path/to/file` | Added / Modified / Deleted | One-line summary of why this file changed |

### 2. Detailed Code Walkthrough / 逐项代码详解

#### `path/to/file` — Short description of this edit

**Code Change / 具体改动：**

For **modifications**, use a `diff` code block so beginners can immediately spot
removed (`-`) and added (`+`) lines:

```diff
- old line of code
+ new line of code
```

For **new files or new functions**, use a syntax-highlighted block with short
inline comments on key lines.

- **What it does / 做了什么**：Walk through the added or changed lines in
  execution order using plain language.
- **Why this approach / 为什么这样写**：Explain the intent, what bug or edge
  case it prevents, or why this is cleaner than an obvious alternative.

*(Repeat for each changed file or logical block.)*

### 3. Key Concepts Learned / 新手知识点

- **Concept Name**: 1–2 sentence plain-language explanation of a syntax feature,
  API, or design idea used above.

### 4. How to Verify / 如何验证 *(optional)*

- Exact command or action to test the change and what result to expect.

---

## Example (Chinese User Prompt)

Suppose the user asked: *"给登录函数加上空邮箱校验，防止提交空字符串"*

### 1. 变更总览

为了避免用户在未填写邮箱时就发起登录请求，我们在登录提交逻辑的最前面增加了一段**输入校验（Validation）**，如果邮箱为空或只有空格，就会直接拦截并提示错误。

| 文件 | 变更类型 | 作用 |
| :--- | :--- | :--- |
| `src/auth/login.ts` | 修改 | 在发送登录请求前检查邮箱是否为空 |

### 2. 逐项代码详解

#### `src/auth/login.ts` — 新增邮箱非空校验

**具体改动：**

```diff
 export async function login(email: string, password: string) {
+  const trimmedEmail = email.trim();
+  if (!trimmedEmail) {
+    throw new Error("请输入有效的邮箱地址");
+  }
+
-  return api.post("/login", { email, password });
+  return api.post("/login", { email: trimmedEmail, password });
 }
```

- **做了什么**：
  1. `email.trim()` 先把字符串首尾的空格去掉，存到 `trimmedEmail`。
  2. `if (!trimmedEmail)` 判断去掉空格后是否为空字符串；如果是空的，立刻抛出错误并终止后续执行。
  3. 最后把清理过的 `trimmedEmail` 传给后端接口，而不是原始带空格的 `email`。
- **为什么这样写**：
  - 如果只写 `if (!email)`，用户输入 `"   "`（纯空格）也能绕过检查；加上 `.trim()` 可以顺手防住这个常见坑。
  - 把校验放在函数最前面叫 **早返回 / 守卫语句（Guard Clause）**，可以让主逻辑更扁平、更容易读。

### 3. 新手知识点

- **`.trim()`**：字符串内置方法，用来移除开头和结尾的空白字符，不会改动字符串中间的内容。
- **守卫语句（Guard Clause）**：在函数开头先处理异常或非法输入并提前结束，避免写多层嵌套的 `if / else`。

### 4. 如何验证

- 尝试调用 `login("   ", "123456")`，预期会立即抛出 `"请输入有效的邮箱地址"`，且不会发出网络请求。

---

## Handling Edge Cases

- **Deleted files**: Explain *why* the file is no longer needed and where its
  responsibility moved (if anywhere).
- **Boilerplate / generated files** (e.g., `package-lock.json`, large auto-generated
  snapshots): Mention them in the Change Overview table, explain in 1 sentence
  why they changed, and do **not** paste hundreds of generated lines.
- **Formatting-only changes**: Note explicitly that no runtime behavior changed
  so the beginner doesn't hunt for logic differences.
