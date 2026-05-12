# AI 开发工具适配层

本目录只解决“如何把核心多智能体流程接入不同工具”的问题。核心角色定义仍维护在 `software-dev-system/agents/`，避免同一套规则在多个平台副本中漂移。

## 适配原则

1. **核心流程工具无关**：需求、架构、开发、测试、审查、收尾这 5 个阶段不绑定任何平台。
2. **角色定义单一来源**：`agents/*.md` 是唯一权威，适配层只负责加载、引用或转写入口。
3. **能力显式降级**：平台没有子 Agent 或 resume 能力时，用文件产物恢复上下文，而不是假装支持。
4. **验证优先于自动化**：任何平台都必须执行 lint、测试或等价验证后才能声明完成。

## 工具适配矩阵

| 工具 | 推荐入口 | 子 Agent 支持 | 会话恢复 | 适配方式 |
|------|----------|---------------|----------|----------|
| Codex | `AGENTS.md` | 取决于当前 Codex 环境 | 以文件产物恢复为主 | 使用 `adapters/codex/AGENTS.md` 作为项目根入口 |
| Claude Code | `.claude/agents/*.md` | 原生支持 | 原生 resume | 复制核心角色文件到 `.claude/agents/` |
| Cursor | `AGENTS.md` 或 `.cursor/rules` | 不按 Claude 子 Agent 语义工作 | 以对话和文件产物恢复 | 使用根级 `AGENTS.md`，复杂规则拆成 `.cursor/rules` |
| Gemini CLI | `GEMINI.md` | 不按 Claude 子 Agent 语义工作 | 用 `/memory` 和文件产物恢复 | 使用 `adapters/gemini-cli/GEMINI.md` |
| GitHub Copilot | `.github/copilot-instructions.md` 或 `AGENTS.md` | 取决于 Copilot Agent/VS Code 能力 | 以任务和文件产物恢复 | 使用 `adapters/github-copilot/copilot-instructions.md` |

## 降级规则

如果平台不能稳定并行运行多个子 Agent，按以下顺序降级：

1. 同一会话顺序执行各角色：requirements → architect → developer → tester → reviewer。
2. 每个角色执行前只读取它需要的产物路径。
3. 每个阶段结束必须写入 `main-log.md`、产出对应报告，并通过阶段门控。
4. 修正循环不依赖 Agent ID；developer 读取 `test-reports/` 中失败报告后修复，再触发 tester/reviewer 复验。

