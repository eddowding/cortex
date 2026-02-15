#!/usr/bin/env bash
# Session initialization hook — surfaces priorities at Claude Code start
# Configured in settings.json as a SessionStart hook

VAULT_PATH="${VAULT_PATH:-$(pwd)}"
TODAY=$(date +%Y-%m-%d)
DAY_OF_WEEK=$(date +%A)

# First-run detection
if [ -f "$VAULT_PATH/FIRST_RUN" ]; then
    cat <<'WELCOME'

Welcome to Cortex — your AI Chief of Staff.

  Your command center:

  Cockpit/
    Chief-of-Staff.md  ← your context (AI reads this first)
    Daily-Briefing.md  ← today's focus
    This-Week.md       ← sprint view
    Rules.md           ← your operating principles

  Run /onboard to set up your command center (5 minutes).
  After that, try /briefing to start your first daily routine.

WELCOME
    exit 0
fi

# Verify vault structure
if [ ! -f "$VAULT_PATH/Cockpit/Chief-of-Staff.md" ]; then
    echo "Session: $TODAY ($DAY_OF_WEEK)"
    exit 0
fi

echo "Session: $TODAY ($DAY_OF_WEEK)"

# Surface current focus from Chief-of-Staff.md
FOCUS=$(grep -A 1 "^\*\*Priority 1" "$VAULT_PATH/Cockpit/Chief-of-Staff.md" 2>/dev/null | tail -1 | sed 's/^[[:space:]]*//')
if [ -n "$FOCUS" ] && [ "$FOCUS" != "- **Priority 1:**" ]; then
    echo "  Focus: $FOCUS"
fi

# Active project count
if [ -d "$VAULT_PATH/Projects" ]; then
    PROJECT_COUNT=$(/usr/bin/find "$VAULT_PATH/Projects" -maxdepth 2 -name "README.md" 2>/dev/null | wc -l | tr -d ' ')
    if [ "$PROJECT_COUNT" -gt 0 ]; then
        echo "  Projects: $PROJECT_COUNT active"
    fi
fi

# Days since last briefing
if [ -f "$VAULT_PATH/Cockpit/Daily-Briefing.md" ]; then
    LAST_DATE=$(grep -oE '[0-9]{4}-[0-9]{2}-[0-9]{2}' "$VAULT_PATH/Cockpit/Daily-Briefing.md" | head -1)
    if [ -n "$LAST_DATE" ] && [ "$LAST_DATE" != "$TODAY" ]; then
        if date -j -f "%Y-%m-%d" "$LAST_DATE" +%s >/dev/null 2>&1; then
            LAST_EPOCH=$(date -j -f "%Y-%m-%d" "$LAST_DATE" +%s 2>/dev/null)
            NOW_EPOCH=$(date +%s)
        else
            LAST_EPOCH=$(date -d "$LAST_DATE" +%s 2>/dev/null)
            NOW_EPOCH=$(date +%s)
        fi
        if [ -n "$LAST_EPOCH" ] && [ -n "$NOW_EPOCH" ]; then
            DAYS_SINCE=$(( (NOW_EPOCH - LAST_EPOCH) / 86400 ))
            if [ "$DAYS_SINCE" -gt 1 ]; then
                echo "  Briefing: ${DAYS_SINCE}d ago — run /briefing"
            fi
        fi
    fi
fi

# Day-specific nudges
case "$DAY_OF_WEEK" in
    Monday)  echo "  Tip: Check /briefing for the week ahead" ;;
    Friday)  echo "  Tip: Run /weekly-review before the weekend" ;;
    Sunday)  echo "  Tip: Light day — check /status on hot projects" ;;
esac

# Overdue tasks warning (check This-Week.md for overdue markers)
OVERDUE_COUNT=$(grep -c "overdue\|OVERDUE" "$VAULT_PATH/Cockpit/This-Week.md" 2>/dev/null || echo 0)
if [ "$OVERDUE_COUNT" -gt 0 ]; then
    echo "  Warning: $OVERDUE_COUNT overdue items — run /slipping"
fi
