# Code Change Mentor (`nohow101`)

一个面向开发者（尤其是新手）的通用 AI Coding **Skill + Plugin**。它会在每一次代码指令执行后，自动以**全量透明、通俗易懂**的方式显示并解释**所有改动**，帮助你一边学习一边严密监视代码变更，避免项目后期失控难以维护：

1. **变更清单总览**：完整列出本次涉及的每一个新增、修改、重命名或删除的文件，绝不遗漏。
2. **逐文件全量改动详解**：逐文件、逐块展示具体的 `diff`（改动前 vs 改动后）或新增代码，解释每一处「改了什么」以及「为什么这样改」，不跳过任何“小改动”。
3. **影响范围与可维护性审查**：明确指出本次改动影响的模块/调用方、是否引入新依赖或配置变更，以及潜在耦合与维护风险。
4. **如何验证**：提供具体的验证命令或测试步骤，确保改动符合预期。

---

## 目录结构

```text
.
├── plugin.json                                     # Antigravity 插件清单（支持打包、发布与一键开关）
├── README.md                                       # 使用与发布说明
├── rules/
│   └── AGENTS.md                                   # 常驻规则：每次修改代码后自动触发教学讲解
└── skills/
    ├── how/
    │   └── SKILL.md                                # /how 快捷斜杠指令：直接解释上一轮对话的全部改动
    └── nohow101/
        ├── SKILL.md                                # Skill 核心指令（遵循渐进式披露原则）
        └── references/
            └── explanation-template.md             # 详细输出模板、边界处理与中英文示例
```

## 核心特性

- **开箱即用，自动生效**：内置 `rules/AGENTS.md`，启用插件后，每次改动代码都会自动输出教学式详解，无需反复提醒。
- **`/how` 快捷指令**：随时在输入框发送 `/how`，即可立即以全量审计格式详细解释上一轮对话的所有代码改动（即使上一轮选择了简短回复也能随时补看）。
- **随时可跳过**：如果某次只想要简短答复，只需在指令中加上「简短回复」或「skip explanation」即可临时跳过。
- **自适应多语言**：自动跟随用户的提问语言输出讲解（中文提问则中文讲解，英文提问则英文讲解）。
- **渐进式披露（Progressive Disclosure）**：核心 `SKILL.md` 保持精简，详细模板与示例放在 `references/` 中按需加载，节省上下文 Token。

---

## 安装与使用

### 方式一：作为 Antigravity Plugin 安装（推荐，含 Skill + 自动触发规则）

- **全局安装**（所有项目生效）：将本仓库复制或链接到 `~/.gemini/config/plugins/nohow101/`。
- **项目级安装**（仅当前项目生效）：将本仓库放到项目的 `.agents/plugins/nohow101/` 目录中。
- 安装后可在 Antigravity 的 **Customizations / Plugins** 面板中随时一键开启或关闭。

### 方式二：仅作为独立 Skill 使用（按需触发）

如果只想在需要时手动调用，而不想每次都自动触发，可以只复制 `skills/nohow101/` 目录到：

- 项目级：`<你的项目>/.agents/skills/nohow101/`
- 全局级：`~/.gemini/config/skills/nohow101/`

使用时在对话中说：「请用 `nohow101` 详细解释这次代码改动」即可。

---

## 发布与分享

本仓库已采用标准目录结构，可直接推送到 GitHub 发布：

1. **Antigravity 全局安装（推荐）**：
   ```bash
   git clone https://github.com/emotionalKode/nohow101.git ~/.gemini/config/plugins/nohow101
   ```
2. **跨 Agent 一键安装（Claude Code / Cursor / Codex / Gemini CLI 等）**：
   ```bash
   npx skills add emotionalKode/nohow101
   ```
3. 其他开发者可直接克隆本仓库（`https://github.com/emotionalKode/nohow101`）到其 `.agents/plugins/` 或 `~/.gemini/config/plugins/`。
