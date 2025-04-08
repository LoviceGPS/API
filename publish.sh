#!/bin/bash
set -e

# Automate publishing flow for device-locator API

# Check if script is run from the api directory
if [ ! -f "Makefile" ]; then
    echo "Error: This script must be run from the api directory"
    exit 1
fi

# Build the files
echo "Building files..."
make

# Get current version from es/package.json
CURRENT_VERSION=$(grep -o '"version": "[^"]*"' es/package.json | cut -d'"' -f4)
echo "Current version in package.json: $CURRENT_VERSION"

# List git tags to help determine next version
echo "Recent git tags:"
git tag --list | grep "go/" | sort -V | tail -5

# Ask for new version
echo ""
read -p "Enter new version (without 'go/' prefix): " NEW_VERSION

# Confirm with user
echo ""
echo "About to:"
echo "  - Update version from $CURRENT_VERSION to $NEW_VERSION in package.json"
echo "  - Create git tag go/$NEW_VERSION"
echo "  - Push changes and tags"
echo "  - Publish npm package"
echo ""
read -p "Continue? (y/n): " CONFIRM

if [ "$CONFIRM" != "y" ]; then
    echo "Operation cancelled"
    exit 0
fi

# Update version in package.json
echo "Updating version in package.json..."
sed -i "s/\"version\": \"$CURRENT_VERSION\"/\"version\": \"$NEW_VERSION\"/" es/package.json

# Stage changes
git add .

# Open editor for commit message
echo "Opening editor for commit message..."
git commit

# Create and push tag
echo "Creating git tag go/$NEW_VERSION..."
git tag "go/$NEW_VERSION"

# Push changes and tags
echo "Pushing changes and tags..."
git push
git push --tags

# Publish npm package
echo "Publishing npm package..."
cd es && npm publish

echo "Publishing completed successfully!" 