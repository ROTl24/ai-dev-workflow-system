# Contributing

Thanks for considering a contribution.

This project is a workflow and documentation repository. The most valuable contributions are practical improvements that make AI coding tools more reliable in real projects.

## Useful Contributions

- New adapters for AI coding tools.
- Better `AGENTS.md`, `GEMINI.md`, `.cursor/rules`, or Copilot instruction examples.
- Real project case studies with before/after data.
- Test and review workflow improvements.
- Clearer bilingual documentation.
- Bug reports for ambiguous or conflicting workflow rules.

## Contribution Rules

- Keep the workflow tool-agnostic unless the file is inside `software-dev-system/adapters/`.
- Do not duplicate full role definitions across platforms. Keep `software-dev-system/agents/` as the source of truth.
- Prefer small, focused pull requests.
- Update both English and Chinese docs when changing user-facing behavior.
- Include validation evidence when changing scripts or workflow rules.

## Local Validation

```powershell
powershell -ExecutionPolicy Bypass -File scripts/validate-repo.ps1
```

## Pull Request Checklist

- [ ] The change is focused and easy to review.
- [ ] English and Chinese docs are updated when needed.
- [ ] Adapter changes do not break the source-of-truth role files.
- [ ] `scripts/validate-repo.ps1` passes.

