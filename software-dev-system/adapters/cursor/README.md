# Cursor 适配

Cursor 更适合使用项目规则驱动，而不是照搬 Claude 的子 Agent 文件语义。

## 推荐方式

简单项目：把 `adapters/codex/AGENTS.md` 复制到项目根目录，作为通用 `AGENTS.md`。

复杂项目：把流程规则拆入 `.cursor/rules/*.mdc`：

```text
.cursor/rules/
├── software-dev-system.mdc
├── testing.mdc
└── review.mdc
```

## 规则内容建议

- `software-dev-system.mdc`：引用 `software-dev-system/agents/orchestrator.md`，说明 5 阶段流程。
- `testing.mdc`：引用 `software-dev-system/agents/tester.md`，用于测试相关任务。
- `review.mdc`：引用 `software-dev-system/agents/reviewer.md`，用于代码审查任务。

## 限制

- 不要假设 Cursor 会按 Claude Code 的 `subagent_type` 执行。
- 不要依赖 Claude 的 Agent ID 或 resume 语义。
- 需要多角色协作时，在同一会话中明确切换角色，并用 `main-log.md` 和报告文件保持状态。

