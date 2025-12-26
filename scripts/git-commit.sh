#!/bin/bash
#
# SPDX-FileCopyrightText: 2024 The AlphaDroid Project
# SPDX-License-Identifier: Apache-2.0
#
# Script to add commits and push to GitHub
# Usage: ./scripts/git-commit.sh [options]
#
# Options:
#   -m, --message MESSAGE    Commit message
#   -a, --all                Stage all changes
#   -p, --push               Push to GitHub after commit
#   -b, --branch BRANCH      Specify branch (default: current branch)
#   -r, --remote REMOTE      Remote name (default: origin)
#   -c, --changelog          Update CHANGELOG.md automatically
#   -t, --type TYPE          Change type: Added, Fixed, Changed, Optimized
#   -h, --help               Show this help message

set -e

# Default values
COMMIT_MESSAGE=""
STAGE_ALL=false
PUSH_TO_GITHUB=false
BRANCH=""
REMOTE="origin"
UPDATE_CHANGELOG=false
CHANGE_TYPE=""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_info() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to analyze changed files
analyze_changes() {
    print_info "Analyzing changed files..."
    echo ""
    
    # Get staged files first, then unstaged, then untracked
    STAGED_FILES=$(git diff --cached --name-status 2>/dev/null)
    UNSTAGED_FILES=$(git diff --name-status 2>/dev/null)
    UNTRACKED_FILES=$(git ls-files --others --exclude-standard 2>/dev/null)
    
    # Combine all changes
    MODIFIED_FILES="$STAGED_FILES"
    if [ -n "$UNSTAGED_FILES" ]; then
        MODIFIED_FILES="$MODIFIED_FILES"$'\n'"$UNSTAGED_FILES"
    fi
    if [ -n "$UNTRACKED_FILES" ]; then
        while IFS= read -r file; do
            if [ -n "$file" ]; then
                MODIFIED_FILES="$MODIFIED_FILES"$'\n'"? $file"
            fi
        done <<< "$UNTRACKED_FILES"
    fi
    
    if [ -z "$MODIFIED_FILES" ]; then
        print_warning "No changes detected!"
        return
    fi
    
    # Count by type
    ADDED_COUNT=0
    MODIFIED_COUNT=0
    DELETED_COUNT=0
    RENAMED_COUNT=0
    
    # Categorize files
    ADDED_FILES=()
    MODIFIED_FILES_LIST=()
    DELETED_FILES=()
    CONFIG_FILES=()
    SOURCE_FILES=()
    SCRIPT_FILES=()
    DOC_FILES=()
    
    while IFS= read -r line; do
        if [ -z "$line" ]; then continue; fi
        
        STATUS=$(echo "$line" | cut -c1)
        FILE=$(echo "$line" | cut -c2- | sed 's/^[[:space:]]*//')
        
        case $STATUS in
            A|?)
                ADDED_COUNT=$((ADDED_COUNT + 1))
                ADDED_FILES+=("$FILE")
                ;;
            M)
                MODIFIED_COUNT=$((MODIFIED_COUNT + 1))
                MODIFIED_FILES_LIST+=("$FILE")
                ;;
            D)
                DELETED_COUNT=$((DELETED_COUNT + 1))
                DELETED_FILES+=("$FILE")
                ;;
            R)
                RENAMED_COUNT=$((RENAMED_COUNT + 1))
                ;;
        esac
        
        # Categorize by file type
        if [[ "$FILE" == *.mk ]] || [[ "$FILE" == *.bp ]] || [[ "$FILE" == *.conf ]] || [[ "$FILE" == *.xml ]] || [[ "$FILE" == *.json ]]; then
            CONFIG_FILES+=("$FILE")
        elif [[ "$FILE" == *.cpp ]] || [[ "$FILE" == *.c ]] || [[ "$FILE" == *.h ]] || [[ "$FILE" == *.java ]] || [[ "$FILE" == *.kt ]]; then
            SOURCE_FILES+=("$FILE")
        elif [[ "$FILE" == *.sh ]] || [[ "$FILE" == *.py ]]; then
            SCRIPT_FILES+=("$FILE")
        elif [[ "$FILE" == *.md ]] || [[ "$FILE" == *.txt ]]; then
            DOC_FILES+=("$FILE")
        fi
    done <<< "$MODIFIED_FILES"
    
    # Print summary
    print_info "=== Changes Summary ==="
    echo "  Added:   $ADDED_COUNT files"
    echo "  Modified: $MODIFIED_COUNT files"
    echo "  Deleted:  $DELETED_COUNT files"
    if [ $RENAMED_COUNT -gt 0 ]; then
        echo "  Renamed:  $RENAMED_COUNT files"
    fi
    echo ""
    
    # Print categorized files
    if [ ${#ADDED_FILES[@]} -gt 0 ]; then
        print_info "Added files:"
        for file in "${ADDED_FILES[@]}"; do
            echo "  + $file"
        done
        echo ""
    fi
    
    if [ ${#MODIFIED_FILES_LIST[@]} -gt 0 ]; then
        print_info "Modified files:"
        for file in "${MODIFIED_FILES_LIST[@]}"; do
            echo "  ~ $file"
        done
        echo ""
    fi
    
    if [ ${#DELETED_FILES[@]} -gt 0 ]; then
        print_info "Deleted files:"
        for file in "${DELETED_FILES[@]}"; do
            echo "  - $file"
        done
        echo ""
    fi
    
    # Print by category
    if [ ${#CONFIG_FILES[@]} -gt 0 ]; then
        print_info "Configuration files:"
        for file in "${CONFIG_FILES[@]}"; do
            echo "  • $file"
        done
        echo ""
    fi
    
    if [ ${#SOURCE_FILES[@]} -gt 0 ]; then
        print_info "Source files:"
        for file in "${SOURCE_FILES[@]}"; do
            echo "  • $file"
        done
        echo ""
    fi
    
    if [ ${#SCRIPT_FILES[@]} -gt 0 ]; then
        print_info "Script files:"
        for file in "${SCRIPT_FILES[@]}"; do
            echo "  • $file"
        done
        echo ""
    fi
    
    if [ ${#DOC_FILES[@]} -gt 0 ]; then
        print_info "Documentation files:"
        for file in "${DOC_FILES[@]}"; do
            echo "  • $file"
        done
        echo ""
    fi
}

# Function to update CHANGELOG.md
update_changelog() {
    local CHANGELOG_FILE="CHANGELOG.md"
    
    if [ ! -f "$CHANGELOG_FILE" ]; then
        print_warning "CHANGELOG.md not found, skipping update."
        return
    fi
    
    if [ -z "$CHANGE_TYPE" ]; then
        print_warning "Change type not specified. Use -t option or update CHANGELOG.md manually."
        return
    fi
    
    # Validate change type
    case "$CHANGE_TYPE" in
        Added|Fixed|Changed|Optimized)
            ;;
        *)
            print_error "Invalid change type: $CHANGE_TYPE"
            print_info "Valid types: Added, Fixed, Changed, Optimized"
            return
            ;;
    esac
    
    print_info "Updating CHANGELOG.md..."
    
    # Get changed files for changelog entry (show important files)
    local CHANGED_FILES_LIST=""
    local FILES_TO_SHOW=$(git diff --cached --name-only 2>/dev/null || git diff --name-only 2>/dev/null || git ls-files --others --exclude-standard 2>/dev/null)
    
    if [ -n "$FILES_TO_SHOW" ]; then
        # Show up to 5 most relevant files (skip CHANGELOG.md itself)
        CHANGED_FILES_LIST=$(echo "$FILES_TO_SHOW" | grep -v "CHANGELOG.md" | head -5)
        if [ -n "$CHANGED_FILES_LIST" ]; then
            CHANGED_FILES_LIST=$(echo "$CHANGED_FILES_LIST" | sed 's|.*/||' | sed 's/^/  - /')
        fi
    fi
    
    # Create temporary file
    local TEMP_FILE=$(mktemp)
    
    # Read CHANGELOG and insert new entry
    local INSERTED=false
    while IFS= read -r line; do
        echo "$line" >> "$TEMP_FILE"
        
        # Insert after "### $CHANGE_TYPE" section header
        if [[ "$line" =~ ^###\ $CHANGE_TYPE$ ]] && [ "$INSERTED" = false ]; then
            echo "- $COMMIT_MESSAGE" >> "$TEMP_FILE"
            if [ -n "$CHANGED_FILES_LIST" ]; then
                echo "$CHANGED_FILES_LIST" >> "$TEMP_FILE"
            fi
            INSERTED=true
        fi
    done < "$CHANGELOG_FILE"
    
    # If section doesn't exist, add it after "## [Unreleased]"
    if [ "$INSERTED" = false ]; then
        local TEMP_FILE2=$(mktemp)
        while IFS= read -r line; do
            echo "$line" >> "$TEMP_FILE2"
            if [[ "$line" =~ ^##\ \[Unreleased\]$ ]]; then
                echo "" >> "$TEMP_FILE2"
                echo "### $CHANGE_TYPE" >> "$TEMP_FILE2"
                echo "- $COMMIT_MESSAGE" >> "$TEMP_FILE2"
                if [ -n "$CHANGED_FILES_LIST" ]; then
                    echo "$CHANGED_FILES_LIST" >> "$TEMP_FILE2"
                fi
                echo "" >> "$TEMP_FILE2"
            fi
        done < "$CHANGELOG_FILE"
        mv "$TEMP_FILE2" "$TEMP_FILE"
    fi
    
    mv "$TEMP_FILE" "$CHANGELOG_FILE"
    print_info "CHANGELOG.md updated successfully!"
}

# Function to show help
show_help() {
    cat << EOF
Usage: ./scripts/git-commit.sh [options]

Options:
    -m, --message MESSAGE    Commit message (required)
    -a, --all                Stage all changes
    -p, --push               Push to GitHub after commit
    -b, --branch BRANCH      Specify branch (default: current branch)
    -r, --remote REMOTE      Remote name (default: origin)
    -c, --changelog          Update CHANGELOG.md automatically
    -t, --type TYPE          Change type for CHANGELOG: Added, Fixed, Changed, Optimized
    -h, --help               Show this help message

Examples:
    ./scripts/git-commit.sh -m "Fix audio configuration"
    ./scripts/git-commit.sh -m "Update device tree" -a -p
    ./scripts/git-commit.sh -m "Add new feature" -b feature/new-feature -p
    ./scripts/git-commit.sh -m "Fix screen recording" -t Fixed -c -a
    ./scripts/git-commit.sh -m "Optimize performance" -t Optimized -c -a -p
EOF
}

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        -m|--message)
            COMMIT_MESSAGE="$2"
            shift 2
            ;;
        -a|--all)
            STAGE_ALL=true
            shift
            ;;
        -p|--push)
            PUSH_TO_GITHUB=true
            shift
            ;;
        -b|--branch)
            BRANCH="$2"
            shift 2
            ;;
        -r|--remote)
            REMOTE="$2"
            shift 2
            ;;
        -c|--changelog)
            UPDATE_CHANGELOG=true
            shift
            ;;
        -t|--type)
            CHANGE_TYPE="$2"
            shift 2
            ;;
        -h|--help)
            show_help
            exit 0
            ;;
        *)
            print_error "Unknown option: $1"
            show_help
            exit 1
            ;;
    esac
done

# Check if commit message is provided
if [ -z "$COMMIT_MESSAGE" ]; then
    print_error "Commit message is required. Use -m or --message option."
    echo ""
    show_help
    exit 1
fi

# Check if we're in a git repository
if ! git rev-parse --git-dir > /dev/null 2>&1; then
    print_error "Not a git repository!"
    exit 1
fi

print_info "============================================"
print_info "Git Commit Script"
print_info "============================================"

# Get current branch if not specified
if [ -z "$BRANCH" ]; then
    BRANCH=$(git branch --show-current)
    print_info "Using current branch: $BRANCH"
else
    print_info "Target branch: $BRANCH"
    # Check if branch exists, if not create it
    if ! git show-ref --verify --quiet refs/heads/$BRANCH; then
        print_warning "Branch '$BRANCH' does not exist. Creating it..."
        git checkout -b $BRANCH
    else
        git checkout $BRANCH
    fi
fi

# Analyze and show changes
analyze_changes

# Show current status
print_info "Current git status:"
git status --short
echo ""

# Stage changes
if [ "$STAGE_ALL" = true ]; then
    print_info "Staging all changes..."
    git add -A
else
    print_info "Staging changes interactively..."
    print_warning "Files to be staged:"
    git status --short
    read -p "Stage all changes? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git add -A
    else
        print_info "Please stage files manually with 'git add <file>' and run again."
        exit 0
    fi
fi

# Check if there are staged changes
if git diff --cached --quiet; then
    print_warning "No changes staged for commit!"
    exit 0
fi

# Update CHANGELOG.md if requested
if [ "$UPDATE_CHANGELOG" = true ]; then
    update_changelog
    # Stage CHANGELOG.md if it was modified
    if [ -f "CHANGELOG.md" ] && ! git diff --cached --quiet -- CHANGELOG.md 2>/dev/null; then
        git add CHANGELOG.md
        print_info "CHANGELOG.md staged for commit"
    fi
fi

# Commit changes
print_info "Committing changes with message: '$COMMIT_MESSAGE'"
git commit -m "$COMMIT_MESSAGE"

# Show commit info
print_info "Commit created successfully!"
git log -1 --stat

# Push to GitHub if requested
if [ "$PUSH_TO_GITHUB" = true ]; then
    print_info "Pushing to GitHub (remote: $REMOTE, branch: $BRANCH)..."
    
    # Check if remote exists
    if ! git remote | grep -q "^$REMOTE$"; then
        print_error "Remote '$REMOTE' not found!"
        print_info "Available remotes:"
        git remote -v
        exit 1
    fi
    
    # Push to remote
    git push $REMOTE $BRANCH
    
    if [ $? -eq 0 ]; then
        print_info "Successfully pushed to GitHub!"
    else
        print_error "Failed to push to GitHub!"
        exit 1
    fi
else
    print_info "Changes committed locally. Use 'git push' to push to GitHub."
fi

print_info "============================================"
print_info "Done!"
print_info "============================================"

