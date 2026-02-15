#!/usr/bin/env bash
# =============================================================================
# Cortex Upgrade
# =============================================================================
# Pull new skills, agents, and rules from upstream Cortex repo.
# Preserves user customizations in Cockpit/, Journal/, Projects/, etc.
#
# Usage: ./upgrade.sh
# =============================================================================

set -euo pipefail

# Colors
if [[ -t 1 ]] && command -v tput &>/dev/null && [[ $(tput colors 2>/dev/null || echo 0) -ge 8 ]]; then
  BOLD=$(tput bold) RESET=$(tput sgr0) RED=$(tput setaf 1)
  GREEN=$(tput setaf 2) YELLOW=$(tput setaf 3) CYAN=$(tput setaf 6)
else
  BOLD="" RESET="" RED="" GREEN="" YELLOW="" CYAN=""
fi

info()    { echo "${CYAN}[info]${RESET} $*"; }
success() { echo "${GREEN}[ok]${RESET}   $*"; }
warn()    { echo "${YELLOW}[warn]${RESET} $*"; }
error()   { echo "${RED}[err]${RESET}  $*"; }

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_FILE="$SCRIPT_DIR/.cortex-config"

# Verify we're in a git repo
if ! git -C "$SCRIPT_DIR" rev-parse --is-inside-work-tree &>/dev/null; then
  error "Not a git repository. Cannot upgrade."
  exit 1
fi

# Check for upstream remote
REMOTE=$(git -C "$SCRIPT_DIR" remote | head -1)
if [[ -z "$REMOTE" ]]; then
  error "No git remote configured. Add one with:"
  echo "  git remote add origin <cortex-repo-url>"
  exit 1
fi

info "Fetching from remote '$REMOTE'..."
git -C "$SCRIPT_DIR" fetch "$REMOTE"

# Get current and remote branch
BRANCH=$(git -C "$SCRIPT_DIR" rev-parse --abbrev-ref HEAD)
REMOTE_BRANCH="$REMOTE/$BRANCH"

# Check if there are updates
LOCAL_SHA=$(git -C "$SCRIPT_DIR" rev-parse HEAD)
REMOTE_SHA=$(git -C "$SCRIPT_DIR" rev-parse "$REMOTE_BRANCH" 2>/dev/null || echo "")

if [[ -z "$REMOTE_SHA" ]]; then
  error "Remote branch '$REMOTE_BRANCH' not found."
  exit 1
fi

if [[ "$LOCAL_SHA" == "$REMOTE_SHA" ]]; then
  success "Already up to date."
  exit 0
fi

# Show what changed
info "Changes available:"
git -C "$SCRIPT_DIR" log --oneline "$LOCAL_SHA..$REMOTE_SHA" | head -20
echo ""

# Check for local uncommitted changes
if ! git -C "$SCRIPT_DIR" diff --quiet 2>/dev/null || ! git -C "$SCRIPT_DIR" diff --cached --quiet 2>/dev/null; then
  warn "You have uncommitted changes. Stashing before merge..."
  git -C "$SCRIPT_DIR" stash push -m "cortex-upgrade-$(date +%s)"
  STASHED=true
else
  STASHED=false
fi

# Merge only Operations/Claude/ changes safely
info "Merging upstream changes..."
if git -C "$SCRIPT_DIR" merge "$REMOTE_BRANCH" --no-edit; then
  success "Merge complete."
else
  warn "Merge conflicts detected!"
  echo ""
  echo "  Conflicting files:"
  git -C "$SCRIPT_DIR" diff --name-only --diff-filter=U
  echo ""
  echo "  Resolve conflicts, then run: git add . && git commit"
  echo "  Your personal files (Cockpit/, Journal/, Projects/) are preserved."

  if [[ "$STASHED" == "true" ]]; then
    echo ""
    warn "Your stashed changes can be restored with: git stash pop"
  fi
  exit 1
fi

# Restore stash if we stashed
if [[ "$STASHED" == "true" ]]; then
  info "Restoring stashed changes..."
  git -C "$SCRIPT_DIR" stash pop || warn "Stash pop had conflicts — resolve manually with: git stash pop"
fi

# Re-run symlink setup if setup has been run before
if [[ -f "$CONFIG_FILE" ]]; then
  info "Re-linking skill commands..."
  TIER=$(grep "^TIER=" "$CONFIG_FILE" | cut -d= -f2-)
  VAULT_DIR="$SCRIPT_DIR/vault"
  TIERS_FILE="$SCRIPT_DIR/config/tiers.json"
  COMMANDS_DIR="$VAULT_DIR/Operations/Claude/commands"
  SKILLS_DIR="$VAULT_DIR/Operations/Claude/skills"

  # Get categories for tier
  local_categories=""
  if command -v python3 &>/dev/null; then
    local_categories=$(python3 -c "
import json
with open('$TIERS_FILE') as f:
    data = json.load(f)
cats = data['tiers']['$TIER']['skill_categories']
print('\n'.join(cats))
")
  fi

  if [[ -n "$local_categories" ]]; then
    count=0
    while IFS= read -r category; do
      [[ -z "$category" ]] && continue
      cat_dir="$SKILLS_DIR/$category"
      [[ -d "$cat_dir" ]] || continue
      for skill_dir in "$cat_dir"/*/; do
        [[ -d "$skill_dir" ]] || continue
        skill_name=$(basename "$skill_dir")
        if [[ -f "$skill_dir/SKILL.md" ]]; then
          (cd "$COMMANDS_DIR" && ln -sf "../skills/$category/$skill_name/SKILL.md" "$skill_name.md")
          count=$((count + 1))
        fi
      done
    done <<< "$local_categories"
    success "Re-linked $count skill commands."
  fi
fi

echo ""
success "Upgrade complete!"
echo "  Run './setup.sh' if you need to reconfigure settings."
