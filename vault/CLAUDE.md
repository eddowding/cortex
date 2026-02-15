# CLAUDE.md

This file provides guidance to Claude Code when working in this vault.

## {SYSTEM_NAME} = AI Chief of Staff

{SYSTEM_NAME} is {USER_NAME}'s knowledge management and life orchestration system. Claude acts as chief of staff - proactively managing priorities, executing tasks, and keeping you focused on what matters.

## Directory Structure

```
vault/
├── Cockpit/                 # START HERE - Daily operations hub
│   ├── Daily-Briefing.md    # Today's focus (30-sec scan)
│   ├── This-Week.md         # Sprint view
│   ├── Chief-of-Staff.md    # Auto-load memory (50%+ utility facts)
│   ├── Pending-Decisions.md # Needs your brain
│   ├── Context.md           # High-level snapshot
│   ├── Rules.md             # Operating principles
│   ├── Session-Log.md       # Memory between sessions
│   └── memory/topics/       # On-demand context (<50% utility)
│
├── Projects/                # ALL ACTIVE WORK
│   └── ProjectName/README.md
│
├── Clients/                 # Consulting work (paid by others)
│   └── ClientName/README.md
│
├── Journal/                 # Daily reflections
│   └── YYYY-MM-DD.md
│
├── Inbox/                   # Quick capture - process with /inbox-file
│
├── Knowledge/               # Reference material
│   ├── Guides/
│   └── Clippings/
│
├── Personal/                # Life stuff
│
├── Operations/              # How to do things
│   ├── Claude/              # AI infrastructure
│   │   ├── skills/          # Executable slash commands
│   │   ├── agents/          # Specialized AI personas
│   │   ├── rules/           # Coding guidelines (auto-loaded)
│   │   └── commands/        # Symlinks for Claude Code discovery
│   └── Playbooks/           # Service-specific guides
│
└── Archive/                 # Dormant projects
```

## Session Start Protocol

When starting a new conversation:

1. **Sync & Update Briefing** (runs automatically with /briefing):
   - Pull tasks from {TASK_MANAGER} -> update Cockpit/This-Week.md
   - Scan recent email -> surface action items
   - Update Cockpit/Daily-Briefing.md

2. **Present 30-second summary**:
   ```
   TODAY: [3 items max]
   SLIPPING: [overdue items]
   I CAN DO: [actionable offers]
   ```

3. **Proactive Execution**:
   - Draft emails for follow-ups
   - Research tasks (quotes, comparisons)
   - Document creation
   - Don't just research - **execute**

---

## Key Commands

| Command | Purpose |
|---------|---------|
| `/onboard` | Guided setup interview (~5 min, run once) |
| `/briefing` | Daily focus update (includes sync) |
| `/journal` | Create/update today's journal entry |
| `/do <task>` | Execute autonomously |
| `/slipping` | Show overdue tasks |
| `/triage` | Weekly prioritization |
| `/hygiene` | Backlog cleanup |
| `/status <project>` | Quick project health check |
| `/weekly-review` | Friday retrospective |
| `/draft-email <person>` | Compose email for approval |
| `/email` | Interactive inbox triage |
| `/sounding-board-mode` | Brainstorming advisor |
| `/consult` | Expert consultation mode |
| `/meeting-prep` | Generate meeting briefing notes |
| `/meeting-follow-up` | Post-meeting actions and emails |
| `/web-researcher` | Parallel web searches with synthesis |
| `/debrief` | Session-end self-review |

---

## Operating Philosophy

**Ruthlessly archive** dormant projects that aren't going anywhere.
**Ruthlessly drive forward** projects that make money or need promotion.

- Everything is a Project until archived
- Max 5 focus items - ruthless prioritization
- Cockpit/Daily-Briefing.md is single source of truth
- Only surface decisions that need human judgment
- Draft ready-to-send outputs, not research summaries
- **New projects:** Always create `Projects/{Name}/` with a `README.md` (status, role, file index) and main project file. Never create flat files directly in `Projects/` for anything beyond a single-page reference.

**Periodic prompts:**
- "These projects haven't been touched in 30 days - archive?"
- "These tasks are overdue - reschedule or delete?"

---

## MCP Integrations

<!-- TIER:CONSULTANT -->
| Service | What It Powers |
|---------|---------------|
| Gmail | Email triage, drafting, sending |
| {TASK_MANAGER} | Task management, syncing |
| Exa | Web search for research |
<!-- /TIER:CONSULTANT -->

<!-- TIER:TECH -->
| Service | What It Powers |
|---------|---------------|
| Gmail | Email triage, drafting, sending |
| {TASK_MANAGER} | Task management, syncing |
| GitHub | PR reviews, issue tracking |
| Vercel | Deployments, environment sync |
| Supabase | Database operations |
| Exa | Web search for research |
| Context7 | Library documentation |
| DeepWiki | GitHub documentation |
<!-- /TIER:TECH -->

Setup guide: See docs/MCP-SETUP.md

---

## Files That Matter

| File | Purpose | Update Frequency |
|------|---------|------------------|
| `Cockpit/Daily-Briefing.md` | Today's focus, 30-sec scan | Every session |
| `Cockpit/This-Week.md` | Sprint priorities | Weekly |
| `Cockpit/Chief-of-Staff.md` | Auto-loaded AI context | As priorities change |
| `Cockpit/Pending-Decisions.md` | Needs your input | As needed |
| `Cockpit/Context.md` | High-level snapshot | Monthly |
| `Journal/YYYY-MM-DD.md` | Daily reflections | Daily |

---

<!-- TIER:TECH -->
## ~/Sites Integration

Code lives at `~/Sites/`, {SYSTEM_NAME} has the context.

| Project | Code Location | Domain |
|---------|---------------|--------|
| <!-- Add your projects here --> | | |

When working on a project, check both `Projects/*.md` for context AND `~/Sites/` for code.

## Coding Guidelines

Auto-loaded from `rules/` based on file type:

| Area | File | Applies To |
|------|------|------------|
| TypeScript | `rules/typescript.md` | .ts/.tsx files |
| React | `rules/react.md` | React components |
| Next.js | `rules/nextjs.md` | Next.js apps |
| Vercel | `rules/vercel.md` | Deployments, env vars |
| Supabase | `rules/supabase.md` | RLS, migrations, auth |
| Debugging | `rules/debugging.md` | Bug investigation |
| AI-First | `rules/ai-first.md` | Planning, meta-work |
<!-- /TIER:TECH -->

---

## Secrets Management

**All credentials in `~/.secrets/` (never in repo)**

```bash
source ~/.secrets/servicename  # Exports: SERVICE_API_KEY, etc.
```

When adding a new API key:
1. Store in `~/.secrets/servicename`
2. Reference via `source ~/.secrets/servicename` in playbooks
3. NEVER commit secrets to the vault
