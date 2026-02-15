#!/usr/bin/env bash
# Skill discovery hook — surfaces available commands when user asks for help
# Configured in settings.json as a UserPromptSubmit hook

USER_PROMPT="${1:-}"

# Only trigger on help-related queries
if echo "$USER_PROMPT" | grep -qiE '(what (can|skills|commands)|help|available|how do i|what do you)'; then
    echo "Available skills: /briefing /email /onboard /sounding-board-mode /consult /triage /weekly-review /meeting-prep /commit /status /do /draft-email /journal /web-researcher — run /list-extensions for full list"
fi
