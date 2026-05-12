# 软件开发多智能体系统 v2.0

一套基于多智能体协同的软件开发自动化系统，融合了 MetaGPT、ChatDev、OpenHands、SWE-agent、CrewAI 等顶级开源项目的设计理念。

主智能体负责编排调度，子智能体各司其职，实现从需求分析到代码交付的全流程自动化。

## 核心特性

- **阶段门控（Phase Gate）** — 每个阶段必须产出规定文件且通过验证，才能进入下一阶段
- **TDD 驱动开发** — 开发智能体支持测试驱动开发模式
- **双维度审查** — 测试验证功能正确性 + 代码审查验证质量，两个维度并行
- **自动修正循环** — 审查不过自动修正，最多3轮，确保质量
- **经验库积累** — 每次修正自动沉淀经验，避免重复踩坑
- **Role-Goal-Backstory 模式** — 每个智能体有明确的角色定义、目标和约束
- **Observe-Think-Act 循环** — 开发智能体遵循"先观察、再思考、后行动"的工作模式
- **共享产物表** — 所有智能体通过文件系统共享产物，可追溯

## 系统架构

```
┌──────────────────┐
│    主智能体       │  编排者：拆任务、管状态、中转信息、阶段门控
│   (orchestrator)  │
└───────┬──────────┘
        │
  ┌─────┼──────┬──────────┬──────────┐
  │     │      │          │          │
  ▼     ▼      ▼          ▼          ▼
需求   架构   开发       测试      代码审查
分析   设计   工程师     工程师    工程师
```

| 角色 | 文件 | 职责 | 工具权限 | 借鉴来源 |
|------|------|------|----------|---------|
| 主智能体 | orchestrator.md | 全流程编排+阶段门控 | 全部 | MetaGPT SOP |
| 需求分析 | requirements.md | 需求结构化+PRD | 读+写 | MetaGPT PM |
| 架构设计 | architect.md | 架构+计划+骨架 | 读+写+执行 | MetaGPT Architect |
| 功能开发 | developer.md | TDD开发+修正 | 读+写+编辑+执行 | OpenHands/SWE-agent |
| 测试工程师 | tester.md | 编写+运行测试 | 读+写+执行 | SWE-agent |
| 代码审查 | reviewer.md | 5维度质量审查 | 只读 | CrewAI |

## 工作流程

```
Phase 1: 需求分析
  用户输入需求 → requirements Agent → requirements.md
  ── 阶段门控：用户确认需求 ──

Phase 2: 架构设计
  requirements.md → architect Agent → architecture.md + dev-plan.md + 项目骨架
  ── 阶段门控：用户确认架构 ──

Phase 3: 逐任务开发循环（核心）
  对每个子任务：
    ① developer Agent TDD 方式编写代码
    ② tester + reviewer Agent 并行审查（功能测试 + 代码质量）
    ③ 若 FAIL → developer Agent 修正 → 重新审查（最多3轮）
    ④ 每轮修正自动沉淀经验到 lessons-learned.md

Phase 4: 集成测试
  全部任务完成后 → tester Agent 集成验证（模块协作+端到端）

Phase 5: 收尾
  统计迭代情况 → 向用户交付
```

## 各智能体的核心改进

### requirements.md — 需求分析
- **借鉴 MetaGPT**：结构化 PRD 格式，包含用户画像、用户旅程、数据模型
- **借鉴 CrewAI**：Role-Goal-Backstory 角色定义模式
- **验收标准用 Given-When-Then 格式**：每条需求可测试、可验证
- **风险识别**：主动识别技术风险和需求风险，给出缓解方案
- **需求追溯矩阵**：每个功能都能追溯到用户原始意图

### architect.md — 架构设计
- **借鉴 MetaGPT**：标准化系统设计文档（技术选型对比、API契约、数据模型）
- **决策有据**：每个技术选型必须说明"为什么选"和"为什么不选另一个"
- **契约先行**：模块间通过明确的接口契约通信
- **任务依赖管理**：用 DAG 描述任务间依赖，支持并行开发
- **增量构建**：项目骨架可立即运行

### developer.md — 功能开发
- **借鉴 OpenHands**：Observe-Think-Act 循环（先观察→再思考→后编码）
- **借鉴 SWE-agent**：测试驱动修正循环（跑测试→定位问题→修复→验证）
- **TDD 优先**：鼓励先写测试再写实现
- **7大反模式清单**：God Function、Magic Numbers、Silent Exception 等
- **代码质量标准表**：函数长度≤40行、嵌套≤3层、类型注解必须等
- **经验库结构化**：现象→根因→规则→反例→正例

### tester.md — 测试工程师
- **借鉴 SWE-agent**：测试即验证（不通过就是有 bug）
- **测试金字塔策略**：单元测试为主、集成测试为辅、E2E 少量
- **需求追溯矩阵**：每条验收标准都有对应测试
- **Mock 使用规范**：Mock 外部依赖，不 Mock 被测函数
- **具体的测试代码示例**：Arrange-Act-Assert 模式、异常测试、Mock 示例

