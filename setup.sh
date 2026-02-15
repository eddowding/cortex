#!/usr/bin/env bash
# =============================================================================
# Cortex Setup Wizard
# =============================================================================
# Interactive setup for Cortex — your AI Chief of Staff system.
# Safe to re-run. Idempotent. macOS + Linux.
#
# Usage: ./setup.sh
# =============================================================================

set -euo pipefail

# ---------------------------------------------------------------------------
# Colors & formatting
# ---------------------------------------------------------------------------
if [[ -t 1 ]] && command -v tput &>/dev/null && [[ $(tput colors 2>/dev/null || echo 0) -ge 8 ]]; then
  BOLD=$(tput bold)
  RESET=$(tput sgr0)
  RED=$(tput setaf 1)
  GREEN=$(tput setaf 2)
  YELLOW=$(tput setaf 3)
  CYAN=$(tput setaf 6)
else
  BOLD="" RESET="" RED="" GREEN="" YELLOW="" CYAN=""
fi

# ---------------------------------------------------------------------------
# Globals
# ---------------------------------------------------------------------------
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VAULT_DIR="$SCRIPT_DIR/vault"
CONFIG_FILE="$SCRIPT_DIR/.cortex-config"
PLACEHOLDERS_FILE="$SCRIPT_DIR/config/placeholders.json"
TIERS_FILE="$SCRIPT_DIR/config/tiers.json"
OS="$(uname -s)"

# Counters for summary
SKILLS_LINKED=0
AGENTS_LINKED=0
RULES_LINKED=0

# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------
info()    { echo "${CYAN}[info]${RESET} $*"; }
success() { echo "${GREEN}[ok]${RESET}   $*"; }
warn()    { echo "${YELLOW}[warn]${RESET} $*"; }
error()   { echo "${RED}[err]${RESET}  $*"; }
header()  { echo ""; echo "${BOLD}=== Phase $1: $2 ===${RESET}"; echo ""; }

# Portable sed -i (macOS vs Linux)
sedi() {
  if [[ "$OS" == "Darwin" ]]; then
    sed -i '' "$@"
  else
    sed -i "$@"
  fi
}

# Escape a string for use as sed replacement (handles /, &, \)
sed_escape() {
  printf '%s' "$1" | sed -e 's/[\/&\\]/\\&/g'
}

# Read a config value from .cortex-config (key=value format)
config_get() {
  local key="$1"
  if [[ -f "$CONFIG_FILE" ]]; then
    grep -m1 "^${key}=" "$CONFIG_FILE" 2>/dev/null | cut -d= -f2- || true
  fi
}

# Write a config value to .cortex-config
config_set() {
  local key="$1" value="$2"
  if [[ -f "$CONFIG_FILE" ]] && grep -q "^${key}=" "$CONFIG_FILE" 2>/dev/null; then
    sedi "s|^${key}=.*|${key}=${value}|" "$CONFIG_FILE"
  else
    echo "${key}=${value}" >> "$CONFIG_FILE"
  fi
}

# Prompt for a value, showing existing value if re-running
prompt_value() {
  local key="$1" prompt_text="$2" default="$3" required="$4"
  local existing
  existing=$(config_get "$key")

  if [[ -n "$existing" ]]; then
    read -rp "  $prompt_text [${existing}]: " value
    value="${value:-$existing}"
  elif [[ -n "$default" ]]; then
    read -rp "  $prompt_text [${default}]: " value
    value="${value:-$default}"
  else
    read -rp "  $prompt_text: " value
  fi

  if [[ "$required" == "true" && -z "$value" ]]; then
    error "This field is required."
    prompt_value "$key" "$prompt_text" "$default" "$required"
    return
  fi

  config_set "$key" "$value"
  eval "${key}=\"\$value\""
}

