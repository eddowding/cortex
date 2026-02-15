#!/usr/bin/env bash
# =============================================================================
# Link Community Skill
# =============================================================================
# Wire a skills.sh community skill into Cortex command symlinks.
# Community skills are installed via: npx skills add owner/repo@skill -g -y
# They live at ~/.agents/skills/ and need a symlink in commands/ to be
# discoverable by Claude Code.
#
# Usage: ./link-community-skill.sh <skill-name>
# =============================================================================

set -euo pipefail

# Colors
if [[ -t 1 ]] && command -v tput &>/dev/null && [[ $(tput colors 2>/dev/null || echo 0) -ge 8 ]]; then
  GREEN=$(tput setaf 2) RED=$(tput setaf 1) YELLOW=$(tput setaf 3) RESET=$(tput sgr0)
else
  GREEN="" RED="" YELLOW="" RESET=""
fi

error() { echo "${RED}[err]${RESET}  $*" >&2; }
success() { echo "${GREEN}[ok]${RESET}   $*"; }
warn() { echo "${YELLOW}[warn]${RESET} $*"; }

# Validate arguments
if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <skill-name>"
  echo ""
  echo "Links a community skill from ~/.agents/skills/ into Cortex."
  echo ""
  echo "Example:"
  echo "  npx skills add vercel/next-best-practices -g -y"
  echo "  $0 next-best-practices"
  exit 1
fi

SKILL_NAME="$1"
AGENTS_DIR="$HOME/.agents/skills"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
COMMANDS_DIR="$SCRIPT_DIR/vault/Operations/Claude/commands"

# Check the community skills directory exists
if [[ ! -d "$AGENTS_DIR" ]]; then
  error "Community skills directory not found: $AGENTS_DIR"
  echo "  Install a skill first: npx skills add owner/repo@$SKILL_NAME -g -y"
  exit 1
fi

# Check the specific skill exists
if [[ ! -d "$AGENTS_DIR/$SKILL_NAME" ]]; then
  error "Skill '$SKILL_NAME' not found in $AGENTS_DIR/"
  echo ""
  echo "  Available community skills:"
  ls -1 "$AGENTS_DIR" 2>/dev/null | sed 's/^/    /' || echo "    (none installed)"
  echo ""
  echo "  Install it first: npx skills add owner/repo@$SKILL_NAME -g -y"
  exit 1
fi

# Check SKILL.md exists
if [[ ! -f "$AGENTS_DIR/$SKILL_NAME/SKILL.md" ]]; then
  error "No SKILL.md found in $AGENTS_DIR/$SKILL_NAME/"
  echo "  Contents of $AGENTS_DIR/$SKILL_NAME/:"
  ls -1 "$AGENTS_DIR/$SKILL_NAME" | sed 's/^/    /'
  exit 1
fi

# Check commands directory exists
if [[ ! -d "$COMMANDS_DIR" ]]; then
  error "Commands directory not found: $COMMANDS_DIR"
  echo "  Run ./setup.sh first to initialize Cortex."
  exit 1
fi

# Check for existing symlink
if [[ -L "$COMMANDS_DIR/$SKILL_NAME.md" ]]; then
  warn "Symlink already exists — updating."
fi

# Create symlink (absolute path required for community skills outside the repo)
ln -sf "$AGENTS_DIR/$SKILL_NAME/SKILL.md" "$COMMANDS_DIR/$SKILL_NAME.md"

success "Linked: /$SKILL_NAME -> $AGENTS_DIR/$SKILL_NAME/SKILL.md"
echo "  Available immediately as /$SKILL_NAME in Claude Code."
