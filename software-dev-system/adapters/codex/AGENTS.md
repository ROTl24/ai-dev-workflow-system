# Codex 适配入口

本文件用于把软件开发多智能体系统接入 Codex。将此文件复制到目标项目根目录的 `AGENTS.md`，并保留 `software-dev-system/agents/` 目录，或把下方角色文件路径改为你的实际路径。

## 核心规则

- 先读取 `software-dev-system/agents/orchestrator.md`，按其中的 5 阶段流程推进。
- 角色定义的唯一来源是 `software-dev-system/agents/*.md`，不要在任务 prompt 中复制整份角色内容。
- 如果当前 Codex 环境支持子 Agent，可以把 requirements、architect、developer、tester、reviewer 作为独立任务执行。
- 如果当前 Codex 环境不支持稳定子 Agent，就在当前会话中按角色顺序执行，并通过文件产物隔离上下文。
- 所有代码修改后必须运行项目可用的 lint、测试或构建命令，并把结果写入最终回复。

## 角色文件

| 角色 | 路径 | 用途 |
|------|------|------|
| 主编排 | `software-dev-system/agents/orchestrator.md` | 阶段门控、日志、修正循环 |
| 需求分析 | `software-dev-system/agents/requirements.md` | 产出 `requirements.md` |
| 架构设计 | `software-dev-system/agents/architect.md` | 产出 `architecture.md` 和 `dev-plan.md` |
| 功能开发 | `software-dev-system/agents/developer.md` | 按任务实现和修正 |
| 测试验证 | `software-dev-system/agents/tester.md` | 写测试并产出测试报告 |
| 代码审查 | `software-dev-system/agents/reviewer.md` | 只读审查并产出审查报告 |

## Codex 执行约束

- 不依赖 Claude 的 `Agent(...)`、`resume` 或 `~/.claude/projects/` 机制。
- 需要恢复上下文时，优先读取 `main-log.md`、`dev-plan.md`、`lessons-learned.md` 和 `test-reports/`。
- 不确定平台能力时，选择顺序执行，不要伪造并行或 resume。
- 不要把第 3 轮仍失败的任务自动标记为完成；应标记为阻塞并向用户说明失败原因和下一步选项。

## 启动提示模板

```text
请按 `software-dev-system/agents/orchestrator.md` 执行软件开发多智能体流程。

项目需求：{用户需求或需求文档路径}
项目类型：{web应用/API服务/桌面应用/游戏/小程序/其他}
技术栈：{技术栈}
输出目录：{PROJECT_DIR}

如果当前环境不支持子 Agent，请按角色顺序在当前会话中执行，并通过文件产物进行阶段门控。
```