# ---------------------------------------------------------------------------
# Phase 1: Prerequisites Check
# ---------------------------------------------------------------------------
phase_prerequisites() {
  header 1 "Prerequisites Check"

  local missing_required=0
  local missing_optional=()

  # Required: claude CLI
  if command -v claude &>/dev/null; then
    success "claude CLI found: $(command -v claude)"
  else
    warn "claude CLI (Claude Code) not found"
    echo "       Install: https://docs.anthropic.com/en/docs/claude-code"
    missing_required=1
  fi

  # Required: node 18+
  if command -v node &>/dev/null; then
    local node_ver
    node_ver=$(node --version | sed 's/v//' | cut -d. -f1)
    if [[ "$node_ver" -ge 18 ]]; then
      success "Node.js found: $(node --version)"
    else
      warn "Node.js $(node --version) is below v18 — please upgrade"
      missing_required=1
    fi
  else
    warn "Node.js not found — required for community skills"
    echo "       Install: https://nodejs.org/"
    missing_required=1
  fi

  # Required: git
  if command -v git &>/dev/null; then
    success "git found: $(git --version | head -1)"
  else
    warn "git not found"
    echo "       Install: https://git-scm.com/"
    missing_required=1
  fi

  # Required: npx
  if command -v npx &>/dev/null; then
    success "npx found: $(command -v npx)"
  else
    warn "npx not found (usually comes with Node.js)"
    missing_required=1
  fi

  # Optional: super-mcp
  if [[ -f "$HOME/.super-mcp/config.json" ]]; then
    success "super-mcp config found"
  elif command -v super-mcp &>/dev/null; then
    success "super-mcp CLI found"
  else
    missing_optional+=("super-mcp — MCP tool bridge for Claude Code")
    warn "super-mcp not found"
    echo "       Install: npm install -g super-mcp"
    echo "       Docs: https://github.com/nichochar/super-mcp"
  fi

  # Optional: obsidian
  if [[ "$OS" == "Darwin" ]] && [[ -d "/Applications/Obsidian.app" ]]; then
    success "Obsidian found"
  elif command -v obsidian &>/dev/null; then
    success "Obsidian found"
  else
    missing_optional+=("Obsidian — recommended for vault browsing")
    info "Obsidian not found (optional — recommended for browsing your vault)"
    echo "       Download: https://obsidian.md/"
  fi

  # Claude Code plugins check
  echo ""
  info "Checking Claude Code plugins..."
  local plugins_missing=()
  local plugins_missing_tech=()
  if command -v claude &>/dev/null; then
    local plugin_list
    plugin_list=$(claude plugins list 2>/dev/null || echo "")
    # Both tiers
    for plugin in scheduler claude-md-management; do
      if echo "$plugin_list" | grep -qi "$plugin" 2>/dev/null; then
        success "Plugin: $plugin"
      else
        plugins_missing+=("$plugin")
        warn "Plugin not installed: $plugin"
      fi
    done
    # Tech tier only
    for plugin in nextjs-vercel-pro performance-optimizer vercel; do
      if echo "$plugin_list" | grep -qi "$plugin" 2>/dev/null; then
        success "Plugin: $plugin (tech tier)"
      else
        plugins_missing_tech+=("$plugin")
      fi
    done
    if [[ ${#plugins_missing_tech[@]} -gt 0 ]]; then
      info "Tech tier plugins available: ${plugins_missing_tech[*]}"
    fi
  else
    info "Skipping plugin check (claude CLI not installed)"
  fi

  # Store plugins_missing for summary
  if [[ ${#plugins_missing[@]} -gt 0 ]]; then
    config_set "MISSING_PLUGINS" "$(IFS=,; echo "${plugins_missing[*]}")"
  else
    config_set "MISSING_PLUGINS" ""
  fi
  if [[ ${#plugins_missing_tech[@]} -gt 0 ]]; then
    config_set "MISSING_PLUGINS_TECH" "$(IFS=,; echo "${plugins_missing_tech[*]}")"
  else
    config_set "MISSING_PLUGINS_TECH" ""
  fi

  echo ""
  if [[ "$missing_required" -eq 1 ]]; then
    warn "Some required tools are missing. Setup will continue, but features may not work."
  fi
  if [[ ${#missing_optional[@]} -gt 0 ]]; then
    info "Optional tools missing: ${#missing_optional[@]}. You can install them later."
  fi
}

# ---------------------------------------------------------------------------
# Phase 2: User Profile
# ---------------------------------------------------------------------------
phase_profile() {
  header 2 "User Profile"

  info "Tell us about yourself. Press Enter to keep existing values."
  echo ""

  prompt_value "USER_NAME"     "Full name"                                    ""         "true"
  prompt_value "USER_EMAIL"    "Primary email"                                ""         "true"
  prompt_value "USER_LOCATION" "Location (city, country)"                     ""         "true"

  # Timezone with validation
  while true; do
    prompt_value "USER_TIMEZONE" "Timezone (IANA, e.g. Europe/London)" "" "true"
    # Validate timezone — check if the zone file exists
    if [[ -f "/usr/share/zoneinfo/$USER_TIMEZONE" ]] || \
       python3 -c "import zoneinfo; zoneinfo.ZoneInfo('$USER_TIMEZONE')" 2>/dev/null; then
      break
    else
      warn "Invalid timezone: $USER_TIMEZONE"
      echo "       Examples: America/New_York, Europe/London, Asia/Tokyo, Australia/Sydney"
      config_set "USER_TIMEZONE" ""
    fi
  done

  prompt_value "USER_ROLE"     "Your role (e.g., founder, consultant, engineer)" "" "true"
  prompt_value "USER_LANGUAGE" "Language preference"                          "English"  "false"
  prompt_value "SYSTEM_NAME"   "System name"                                 "Cortex"   "false"
  prompt_value "TASK_MANAGER"  "Task manager (e.g., TickTick, Todoist)"      "TickTick" "false"
  prompt_value "TASK_TAG"      "Tag for AI-executable tasks"                 "cortex"   "false"

  # Computed values
  VAULT_PATH="$SCRIPT_DIR"
  SETUP_DATE="$(date +%Y-%m-%d)"
  config_set "VAULT_PATH" "$VAULT_PATH"
  config_set "SETUP_DATE" "$SETUP_DATE"

  echo ""
  success "Profile saved."
}

# ---------------------------------------------------------------------------
# Phase 3: Tier Selection
# ---------------------------------------------------------------------------
phase_tier() {
  header 3 "Tier Selection"

  local existing_tier
  existing_tier=$(config_get "TIER")

  echo "  Choose your tier:"
  echo ""
  echo "    ${BOLD}1) Consultant${RESET}"
  echo "       Operations, meetings, email triage, project management, strategic thinking."
  echo "       Includes: ~20 skills, 2 agents"
  echo "       Best for: Consultants, founders, managers, anyone managing work + life"
  echo ""
  echo "    ${BOLD}2) Tech${RESET}"
  echo "       Everything in Consultant PLUS coding workflows, dev agents, engineering rules."
  echo "       Includes: ~24+ skills, 13+ agents, 7 coding rules, community skills support"
  echo "       Best for: Developers, technical founders, engineering managers"
  echo ""

  if [[ -n "$existing_tier" ]]; then
    local tier_num
    [[ "$existing_tier" == "consultant" ]] && tier_num="1" || tier_num="2"
    read -rp "  Enter choice [1/2] (current: $existing_tier): " choice
    choice="${choice:-$tier_num}"
  else
    read -rp "  Enter choice [1/2]: " choice
  fi

  case "$choice" in
    1) TIER="consultant" ;;
    2) TIER="tech" ;;
    *)
      warn "Invalid choice. Defaulting to 'consultant'."
      TIER="consultant"
      ;;
  esac

  config_set "TIER" "$TIER"
  success "Tier set to: $TIER"
}

# ---------------------------------------------------------------------------
# Phase 4: Template Rendering
# ---------------------------------------------------------------------------
phase_render() {
  header 4 "Template Rendering"

  info "Replacing placeholders in vault files..."

  # Placeholder keys and values (parallel arrays for bash 3 compat)
  local placeholder_keys=(
    USER_NAME USER_EMAIL USER_LOCATION USER_TIMEZONE USER_ROLE
    USER_LANGUAGE SYSTEM_NAME VAULT_PATH TASK_MANAGER TASK_TAG SETUP_DATE
  )
  local placeholder_vals=(
    "$USER_NAME" "$USER_EMAIL" "$USER_LOCATION" "$USER_TIMEZONE" "$USER_ROLE"
    "$USER_LANGUAGE" "$SYSTEM_NAME" "$VAULT_PATH" "$TASK_MANAGER" "$TASK_TAG" "$SETUP_DATE"
  )

  local file_count=0

  # Process all .md files in vault/
  while IFS= read -r -d '' file; do
    local changed=false
    local i

    for i in "${!placeholder_keys[@]}"; do
      local key="${placeholder_keys[$i]}"
      local escaped_val
      escaped_val=$(sed_escape "${placeholder_vals[$i]}")
      if grep -q "{${key}}" "$file" 2>/dev/null; then
        sedi "s/{${key}}/${escaped_val}/g" "$file"
        changed=true
      fi
    done

    # Process tier conditional blocks
    if grep -q "<!-- TIER:" "$file" 2>/dev/null; then
      if [[ "$TIER" == "consultant" ]]; then
        # Remove TECH blocks entirely (markers + content)
        # Use perl for multiline — sed struggles with multiline on macOS
        if command -v perl &>/dev/null; then
          perl -0777 -i -pe 's/<!-- TIER:TECH -->.*?<!-- \/TIER:TECH -->\n?//gs' "$file"
        fi
        # Remove CONSULTANT markers but keep content
        sedi '/<!-- TIER:CONSULTANT -->/d' "$file"
        sedi '/<!-- \/TIER:CONSULTANT -->/d' "$file"
      else
        # Tech tier: remove CONSULTANT blocks entirely
        if command -v perl &>/dev/null; then
          perl -0777 -i -pe 's/<!-- TIER:CONSULTANT -->.*?<!-- \/TIER:CONSULTANT -->\n?//gs' "$file"
        fi
        # Remove TECH markers but keep content
        sedi '/<!-- TIER:TECH -->/d' "$file"
        sedi '/<!-- \/TIER:TECH -->/d' "$file"
      fi
      changed=true
    fi

    if [[ "$changed" == "true" ]]; then
      file_count=$((file_count + 1))
    fi
  done < <(find "$VAULT_DIR" -name "*.md" -type f -print0)

  success "Processed $file_count files."
}

# ---------------------------------------------------------------------------
# Phase 5: Symlink Setup
# ---------------------------------------------------------------------------
phase_symlinks() {
  header 5 "Symlink Setup"

  local claude_dir="$HOME/.claude"

  # Ensure ~/.claude exists
  mkdir -p "$claude_dir"

  # Backup existing items
  info "Backing up existing Claude Code configuration..."
  for item in commands agents skills rules CLAUDE.md settings.json; do
    if [[ -e "$claude_dir/$item" ]] || [[ -L "$claude_dir/$item" ]]; then
      local backup_name="${item}.backup.$(date +%s)"
      mv "$claude_dir/$item" "$claude_dir/$backup_name"
      info "  Backed up $item -> $backup_name"
    fi
  done

  # Create directory symlinks
  info "Creating symlinks..."

  ln -s "$VAULT_DIR/Operations/Claude/commands" "$claude_dir/commands"
  success "  commands -> vault/Operations/Claude/commands"

  ln -s "$VAULT_DIR/Operations/Claude/agents" "$claude_dir/agents"
  success "  agents -> vault/Operations/Claude/agents"

  ln -s "$VAULT_DIR/Operations/Claude/skills" "$claude_dir/skills"
  success "  skills -> vault/Operations/Claude/skills"

  # CLAUDE.md symlink (if it exists in vault)
  if [[ -f "$VAULT_DIR/Operations/Claude/CLAUDE.md" ]]; then
    ln -s "$VAULT_DIR/Operations/Claude/CLAUDE.md" "$claude_dir/CLAUDE.md"
    success "  CLAUDE.md -> vault/Operations/Claude/CLAUDE.md"
  fi

  # settings.json (copy, not symlink — user may customise)
  if [[ -f "$VAULT_DIR/Operations/Claude/settings.json" ]]; then
    cp "$VAULT_DIR/Operations/Claude/settings.json" "$claude_dir/settings.json"
    success "  settings.json copied to ~/.claude/"
  fi

  # CLAUDE.local.md — upgrade-safe personal overrides
  if [[ ! -f "$claude_dir/CLAUDE.local.md" ]]; then
    if [[ -f "$VAULT_DIR/Operations/Claude/CLAUDE.local.md.template" ]]; then
      cp "$VAULT_DIR/Operations/Claude/CLAUDE.local.md.template" "$claude_dir/CLAUDE.local.md"
      success "  CLAUDE.local.md created (your personal overrides — upgrades won't touch it)"
    fi
  else
    info "  CLAUDE.local.md already exists — skipping (your customisations are safe)"
  fi

  # Rules (tech tier only)
  if [[ "$TIER" == "tech" ]]; then
    if [[ -d "$VAULT_DIR/Operations/Claude/rules" ]]; then
      ln -s "$VAULT_DIR/Operations/Claude/rules" "$claude_dir/rules"
      success "  rules -> vault/Operations/Claude/rules"
    fi
  fi

  # Make hooks executable
  if [[ -d "$VAULT_DIR/Operations/Claude/hooks" ]]; then
    chmod +x "$VAULT_DIR/Operations/Claude/hooks/"*.sh 2>/dev/null
    success "  hooks made executable"
  fi

  # Create per-skill command symlinks
  echo ""
  info "Linking skill commands..."

  local commands_dir="$VAULT_DIR/Operations/Claude/commands"
  local skills_dir="$VAULT_DIR/Operations/Claude/skills"

  # Read enabled categories for the selected tier
  local categories
  if command -v python3 &>/dev/null; then
    categories=$(python3 -c "
import json, sys
with open('$TIERS_FILE') as f:
    data = json.load(f)
cats = data['tiers']['$TIER']['skill_categories']
print('\n'.join(cats))
")
  else
    # Fallback: parse with grep/sed (less robust but works)
    if [[ "$TIER" == "tech" ]]; then
      categories="thinking documentation memory research system operations meetings personal tasks coding"
    else
      categories="thinking documentation memory research system operations meetings personal tasks"
    fi
  fi

  SKILLS_LINKED=0
  while IFS= read -r category; do
    [[ -z "$category" ]] && continue
    local cat_dir="$skills_dir/$category"
    [[ -d "$cat_dir" ]] || continue

    for skill_dir in "$cat_dir"/*/; do
      [[ -d "$skill_dir" ]] || continue
      local skill_name
      skill_name=$(basename "$skill_dir")
      local skill_file="$skill_dir/SKILL.md"

      if [[ -f "$skill_file" ]]; then
        (cd "$commands_dir" && ln -sf "../skills/$category/$skill_name/SKILL.md" "$skill_name.md")
        SKILLS_LINKED=$((SKILLS_LINKED + 1))
      fi
    done
  done <<< "$categories"

  success "Linked $SKILLS_LINKED skill commands."

  # Count agents and rules
  AGENTS_LINKED=$(find "$VAULT_DIR/Operations/Claude/agents" -name "*.md" -type f 2>/dev/null | wc -l | tr -d ' ')
  if [[ "$TIER" == "tech" ]] && [[ -d "$VAULT_DIR/Operations/Claude/rules" ]]; then
    RULES_LINKED=$(find "$VAULT_DIR/Operations/Claude/rules" -name "*.md" -type f 2>/dev/null | wc -l | tr -d ' ')
  else
    RULES_LINKED=0
  fi
}

# ---------------------------------------------------------------------------
# Phase 6: MCP Guidance
# ---------------------------------------------------------------------------
phase_mcp() {
  header 6 "MCP Services"

  info "Cortex works best with MCP (Model Context Protocol) services."
  echo "  These let Claude Code interact with your tools directly."
  echo ""

  local has_supermcp=false
  if [[ -f "$HOME/.super-mcp/config.json" ]]; then
    has_supermcp=true
    success "super-mcp config found at ~/.super-mcp/config.json"
  else
    warn "No super-mcp config found."
    echo ""
    read -rp "  Create a starter ~/.super-mcp/config.json? [y/N] " create_config
    if [[ "$create_config" =~ ^[Yy]$ ]]; then
      mkdir -p "$HOME/.super-mcp"
      cat > "$HOME/.super-mcp/config.json" << 'MCPEOF'
{
  "packages": {}
}
MCPEOF
      success "Created ~/.super-mcp/config.json"
      has_supermcp=true
    fi
  fi

  echo ""
  echo "  ${BOLD}Recommended MCP services:${RESET}"
  echo ""
  echo "    ${BOLD}Both tiers:${RESET}"
  echo "    - Gmail        — Email management"
  echo "    - TickTick     — Task sync (or your preferred task manager)"
  echo "    - Exa          — Web search"
  echo ""

  if [[ "$TIER" == "tech" ]]; then
    echo "    ${BOLD}Tech tier (additional):${RESET}"
    echo "    - GitHub       — Repository & issue management"
    echo "    - Vercel       — Deployments & domains"
    echo "    - Supabase     — Database operations"
    echo ""
  fi

  echo "  Configure these in ~/.super-mcp/config.json"
  echo "  Docs: https://github.com/nichochar/super-mcp"
  echo ""

  read -rp "  Press Enter to continue..." _
}

# ---------------------------------------------------------------------------
# Phase 7: Secrets Management
# ---------------------------------------------------------------------------
phase_secrets() {
  header 7 "Secrets Management"

  echo "  How do you want to manage API credentials?"
  echo ""
  echo "    ${BOLD}1) ~/.secrets/ directory${RESET} (Simple)"
  echo "       Shell export files sourced when needed."
  echo ""
  echo "    ${BOLD}2) Bitwarden CLI${RESET} (More secure)"
  echo "       Credentials stored in Bitwarden vault."
  echo ""
  echo "    ${BOLD}3) Skip${RESET} (Configure later)"
  echo ""

  read -rp "  Enter choice [1/2/3]: " secrets_choice

  case "$secrets_choice" in
    1)
      if [[ ! -d "$HOME/.secrets" ]]; then
        mkdir -p "$HOME/.secrets"
        chmod 700 "$HOME/.secrets"
        success "Created ~/.secrets/ with permissions 700"
      else
        success "~/.secrets/ already exists"
      fi
      echo ""
      info "Add credentials as shell files, e.g.:"
      echo "    echo 'export GMAIL_API_KEY=your-key' > ~/.secrets/gmail"
      echo "    source ~/.secrets/gmail"
      ;;
    2)
      if command -v bw &>/dev/null; then
        success "Bitwarden CLI found"
      else
        warn "Bitwarden CLI (bw) not found"
        echo "       Install: https://bitwarden.com/help/cli/"
      fi
      info "Configure your credentials in Bitwarden and reference them in scripts."
      ;;
    3)
      info "Skipping secrets setup. You can configure this later."
      ;;
    *)
      info "Skipping secrets setup."
      ;;
  esac

  config_set "SECRETS_METHOD" "${secrets_choice:-3}"
}

# ---------------------------------------------------------------------------
# Phase 8: Summary
# ---------------------------------------------------------------------------
phase_summary() {
  header 8 "Summary"

  local missing_plugins
  missing_plugins=$(config_get "MISSING_PLUGINS")

  echo "  ${BOLD}============================================${RESET}"
  echo "    ${BOLD}${SYSTEM_NAME} Setup Complete!${RESET}"
  echo "  ${BOLD}============================================${RESET}"
  echo ""
  echo "  Profile:  ${USER_NAME} (${USER_EMAIL})"
  echo "  Location: ${USER_LOCATION} (${USER_TIMEZONE})"
  echo "  Tier:     ${TIER}"
  echo "  Vault:    ${VAULT_PATH}"
  echo ""
  echo "  Skills linked: ${SKILLS_LINKED}"
  echo "  Agents:        ${AGENTS_LINKED}"
  if [[ "$TIER" == "tech" ]]; then
    echo "  Rules:         ${RULES_LINKED}"
  fi
  echo "  Hooks:         session-init, auto-commit, skill-discovery"
  echo "  Settings:      ~/.claude/settings.json"
  if [[ -f "$HOME/.claude/CLAUDE.local.md" ]]; then
    echo "  Local config:  ~/.claude/CLAUDE.local.md (your overrides)"
  fi

  if [[ -n "$missing_plugins" ]]; then
    echo ""
    echo "  ${YELLOW}Missing plugins (install with):${RESET}"
    IFS=',' read -ra plugins <<< "$missing_plugins"
    for p in "${plugins[@]}"; do
      echo "    claude plugins install $p"
    done
  fi

  if [[ "$TIER" == "tech" ]]; then
    local missing_plugins_tech
    missing_plugins_tech=$(config_get "MISSING_PLUGINS_TECH")
    if [[ -n "$missing_plugins_tech" ]]; then
      echo ""
      echo "  ${YELLOW}Tech tier plugins (optional):${RESET}"
      IFS=',' read -ra tech_plugins <<< "$missing_plugins_tech"
      for p in "${tech_plugins[@]}"; do
        echo "    claude plugins install $p"
      done
    fi
  fi

  echo ""
  echo "  ${BOLD}Next steps:${RESET}"
  echo "    1. Open vault in Obsidian: File > Open Vault > ${VAULT_PATH}/vault"
  echo "    2. Start Claude Code and run: ${CYAN}/onboard${RESET}"
  echo "       This asks a few questions and sets up your command center (~5 min)"
  echo "    3. Then try: /briefing"
  if [[ "$TIER" == "tech" ]]; then
    echo "    4. Install community skills: npx skills find <query>"
    echo "       Then wire them: ./link-community-skill.sh <skill-name>"
  fi
  echo ""
  echo "  Run '${BOLD}./setup.sh${RESET}' again anytime to reconfigure."
  echo ""
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
main() {
  echo ""
  echo "${BOLD}============================================${RESET}"
  echo "  ${BOLD}Cortex Setup Wizard${RESET}"
  echo "  AI Chief of Staff — Personal Operations System"
  echo "${BOLD}============================================${RESET}"

  # Platform check
  case "$OS" in
    Darwin|Linux) ;;
    MINGW*|MSYS*|CYGWIN*)
      warn "Windows detected. Please use WSL (Windows Subsystem for Linux)."
      echo "       Install: https://learn.microsoft.com/en-us/windows/wsl/install"
      echo ""
      read -rp "  Continue anyway? [y/N] " cont
      [[ "$cont" =~ ^[Yy]$ ]] || exit 1
      ;;
  esac

  # Check we're in the right directory
  if [[ ! -f "$TIERS_FILE" ]] || [[ ! -f "$PLACEHOLDERS_FILE" ]]; then
    error "Config files not found. Run this script from the Cortex root directory."
    exit 1
  fi

  # Load existing config if re-running
  if [[ -f "$CONFIG_FILE" ]]; then
    info "Existing configuration found. Values will be shown as defaults."
    echo ""
  fi

  phase_prerequisites
  phase_profile
  phase_tier
  phase_render
  phase_symlinks
  phase_mcp
  phase_secrets
  phase_summary
}

main "$@"
