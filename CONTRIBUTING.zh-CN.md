# 贡献指南

感谢你考虑贡献。

这个项目是一个工作流和文档仓库。最有价值的贡献，是让 AI 编程工具在真实项目中更可靠的改进。

## 适合贡献的内容

- 新 AI 开发工具的适配层。
- 更好的 `AGENTS.md`、`GEMINI.md`、`.cursor/rules` 或 Copilot 指令示例。
- 真实项目案例和前后对比数据。
- 测试、审查和修正循环优化。
- 更清晰的中英文文档。
- 对模糊或冲突流程规则的 Bug 报告。

## 贡献规则

- 除非文件位于 `software-dev-system/adapters/`，否则保持流程工具无关。
- 不要在多个平台复制完整角色定义。`software-dev-system/agents/` 是唯一权威来源。
- 优先提交小而聚焦的 PR。
- 修改用户可见行为时，同步更新英文和中文文档。
- 修改脚本或流程规则时，提供验证结果。

## 本地验证

```powershell
powershell -ExecutionPolicy Bypass -File scripts/validate-repo.ps1
```

## PR 检查清单

- [ ] 改动聚焦，方便审查。
- [ ] 必要时已同步更新中英文文档。
- [ ] 适配层改动没有破坏核心角色文件。
- [ ] `scripts/validate-repo.ps1` 通过。

