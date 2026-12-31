<#
.SYNOPSIS
    Installs Bangla Video Production Skills (HyperFrames-native) for Antigravity, Claude Code, and OpenAI Codex on Windows.
.EXAMPLE
    .\install.ps1                  # Installs all skills to Antigravity, Claude Code, Codex, and .agents
    .\install.ps1 -Agent claude    # Installs only for Claude Code
    .\install.ps1 -Agent codex     # Installs only for OpenAI Codex
    .\install.ps1 -Agent antigravity
#>
param(
    [ValidateSet("all", "antigravity", "claude", "codex")]
    [string]$Agent = "all",
    [string]$Skill = "all"
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$SkillsSrc = Join-Path $RepoRoot "skills"

$Targets = @()
switch ($Agent) {
    "all" {
        $Targets = @(
            (Join-Path $HOME ".agents\skills"),
            (Join-Path $HOME ".gemini\config\skills"),
            (Join-Path $HOME ".claude\skills"),
            (Join-Path $HOME ".codex\skills")
        )
    }
    "antigravity" {
        $Targets = @(
            (Join-Path $HOME ".agents\skills"),
            (Join-Path $HOME ".gemini\config\skills")
        )
    }
    "claude" { $Targets = @((Join-Path $HOME ".claude\skills")) }
    "codex"  { $Targets = @((Join-Path $HOME ".codex\skills")) }
}

$SkillFolders = Get-ChildItem -Directory $SkillsSrc
if ($Skill -ne "all") {
    $SkillFolders = $SkillFolders | Where-Object { $_.Name -eq $Skill }
    if (-not $SkillFolders) {
        Write-Error "Skill '$Skill' not found in $SkillsSrc"
        exit 1
    }
}

foreach ($destBase in $Targets) {
    New-Item -ItemType Directory -Force -Path $destBase | Out-Null
    foreach ($sf in $SkillFolders) {
        $destSkill = Join-Path $destBase $sf.Name
        if (Test-Path $destSkill) { Remove-Item -Recurse -Force $destSkill }
        Copy-Item -Recurse -Force $sf.FullName $destSkill
        Write-Host "[OK] Installed $($sf.Name) -> $destSkill" -ForegroundColor Green
    }
}

Write-Host "`nDone! Restart or open a new chat in Antigravity / Claude Code / Codex to start using the skills." -ForegroundColor Cyan
