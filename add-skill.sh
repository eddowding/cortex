#!/usr/bin/env bash
# =============================================================================
# Add Custom Skill
# =============================================================================
# Create a new custom skill from template and wire the command symlink.
#
# Usage: ./add-skill.sh <category> <skill-name>
# Example: ./add-skill.sh thinking first-principles
# =============================================================================

set -euo pipefail

# Colors
if [[ -t 1 ]] && command -v tput &>/dev/null && [[ $(tput colors 2>/dev/null || echo 0) -ge 8 ]]; then
  BOLD=$(tput bold) RESET=$(tput sgr0) GREEN=$(tput setaf 2)
  RED=$(tput setaf 1) YELLOW=$(tput setaf 3) CYAN=$(tput setaf 6)
else
  BOLD="" RESET="" GREEN="" RED="" YELLOW="" CYAN=""
fi

error()   { echo "${RED}[err]${RESET}  $*" >&2; }
success() { echo "${GREEN}[ok]${RESET}   $*"; }
warn()    { echo "${YELLOW}[warn]${RESET} $*"; }
info()    { echo "${CYAN}[info]${RESET} $*"; }

# Validate arguments
if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <category> <skill-name>"
  echo ""
  echo "Create a new custom skill and wire it for Claude Code discovery."
  echo ""
  echo "Examples:"
  echo "  $0 thinking first-principles"
  echo "  $0 coding test-generator"
  echo "  $0 operations deploy-checklist"
  exit 1
fi

CATEGORY="$1"
SKILL_NAME="$2"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DIR="$SCRIPT_DIR/vault/Operations/Claude/skills"
COMMANDS_DIR="$SCRIPT_DIR/vault/Operations/Claude/commands"
SKILL_PATH="$SKILLS_DIR/$CATEGORY/$SKILL_NAME"

# Validate skill name (lowercase, hyphens, no special chars)
if [[ ! "$SKILL_NAME" =~ ^[a-z0-9][a-z0-9-]*[a-z0-9]$ ]] && [[ ! "$SKILL_NAME" =~ ^[a-z0-9]$ ]]; then
  error "Invalid skill name: $SKILL_NAME"
  echo "  Use lowercase letters, numbers, and hyphens (e.g., 'my-skill')"
  exit 1
fi

# Check if skills directory exists
if [[ ! -d "$SKILLS_DIR" ]]; then
  error "Skills directory not found: $SKILLS_DIR"
  echo "  Run ./setup.sh first to initialize Cortex."
  exit 1
fi

# Check category exists, offer to create
if [[ ! -d "$SKILLS_DIR/$CATEGORY" ]]; then
  echo "  Category '$CATEGORY' doesn't exist."
  echo ""
  echo "  Available categories:"
  ls -1 "$SKILLS_DIR" | sed 's/^/    /'
  echo ""
  read -rp "  Create new category '$CATEGORY'? [y/N] " -n 1 reply
  echo
  if [[ "$reply" =~ ^[Yy]$ ]]; then
    mkdir -p "$SKILLS_DIR/$CATEGORY"
    success "Created category: $CATEGORY"
  else
    exit 1
  fi
fi

# Check skill doesn't already exist
if [[ -d "$SKILL_PATH" ]]; then
  error "Skill already exists at: $SKILL_PATH"
  echo "  Edit it: $SKILL_PATH/SKILL.md"
  exit 1
fi

# Build a title from the skill name (capitalize words)
TITLE=$(echo "$SKILL_NAME" | tr '-' ' ' | awk '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) tolower(substr($i,2))}1')

# Create skill directory and SKILL.md from template
mkdir -p "$SKILL_PATH"
cat > "$SKILL_PATH/SKILL.md" << EOF
---
name: $SKILL_NAME
description: "Brief description of what this skill does"
---

# $TITLE

## [GOAL]

What this skill accomplishes.

## [PROCESS]

### Step 1:

### Step 2:

### Step 3:

## [IMPORTANT]

- Key constraints or rules
EOF

# Create command symlink
if [[ ! -d "$COMMANDS_DIR" ]]; then
  mkdir -p "$COMMANDS_DIR"
fi

(cd "$COMMANDS_DIR" && ln -sf "../skills/$CATEGORY/$SKILL_NAME/SKILL.md" "$SKILL_NAME.md")

echo ""
success "Created: $SKILL_PATH/SKILL.md"
success "Linked:  $COMMANDS_DIR/$SKILL_NAME.md"
echo ""
echo "  Available immediately as ${BOLD}/$SKILL_NAME${RESET} in Claude Code."
echo "  Edit the SKILL.md to define your skill's behavior."
