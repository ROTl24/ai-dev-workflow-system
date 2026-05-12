# Gemini CLI 适配入口

本文件用于把软件开发多智能体系统接入 Gemini CLI。复制到目标项目根目录并命名为 `GEMINI.md`。

## 使用规则

- 先读取 `software-dev-system/agents/orchestrator.md`，按 5 阶段流程推进。
- 角色定义从 `software-dev-system/agents/*.md` 获取，不复制多份。
- 如果任务需要需求、架构、开发、测试、审查多个角色，按顺序执行并把每个阶段结果写入文件。
- 使用 `main-log.md`、`dev-plan.md`、`lessons-learned.md`、`test-reports/` 作为恢复上下文的唯一依据。
- 代码修改后必须运行项目可用的 lint、测试或构建命令。

## Gemini CLI 注意事项

- 可用 `/memory show` 检查当前加载了哪些上下文。
- 修改本文件后，可用 `/memory refresh` 或等价命令重新加载上下文。
- 不要依赖 Claude 的 `Agent(...)` 或 `resume` 语法。

## 启动提示模板

```text
按 `software-dev-system/agents/orchestrator.md` 执行开发流程。
如果不能并行执行角色，就按 requirements → architect → developer → tester → reviewer 顺序执行。
项目需求：{需求}
项目类型：{项目类型}
技术栈：{技术栈}
输出目录：{PROJECT_DIR}
```

