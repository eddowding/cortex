#!/usr/bin/env bash
# Auto-commit hook — commits vault changes after Write/Edit operations
# Configured in settings.json as a PostToolUse hook (matcher: Write|Edit)
# Set GIT_AUTO_COMMIT=true in settings.json to enable

VAULT_PATH="${VAULT_PATH:-$(pwd)}"
MODIFIED_FILE="${1:-unknown}"

# Only run if auto-commit is enabled
if [ "${GIT_AUTO_COMMIT}" != "true" ]; then
    exit 0
fi

cd "$VAULT_PATH" || exit 0

# Must be a git repository
if [ ! -d .git ]; then
    exit 0
fi

# Check if there are changes to commit
if git diff --quiet 2>/dev/null && git diff --staged --quiet 2>/dev/null && [ -z "$(git ls-files --others --exclude-standard 2>/dev/null)" ]; then
    exit 0
fi

# Generate commit message based on file location
TIMESTAMP=$(date +"%Y-%m-%d %H:%M")
RELATIVE_FILE=$(echo "$MODIFIED_FILE" | sed "s|$VAULT_PATH/||")

if [[ "$MODIFIED_FILE" == *"Cockpit"* ]]; then
    MSG="cockpit: update $(basename "$MODIFIED_FILE" .md) — $TIMESTAMP"
elif [[ "$MODIFIED_FILE" == *"Journal"* ]]; then
    MSG="journal: $(basename "$MODIFIED_FILE" .md)"
elif [[ "$MODIFIED_FILE" == *"Projects"* ]]; then
    PROJECT=$(echo "$MODIFIED_FILE" | sed 's|.*/Projects/\([^/]*\)/.*|\1|')
    MSG="project: update $PROJECT — $TIMESTAMP"
elif [[ "$MODIFIED_FILE" == *"Clients"* ]]; then
    CLIENT=$(echo "$MODIFIED_FILE" | sed 's|.*/Clients/\([^/]*\)/.*|\1|')
    MSG="client: update $CLIENT — $TIMESTAMP"
elif [[ "$MODIFIED_FILE" == *"Knowledge"* ]]; then
    MSG="knowledge: update $(basename "$MODIFIED_FILE" .md) — $TIMESTAMP"
else
    MSG="vault: update $RELATIVE_FILE — $TIMESTAMP"
fi

# Stage and commit
git add -A
git commit -m "$MSG" --quiet 2>/dev/null

if [ $? -eq 0 ]; then
    echo "Auto-committed: $MSG"
fi
