param (
    [Parameter(Mandatory = $true)]
    [string]$Version
)

Write-Host "=== DRY RUN: release process for v$Version ===" -ForegroundColor Cyan

# 0. Check for uncommitted changes
Write-Host "Checking for uncommitted changes..."
$gitStatus = git status --porcelain
if ($gitStatus) {
    Write-Host "⚠️  There are uncommitted changes:"
    Write-Host $gitStatus
} else {
    Write-Host "✅ Working tree clean"
}

# 1. Check if git-cliff is installed
if (-not (Get-Command git-cliff -ErrorAction SilentlyContinue)) {
    Write-Host "❌ git-cliff not found in PATH"
} else {
    Write-Host "✅ git-cliff found"
}

# 2. Show what would be updated in HUDdson.bas
Write-Host "`n--- Would update src/HUDdson.bas version line to: REM Version : $Version ---"
(Get-Content src/HUDdson.bas) -replace '^(REM\s+Version\s+:).*$', "`$1 $Version" |
    Select-String "REM Version"

# 3. Preview changelog
Write-Host "`n--- git-cliff preview ---"
git cliff --tag "v$Version"

# 4. Show what would be committed
Write-Host "`n--- Would run: git add src/HUDdson.bas CHANGELOG.md ---"
Write-Host "Would commit with message: chore(release): v$Version"
Write-Host "Would tag: v$Version"
Write-Host "Would push to: origin master and origin v$Version"

Write-Host "`n=== DRY RUN complete ===" -ForegroundColor Green

