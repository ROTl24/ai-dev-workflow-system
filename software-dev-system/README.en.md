# Software Development Multi-Agent System

This directory contains the core workflow definitions for AI-assisted software development.

The system is built around six roles:

| Role | File | Responsibility |
|------|------|----------------|
| Orchestrator | `agents/orchestrator.md` | Coordinates phases, logs progress, handles gates and repair loops. |
| Requirements | `agents/requirements.md` | Converts vague user intent into a structured PRD. |
| Architect | `agents/architect.md` | Produces architecture decisions, API contracts, data models, and the development plan. |
| Developer | `agents/developer.md` | Implements tasks and fixes issues from test or review reports. |
| Tester | `agents/tester.md` | Writes and runs tests, then produces structured test reports. |
| Reviewer | `agents/reviewer.md` | Performs read-only review for security, quality, performance, maintainability, and architecture consistency. |

## Workflow

```text
Phase 1: Requirements analysis
Phase 2: Architecture design
Phase 3: Task-by-task development loop
Phase 4: Integration testing
Phase 5: Delivery summary
```

Each phase writes explicit artifacts to disk:

- `requirements.md`
- `architecture.md`
- `dev-plan.md`
- `lessons-learned.md`
- `main-log.md`
- `test-reports/`

## Tool Adapters

Different AI coding tools expose different capabilities. Use `adapters/` to install the workflow into your target environment:

- `adapters/codex/AGENTS.md`
- `adapters/claude-code/README.md`
- `adapters/cursor/README.md`
- `adapters/gemini-cli/GEMINI.md`
- `adapters/github-copilot/copilot-instructions.md`

The role files in `agents/` are the source of truth. Adapter files should reference them instead of duplicating full role definitions.

