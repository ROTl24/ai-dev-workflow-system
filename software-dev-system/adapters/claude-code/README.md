# Claude Code 适配

Claude Code 原生支持项目级子 Agent。这个平台可以最接近原始设计运行。

## 安装

将核心角色文件复制到目标项目：

```text
.claude/agents/
├── orchestrator.md
├── requirements.md
├── architect.md
├── developer.md
├── tester.md
└── reviewer.md
```

来源文件：

```text
software-dev-system/agents/orchestrator.md
software-dev-system/agents/requirements.md
software-dev-system/agents/architect.md
software-dev-system/agents/developer.md
software-dev-system/agents/tester.md
software-dev-system/agents/reviewer.md
```

## 使用方式

```text
请使用 orchestrator 子 Agent 启动软件开发流程。

项目需求：{需求描述或文档路径}
项目类型：{项目类型}
技术栈：{技术栈}
输出目录：{PROJECT_DIR}
```

## 注意事项

- Claude Code 支持 `.claude/agents/`、YAML frontmatter、工具权限和子 Agent resume。
- 如果使用 resume，优先使用 Claude 返回的 agent ID；不要依赖不稳定的文件系统猜测。
- 如果拿不到 agent ID，按 `adapters/README.md` 的降级规则，用文件产物恢复上下文。

