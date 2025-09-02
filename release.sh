#!/usr/bin/env bash
# =========================================================================
# Generate changelog, commit, tag, and push a new release
#
# Version             : 1.0.0
# Author              : Peter Pepper aka Nibunnoichi
# Copy[left | right]  : 2025, present
# =========================================================================

set -e  # Exit immediately if a command exits with a non-zero status

# Check if version argument is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <version>"
    exit 1
fi

VERSION="$1"

echo "=== Starting release process for v$VERSION (Bash) ==="

# 0. Check for uncommitted changes
echo "Checking for uncommitted changes..."
if [ -n "$(git status --porcelain)" ]; then
    echo "Error: You have uncommitted changes. Please commit or stash them before releasing."
    exit 1
fi

# 1. Check if git-cliff is installed
if ! command -v git-cliff &> /dev/null; then
    echo "Error: git-cliff is not installed. Please install it first."
    exit 1
fi

# 2. Update version in HUDdson.bas
echo "Updating version in HUDdson.bas..."
sed -i.bak -E "s/^(REM[[:space:]]+Version[[:space:]]+:).*$/\1 $VERSION/" src/HUDdson.bas
rm -f src/HUDdson.bas.bak

# 3. Generate changelog
OUTPUT_FILE="CHANGELOG.md"
echo "Generating changelog..."
git cliff --tag "v$VERSION" --output "$OUTPUT_FILE"

# 4. Commit release
echo "Creating release commit..."
git add src/HUDdson.bas "$OUTPUT_FILE"
git commit -m "chore(release): v$VERSION"

# 5. Tag and push
echo "Tagging release..."
git tag "v$VERSION"

echo "Pushing changes to remote..."
git push origin master
git push origin "v$VERSION"

echo "✅ Release v$VERSION completed!"
