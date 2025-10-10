#!/usr/bin/env bash
# =========================================================================
# Generate changelog, commit, tag, and push a new release
#
# Version             : 1.0.1
# Author              : Peter Pepper aka Nibunnoichi
# Copy[left | right]  : 2025, present
# =========================================================================

set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Usage: $0 <version>"
    exit 1
fi

VERSION="$1"
OUTPUT_FILE="CHANGELOG.md"
BACKUP_FILE="changelog.md.bak"

echo "=== Starting release process for v$VERSION (Bash) ==="

# 1. Check for uncommitted changes
echo "Checking for uncommitted changes..."
if [ -n "$(git status --porcelain)" ]; then
    echo "Error: You have uncommitted changes. Please commit or stash them before releasing."
    exit 1
fi

# 2. Check if git-cliff is installed
if ! command -v git-cliff >/dev/null 2>&1; then
    echo "Error: git-cliff is not installed. Please install it first."
    exit 1
fi

# 3. Check if tag already exists
if git rev-parse "v$VERSION" >/dev/null 2>&1; then
    echo "Error: Tag v$VERSION already exists. Aborting."
    exit 1
fi

# 4. Update version in HUDdson.bas
echo "Updating version in HUDdson.bas..."
sed -i.bak -E "s/^(REM[[:space:]]+Version[[:space:]]+:).*$/\1 $VERSION/" src/HUDdson.bas
rm -f src/HUDdson.bas.bak

# 5. Backup existing changelog
if [ -f "$OUTPUT_FILE" ]; then
    cp "$OUTPUT_FILE" "$BACKUP_FILE"
    echo "Backup of CHANGELOG.md created as $BACKUP_FILE"
fi

# 6. Generate changelog (all commits, newest first)
echo "Generating changelog..."
# git cliff --output "$OUTPUT_FILE"
git cliff --tag "v$VERSION" --output "$OUTPUT_FILE"

# 6.1 Check if changelog has any commits
if ! grep -q '^- ' "$OUTPUT_FILE"; then
    echo "Warning: No commits found for changelog. Aborting release."
    exit 1
fi

# 7. Commit release
echo "Creating release commit..."
git add src/HUDdson.bas "$OUTPUT_FILE"
git commit -m "chore(release): v$VERSION"

# 8. Tag and push
echo "Tagging release..."
git tag -a "v$VERSION" -m "Release v$VERSION"

echo "Pushing changes to remote..."
git push origin master
git push origin "v$VERSION"

echo "✅ Release v$VERSION completed successfully!"
