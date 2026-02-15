---
type: cockpit
status: active
date: {SETUP_DATE}
---

# Chief of Staff - Auto-Load Memory

{SYSTEM_NAME}'s command center. Claude reads this at session start to understand current priorities and context.

---

## Profile

- **Name:** {USER_NAME}
- **Email:** {USER_EMAIL}
- **Location:** {USER_LOCATION} ({USER_TIMEZONE})
- **Role:** {USER_ROLE}
- **Teams:** <!-- Add your team/work structure here -->

---

## AI Working Context

*High-utility facts (50%+) - auto-loaded every conversation*

### Current Focus
<!-- Update this regularly with your top 3-5 priorities -->
- **Priority 1:**
- **Priority 2:**
- **Priority 3:**

### Priority Framework
<!-- Define your personal priority hierarchy -->
1. **Family** - Non-negotiable
2. **Primary Venture** - Main focus
3. **Active Clients** - Commitments
4. **Strategic** - Long-term plays

### Working Preferences
- Prefers concise, actionable communication
- Uses {TASK_MANAGER} for personal tasks (tasks tagged `#{TASK_TAG}` = Claude can execute autonomously)
- Commit only when given express permission
- Read files before proposing edits (never speculate on unread code)

### Active Ventures
| Venture | Focus | Status |
|---------|-------|--------|
| <!-- Add your ventures/projects here --> | | |

### Active Clients
| Client | Scope | Status |
|--------|-------|--------|
| <!-- Add your clients here --> | | |

### Hot Projects
<!-- Updated automatically by /briefing -->

---

## Frequently Useful References

*25%+ utility topics - link here, detail in topics/*

- `memory/topics/` - Create topic files for detailed context on specific subjects

---

## Watch Folders (Session Scan)

Scan these for recent activity. Exclude paths containing `_archive` or `Archive`.

- `Projects/` - All active projects
- `Clients/` - Paid work
- `Cockpit/` - Control files

---

## Project Standards

**Structure:** All projects are folders (even if only one file). Never create `ProjectName.md` - always `ProjectName/README.md`.

Every project folder should have:
- `README.md` with current status and next actions
- **Timestamp at bottom**: `*Last updated: YYYY-MM-DD*`
- Clear goal: becoming a client/business OR personal project
- Tasks synced to {TASK_MANAGER}

**README Staleness Rule:** If files in a project folder are newer than the README timestamp, the README is stale and must be updated before reporting project status.

---

## Pending Decisions

> See [[Pending-Decisions]] for items needing your input

---

*Last scanned: {SETUP_DATE}*
