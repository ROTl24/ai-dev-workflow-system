# GitHub Copilot 适配入口

将本文件复制到目标项目的 `.github/copilot-instructions.md`，或把同等内容合并到已有 Copilot instructions 中。

## 项目工作流

- 使用 `software-dev-system/agents/orchestrator.md` 作为软件开发流程说明。
- 按 requirements、architect、developer、tester、reviewer 的职责顺序推进任务。
- 不支持 Claude 子 Agent 时，不要模拟 `Agent(...)`；在当前会话中顺序执行角色。
- 所有阶段产物必须写入项目目录：`requirements.md`、`architecture.md`、`dev-plan.md`、`main-log.md`、`test-reports/`。
- 完成代码修改后必须运行相关 lint、测试或构建命令。

## 角色文件

- `software-dev-system/agents/requirements.md`
- `software-dev-system/agents/architect.md`
- `software-dev-system/agents/developer.md`
- `software-dev-system/agents/tester.md`
- `software-dev-system/agents/reviewer.md`

## 失败处理

- 测试或审查失败时，developer 必须读取失败报告并修复。
- 最多 3 轮修正；仍失败时标记为阻塞，说明失败原因，不要声明完成。