### reviewer.md — 代码审查
- **5维度30+检查项**：安全性、代码质量、性能、可维护性、架构一致性
- **安全性优先**：SQL注入、命令注入、硬编码密钥等检查项放在最前
- **严重度精确定义**：严重=生产事故，中等=维护困难，轻微=风格问题
- **逐文件审查流程**：先 Grep 搜索安全关键词，再逐函数审查
- **架构一致性检查**：审查代码是否遵循了架构设计

## 产出文件

项目完成后，在项目目录下会生成：

```
项目目录/
├── requirements.md       # 结构化 PRD（含用户画像、数据模型、风险识别）
├── architecture.md       # 架构设计（含技术选型对比、API契约、设计决策）
├── dev-plan.md           # 开发计划（含任务依赖图、实现要点）
├── lessons-learned.md    # 经验库（开发过程中积累的结构化经验）
├── main-log.md           # 全流程日志（每个关键步骤带时间戳）
├── src/                  # 源代码
├── tests/                # 测试代码
├── test-reports/         # 测试和审查报告
│   ├── task01-test.md
│   ├── task01-review.md
│   └── ...
└── pyproject.toml        # 项目配置
```

## 安装与使用

### 前提条件

- 任一主流 AI 开发工具：Codex、Claude Code、Cursor、Gemini CLI、GitHub Copilot 等
- 目标项目具备可运行的开发环境
- 如涉及代码生成，项目需要提供明确的 lint、test、build 命令

### 安装步骤

系统由两层组成：

- **核心角色层**：`agents/` 下的 6 个角色文件，是唯一权威定义
- **工具适配层**：`adapters/` 下的入口文件，负责适配不同 AI 开发工具

| 工具 | 推荐安装方式 | 说明 |
|------|--------------|------|
| Codex | 复制 `adapters/codex/AGENTS.md` 到目标项目根目录 | 用文件产物恢复上下文，不依赖 Claude 子 Agent 语法 |
| Claude Code | 复制 `agents/*.md` 到 `.claude/agents/` | 可使用原生子 Agent 和 resume 能力 |
| Cursor | 使用根级 `AGENTS.md`，复杂项目拆成 `.cursor/rules` | 不假设支持 Claude 的 `subagent_type` |
| Gemini CLI | 复制 `adapters/gemini-cli/GEMINI.md` 到项目根目录 | 使用 `GEMINI.md` 作为层级上下文入口 |
| GitHub Copilot | 复制 `adapters/github-copilot/copilot-instructions.md` 到 `.github/copilot-instructions.md` | 适配 Copilot Chat、Coding Agent 和 Code Review |

详细说明见 `adapters/README.md`。

**Claude Code 示例**：

```text
目标项目/
├── .claude/
│   └── agents/
│       ├── orchestrator.md
│       ├── requirements.md
│       ├── architect.md
│       ├── developer.md
│       ├── tester.md
│       └── reviewer.md
└── ...
```

**Codex 示例**：

```text
目标项目/
├── AGENTS.md                  # 来自 adapters/codex/AGENTS.md
├── software-dev-system/
│   └── agents/                # 保留核心角色文件
└── ...
```

### 启动方式

在 AI 对话中，提供你的需求描述：

```text
我想开发一个 {项目描述}。
项目类型：{web应用/API服务/游戏/小程序/...}
技术栈：Python
```

如果平台支持子 Agent，优先由主智能体编排各角色并行或顺序执行。若平台不支持稳定子 Agent，则按 `requirements → architect → developer → tester → reviewer` 顺序在当前会话中执行，并通过文件产物完成阶段门控。

### 用户干预

在任何阶段，你都可以：
- **确认/修改需求**：Phase 1 完成后会暂停等你确认
- **确认/修改架构**：Phase 2 完成后会暂停等你确认
- **查看进度**：随时查看 `main-log.md` 了解进展
- **查看计划**：随时查看 `dev-plan.md` 了解任务状态

## 设计原则

1. **主Agent只调度不干活** — 避免上下文膨胀（来自 MetaGPT）
2. **阶段门控** — 每个阶段必须通过才能进入下一阶段（来自 ChatDev）
3. **文件即记忆** — 所有产出持久化到文件（来自幻灯片系统）
4. **隔离即常态** — 每个子Agent只看到主Agent给它的信息（来自幻灯片系统）
5. **记录即保险** — 全程日志，可追溯（来自幻灯片系统）
6. **测试驱动修正** — 测试不过自动修正，最多3轮（来自 SWE-agent）
7. **经验自动沉淀** — 修正时自动记录通用经验，避免重复踩坑（来自 MetaGPT）
8. **Observe-Think-Act** — 先观察现状、再思考方案、后执行操作（来自 OpenHands）
9. **平台能力显式降级** — 不同 AI 工具能力不同，不能把 Claude 专属能力伪装成通用能力

## 自定义与扩展

系统不绑定具体技术栈。如需针对特定场景优化：

- 修改 `orchestrator.md` 中的"项目类型适配说明"表格
- 修改 `adapters/README.md` 中的平台适配矩阵
- 为 `tester.md` 增加特定测试框架的指导（如 pytest fixtures、conftest.py）
- 为 `reviewer.md` 增加特定领域的审查规则（如 GDPR 合规、移动端性能）
- 新增子智能体：
  - `deployer.md` — 负责 CI/CD 和部署
  - `doc-writer.md` — 负责文档生成
  - `security-auditor.md` — 专项安全审计
  - `optimizer.md` — 性能优化专项
