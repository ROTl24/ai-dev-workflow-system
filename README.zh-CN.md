# AI 开发工作流系统

[English](./README.md)

AI 开发工作流系统是一套开源的 AI 编程工作流模板，用于把 Codex、Claude Code、Cursor、Gemini CLI、GitHub Copilot 等工具组织成更可靠的软件交付流程。

它提供结构化角色、阶段门控、文件产物交接、测试修正循环，以及面向主流 AI 开发工具的适配入口。

## 为什么需要它

AI 编程工具已经很强，但复杂任务经常失败在这些地方：

- 需求不清楚；
- 架构决策没有显式记录；
- Agent 没观察代码就直接修改；
- 测试被跳过；
- Review 反馈没有进入修正循环；
- 长任务中途丢上下文。

这个项目把这些问题变成一个明确的工程流程：

```text
需求分析 -> 架构设计 -> 功能开发 -> 测试验证 -> 代码审查 -> 修正循环
```

## 关键词

AI 编程工作流、Codex AGENTS.md、Claude Code subagents、Cursor rules、Gemini CLI GEMINI.md、GitHub Copilot 自定义指令、多智能体软件开发、AI 软件工程、测试驱动 AI 编程、AI 代码审查流程。

## 核心能力

- **工具无关**：适配 Codex、Claude Code、Cursor、Gemini CLI、GitHub Copilot。
- **角色清晰**：需求分析、架构设计、功能开发、测试验证、代码审查、主编排。
- **阶段门控**：每个阶段必须产出文件并通过检查，才能进入下一阶段。
- **文件即记忆**：用 `requirements.md`、`architecture.md`、`dev-plan.md`、`main-log.md`、`test-reports/` 恢复上下文。
- **修正循环**：测试或审查失败后，回到开发角色修复。
- **中英文文档**：方便中文开发者和国际用户理解。
- **面向 GitHub SEO**：包含仓库描述、关键词、推荐 topics 和 Issue/PR 模板。

## 目录结构

```text
.
├── README.md
├── README.zh-CN.md
├── software-dev-system/
│   ├── README.md
│   ├── README.en.md
│   ├── agents/
│   │   ├── orchestrator.md
│   │   ├── requirements.md
│   │   ├── architect.md
│   │   ├── developer.md
│   │   ├── tester.md
│   │   └── reviewer.md
│   └── adapters/
│       ├── codex/AGENTS.md
│       ├── claude-code/README.md
│       ├── cursor/README.md
│       ├── gemini-cli/GEMINI.md
│       └── github-copilot/copilot-instructions.md
├── docs/
├── scripts/
└── .github/
```

## 支持的 AI 开发工具

| 工具 | 入口文件 | 说明 |
|------|----------|------|
| Codex | `software-dev-system/adapters/codex/AGENTS.md` | 推荐复制到目标项目根目录作为 `AGENTS.md`。 |
| Claude Code | `software-dev-system/agents/*.md` | 复制到 `.claude/agents/` 使用原生 subagents。 |
| Cursor | `AGENTS.md` 或 `.cursor/rules` | 按适配说明转换成 Cursor 项目规则。 |
| Gemini CLI | `software-dev-system/adapters/gemini-cli/GEMINI.md` | 复制到目标项目根目录作为 `GEMINI.md`。 |
| GitHub Copilot | `software-dev-system/adapters/github-copilot/copilot-instructions.md` | 复制到 `.github/copilot-instructions.md`。 |

## 快速开始

### Codex

```text
cp software-dev-system/adapters/codex/AGENTS.md /path/to/your-project/AGENTS.md
```

然后对 Codex 说：

```text
请遵循 AGENTS.md，运行 AI 开发工作流系统。

项目需求：{你的需求}
项目类型：{web 应用 / API 服务 / 桌面应用 / 游戏 / 小程序 / 其他}
技术栈：{技术栈}
输出目录：{PROJECT_DIR}
```

### Claude Code

把 6 个角色文件复制到目标项目：

```text
.claude/agents/
├── orchestrator.md
├── requirements.md
├── architect.md
├── developer.md
├── tester.md
└── reviewer.md
```

然后让 Claude Code 从 orchestrator 角色启动。

## 工作流程

1. **需求分析**：把模糊想法变成结构化 PRD。
2. **架构设计**：定义技术选型、API、数据模型和开发计划。
3. **功能开发**：按任务逐个实现，优先 Observe-Think-Act 和 TDD。
4. **测试验证**：根据验收标准验证行为。
5. **代码审查**：检查安全、可维护性、性能和架构一致性。
6. **修正循环**：失败报告回到开发角色，直到修复或阻塞。

## 推荐 GitHub Topics

创建仓库后建议设置这些 topics：

```text
ai-coding
agents-md
codex
claude-code
cursor
gemini-cli
github-copilot
multi-agent
software-engineering
developer-tools
ai-code-review
tdd
workflow-automation
```

## 验证

运行本地仓库检查：

```powershell
powershell -ExecutionPolicy Bypass -File scripts/validate-repo.ps1
```

## 路线图

见 [Roadmap](./docs/ROADMAP.md) 和 [路线图](./docs/ROADMAP.zh-CN.md)。

## 贡献

欢迎贡献。请阅读 [CONTRIBUTING.md](./CONTRIBUTING.md) 和 [CONTRIBUTING.zh-CN.md](./CONTRIBUTING.zh-CN.md)。

## 许可证

MIT License。见 [LICENSE](./LICENSE)。
