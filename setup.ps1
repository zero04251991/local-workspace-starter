<#
.SYNOPSIS
  Local Workspace Starter - one-click setup for a tidy local workspace HQ.
  A free seed from TheSeedWorks (https://github.com/zero04251991). MIT License.

.DESCRIPTION
  Creates a clean folder structure, starter money ledgers and a template
  library on YOUR OWN PC. Safe to re-run: existing files are never overwritten.
  Nothing is uploaded anywhere; no account is needed.

.EXAMPLE
  .\setup.ps1
  .\setup.ps1 -BasePath "D:\Work" -RootName "StudioHQ"
#>
param(
    [string]$BasePath = "$HOME",
    [string]$RootName = "MyWorkspaceHQ"
)

$ErrorActionPreference = "Stop"
$Root = Join-Path $BasePath $RootName

Write-Host ""
Write-Host "== Local Workspace Starter ==" -ForegroundColor Green
Write-Host "Building your workspace HQ at: $Root"
Write-Host ""

# 1) Folder structure ---------------------------------------------------------
$folders = @(
    "01-Projects",
    "02-Finance",
    "03-Templates",
    "04-Assets",
    "05-Archive"
)
foreach ($f in $folders) {
    $p = Join-Path $Root $f
    if (-not (Test-Path $p)) {
        New-Item -ItemType Directory -Path $p | Out-Null
        Write-Host "  [created] $f"
    } else {
        Write-Host "  [exists ] $f"
    }
}

# 2) Starter ledgers (created only if missing) --------------------------------
$incomeCsv = Join-Path $Root "02-Finance\income-ledger.csv"
if (-not (Test-Path $incomeCsv)) {
    "date,source,currency,gross,fees,net,status,note" | Set-Content -Encoding UTF8 $incomeCsv
    Write-Host "  [created] 02-Finance\income-ledger.csv"
}
$expenseCsv = Join-Path $Root "02-Finance\expense-ledger.csv"
if (-not (Test-Path $expenseCsv)) {
    "date,item,currency,amount,category,note" | Set-Content -Encoding UTF8 $expenseCsv
    Write-Host "  [created] 02-Finance\expense-ledger.csv"
}

# 3) Project index (created only if missing) ----------------------------------
$indexMd = Join-Path $Root "01-Projects\project-index.md"
if (-not (Test-Path $indexMd)) {
    @(
        "# Project Index",
        "",
        "| Project | Status | Started | Next step |",
        "|---|---|---|---|",
        "| (example) My first project | active | 2026-01-01 | |"
    ) | Set-Content -Encoding UTF8 $indexMd
    Write-Host "  [created] 01-Projects\project-index.md"
}

# 4) Privacy-first .gitignore (created only if missing) ------------------------
$gitignore = Join-Path $Root ".gitignore"
if (-not (Test-Path $gitignore)) {
    @(
        "# Privacy first: keep money and personal files out of git",
        "02-Finance/",
        "*account*",
        "*password*",
        "*.key",
        ".env",
        "",
        "# OS / editor noise",
        "Thumbs.db",
        ".DS_Store",
        "*.tmp"
    ) | Set-Content -Encoding UTF8 $gitignore
    Write-Host "  [created] .gitignore (privacy-first)"
}

# 5) Double-click launcher ------------------------------------------------------
$launcher = Join-Path $Root "start-hq.bat"
if (-not (Test-Path $launcher)) {
    @(
        "@echo off",
        "explorer `"$Root`""
    ) | Set-Content -Encoding ASCII $launcher
    Write-Host "  [created] start-hq.bat"
}

# 6) Optional: initialise git if it is installed --------------------------------
if (Get-Command git -ErrorAction SilentlyContinue) {
    if (-not (Test-Path (Join-Path $Root ".git"))) {
        git -C $Root init | Out-Null
        Write-Host "  [created] git repository initialised"
    }
} else {
    Write-Host "  [skip   ] git not found - the HQ works fine without it"
}

Write-Host ""
Write-Host "Done. Your workspace HQ is ready: $Root" -ForegroundColor Green
Write-Host "Tip: double-click start-hq.bat any time to open it."
