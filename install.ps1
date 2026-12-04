# metodo-skills installer (Windows / PowerShell)
# Usage:  powershell -ExecutionPolicy Bypass -File install.ps1  [-Harness claude|gemini|agents|all]  [-Target <folder>]  [-NoThirdParty]
#   claude = Claude Code (~/.claude) · gemini = Gemini CLI (~/.gemini) · agents = DeepSeek Harness, Codex and others (~/.agents)
param(
  [ValidateSet("claude", "gemini", "agents", "all")][string]$Harness = "claude",
  [string]$Target = "",
  [switch]$NoThirdParty
)
$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$list = if ($Harness -eq "all") { "claude", "gemini", "agents" } else { @($Harness) }

foreach ($h in $list) {
  $base = if ($Target -and $list.Count -eq 1) { $Target } else { Join-Path $HOME ".$h" }
  $skills = Join-Path $base "skills"
  New-Item -ItemType Directory -Force $skills | Out-Null
  Write-Host "[$h] skills -> $skills"
  foreach ($s in "metodo-projeto", "design-sistema", "seguranca") { Copy-Item -Recurse -Force (Join-Path $here "skills\$s") $skills }
  if ($h -eq "claude") {
    $commands = Join-Path $base "commands"; $agents = Join-Path $base "agents"
    New-Item -ItemType Directory -Force $commands, $agents | Out-Null
    foreach ($f in Get-ChildItem (Join-Path $here "commands\*.md")) {
      $txt = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8).Replace('~/.claude/skills', $skills.Replace([char]92, '/'))
      [IO.File]::WriteAllText((Join-Path $commands $f.Name), $txt, (New-Object Text.UTF8Encoding $false))
    }
    Copy-Item -Force (Join-Path $here "agents\*.md") $agents
    Write-Host "[$h] commands + testador agent installed"
  } elseif ($h -eq "gemini") {
    $commands = Join-Path $base "commands"
    New-Item -ItemType Directory -Force $commands | Out-Null
    foreach ($f in Get-ChildItem (Join-Path $here "gemini\commands\*.toml")) {
      $txt = [IO.File]::ReadAllText($f.FullName, [Text.Encoding]::UTF8).Replace('~/.gemini/skills', $skills.Replace([char]92, '/'))
      [IO.File]::WriteAllText((Join-Path $commands $f.Name), $txt, (New-Object Text.UTF8Encoding $false))
    }
    Write-Host "[$h] /commands installed (Gemini CLI)"
  } else {
    Write-Host "[$h] no command files: the skill itself answers /checklist, /goal-passos, /contrato..."
  }
}

if ($NoThirdParty) { Write-Host "Done (third-party skills skipped)."; exit 0 }

# Third-party skills are NOT bundled (their licenses). They are downloaded from their official sources.
Write-Host ""
Write-Host "Third-party skills (downloaded from their official sources):"
Write-Host "  design-taste-frontend  https://github.com/Leonxlnx/taste-skill"
Write-Host "  interface-design       https://github.com/Dammyjay93/interface-design"
Write-Host "  lgpd-skills            https://github.com/goul4rt/lgpd-skills"
Write-Host "  transitions-dev/polish https://transitions.dev  (manual download, see their terms)"
$ok = Read-Host "Download them now? (y/n)"
if ($ok -notmatch '^[yYsS]') { Write-Host "Skipped. The skills still work without them."; exit 0 }
if (-not (Get-Command npx -ErrorAction SilentlyContinue)) {
  Write-Host "npx (Node.js) not found. Install Node.js, or install them manually from the links above."; exit 0
}
npx skills add https://github.com/Leonxlnx/taste-skill --skill design-taste-frontend
npx skills add https://github.com/Dammyjay93/interface-design --skill interface-design
npx skills add goul4rt/lgpd-skills
Write-Host ""
Write-Host "Done. transitions-dev / transitions-polish: get them at https://transitions.dev"
