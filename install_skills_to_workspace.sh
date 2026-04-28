#!/bin/bash

# install_skills_to_workspace.sh
# Clones central-skill-repo and installs skills to .github/skills for GitHub Copilot

set -e

REPO_URL="https://github.com/RamVegiraju/central-skill-repo.git"
TARGET_DIR=".github/skills"
TEMP_DIR=".temp_skill_repo"

echo "=== Installing Skills to $TARGET_DIR ==="

# Clean up any previous temp clone
if [ -d "$TEMP_DIR" ]; then
    echo "Cleaning up previous temp directory..."
    rm -rf "$TEMP_DIR"
fi

# Clone the central skill repo
echo "Cloning central-skill-repo..."
git clone --depth 1 "$REPO_URL" "$TEMP_DIR"

# Create target directory
mkdir -p "$TARGET_DIR"

# Copy all skill folders (each folder contains a SKILL.md)
echo "Copying skills to $TARGET_DIR..."
cp -r "$TEMP_DIR"/* "$TARGET_DIR/"

# Clean up temp directory
rm -rf "$TEMP_DIR"

echo ""
echo "=== Installation Complete ==="
echo "Skills installed to: $TARGET_DIR"
echo ""
echo "Installed skills:"
ls -1 "$TARGET_DIR" | head -20
if [ $(ls -1 "$TARGET_DIR" | wc -l) -gt 20 ]; then
    echo "... and $(($(ls -1 "$TARGET_DIR" | wc -l) - 20)) more"
fi
echo ""
echo "Note: GitHub Copilot will pick up skills from $TARGET_DIR/"