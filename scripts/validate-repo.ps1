$ErrorActionPreference = "Stop"

$requiredFiles = @(
    "README.md",
    "README.zh-CN.md",
    "LICENSE",
    "CONTRIBUTING.md",
    "CONTRIBUTING.zh-CN.md",
    "software-dev-system/README.md",
    "software-dev-system/README.en.md",
    "software-dev-system/agents/orchestrator.md",
    "software-dev-system/agents/requirements.md",
    "software-dev-system/agents/architect.md",
    "software-dev-system/agents/developer.md",
    "software-dev-system/agents/tester.md",
    "software-dev-system/agents/reviewer.md",
    "software-dev-system/adapters/README.md",
    "software-dev-system/adapters/codex/AGENTS.md",
    "software-dev-system/adapters/claude-code/README.md",
    "software-dev-system/adapters/cursor/README.md",
    "software-dev-system/adapters/gemini-cli/GEMINI.md",
    "software-dev-system/adapters/github-copilot/copilot-instructions.md"
)

foreach ($file in $requiredFiles) {
    if (-not (Test-Path -LiteralPath $file)) {
        throw "Missing required file: $file"
    }

    $content = Get-Content -Raw -Encoding UTF8 -LiteralPath $file
    if ([string]::IsNullOrWhiteSpace($content)) {
        throw "Empty required file: $file"
    }
}

$readme = Get-Content -Raw -Encoding UTF8 -LiteralPath "README.md"
$requiredKeywords = @(
    "Codex",
    "Claude Code",
    "Cursor",
    "Gemini CLI",
    "GitHub Copilot",
    "AGENTS.md",
    "AI coding workflow"
)

foreach ($keyword in $requiredKeywords) {
    if ($readme -notmatch [regex]::Escape($keyword)) {
        throw "README.md is missing SEO keyword: $keyword"
    }
}

Write-Output "Repository validation passed."
