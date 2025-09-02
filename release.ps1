# =========================================================================
# Generate changelog, commit, tag, and push a new release
#
# Version             : 1.0.0
# Author              : Peter Pepper aka Nibunnoichi
# Copy[left | right]  : 2025, present
# =========================================================================

param (
    [Parameter(Mandatory = $true)]
    [string]$Version
)

Write-Host "=== Starting release process for v$Version (PowerShell) ===" -ForegroundColor Cyan

# 0. Check for uncommitted changes
Write-Host "Checking for uncommitted changes..."
$gitStatus = git status --porcelain
if ($gitStatus) {
    Write-Host "Error: You have uncommitted changes. Please commit or stash them before releasing." -ForegroundColor Red
    exit 1
}

# 1. Check if git-cliff is installed
if (-not (Get-Command git-cliff -ErrorAction SilentlyContinue)) {
    Write-Host "Error: git-cliff is not installed. Please install it first." -ForegroundColor Red
    exit 1
}

# 2. Update version in HUDdson.bas
Write-Host "Updating version in HUDdson.bas..."
(Get-Content src/HUDdson.bas) -replace '^(REM\s+Version\s+:).*$', "`$1 $Version" |
    Set-Content src/HUDdson.bas

# 3. Generate changelog
$outputFile = "CHANGELOG.md"
Write-Host "Generating changelog..."
git cliff --tag "v$Version" --output $outputFile

if (-not (Test-Path $outputFile)) {
    Write-Host "Error: changelog generation failed." -ForegroundColor Red
    exit 1
}

# 4. Commit release
Write-Host "Creating release commit..."
git add src/HUDdson.bas $outputFile
git commit -m "chore(release): v$Version"

# 5. Tag and push
Write-Host "Tagging release..."
git tag "v$Version"

Write-Host "Pushing changes to remote..."
git push origin master
git push origin "v$Version"

Write-Host "✅ Release v$Version completed!" -ForegroundColor Green
