# Cortex Architecture

How all the pieces fit together.

## The Three Layers

Cortex is built on three layers that work together:

```
┌─────────────────────────────────────────────┐
│            Obsidian Vault (Knowledge)        │
│  Cockpit, Projects, Clients, Journal, etc.  │
├─────────────────────────────────────────────┤
│           Claude Code (Execution)            │
│  CLAUDE.md, Skills, Agents, Rules, Memory   │
├─────────────────────────────────────────────┤
│           MCP Servers (Integrations)         │
│  Gmail, TickTick, GitHub, Vercel, etc.      │
└─────────────────────────────────────────────┘
```

### Layer 1: Obsidian Vault

Your vault is the knowledge layer. It stores everything Cortex needs to understand your world:

- **Cockpit/** — Daily operations hub. The AI reads this first every session.
- **Projects/** — Active work with status, context, and file references.
- **Clients/** — Paid work, contacts, deliverables.
- **Journal/** — Daily reflections and logs.
- **Knowledge/** — Reference material, clippings, guides.

You edit these files in Obsidian (or any Markdown editor). Claude Code reads them for context.

### Layer 2: Claude Code

Claude Code is the execution engine. It reads your vault, understands your context, and takes action. Its behavior is configured through:

- **CLAUDE.md** — The master instruction file. Claude reads this at the start of every session. It defines persona, process, security rules, and conventions.
- **Skills** — Reusable instruction sets (like runbooks). Each skill is a Markdown file that teaches Claude how to do a specific task.
- **Agents** — Specialized personas that Claude can delegate to. A "fullstack" agent knows how to build web apps. A "pm" agent knows how to manage projects.
- **Rules** — Coding guidelines auto-loaded by file type. When you're editing a TypeScript file, the TypeScript rules kick in automatically.
- **Memory** — Persistent notes that survive across conversations.

### Layer 3: MCP (Model Context Protocol)

MCP servers give Claude access to external services. Instead of copying data in and out of chat, Claude can directly:

- Read and send email (Gmail)
- Manage tasks (TickTick)
- Deploy code (Vercel)
- Query databases (Supabase)
- Search the web (Exa)

See [MCP-SETUP.md](MCP-SETUP.md) for installation details.

---

## Symlink Architecture

Claude Code discovers slash commands by looking in `~/.claude/commands/`. Cortex uses a symlink chain to keep skill files organized while making them discoverable:

```
~/.claude/commands/          (Claude Code looks here)
    └── briefing.md  →  ../skills/operations/briefing/SKILL.md

Operations/Claude/
    ├── commands/            (symlinks to skill files)
    │   ├── briefing.md  →  ../skills/operations/briefing/SKILL.md
    │   ├── commit.md    →  ../skills/coding/commit/SKILL.md
    │   └── ...
    └── skills/              (organized master files)
        ├── thinking/
        │   ├── sounding-board-mode/SKILL.md
        │   └── devils-advocate/SKILL.md
        ├── coding/
        │   ├── commit/SKILL.md
        │   └── refactor/SKILL.md
        └── operations/
            └── briefing/SKILL.md
```

**Why symlinks?**

- Skills stay organized by category in `skills/` (easy to browse, version control)
- Commands stay flat in `commands/` (what Claude Code expects)
- One source of truth — edit the SKILL.md master, the command symlink follows

**Important:** Standard Glob and Grep tools don't follow symlinks. When searching skills, use `find -L` instead.

---

## Two-Tier Memory System

Cortex has two levels of memory:

### Tier 1: Cockpit Files (auto-loaded)

These files are read at the start of every session:

| File | Purpose | Update Frequency |
|------|---------|-----------------|
| `Chief-of-Staff.md` | AI's working memory — identity, priorities, active work | Every session |
| `Daily-Briefing.md` | Today's focus items | Daily |
| `This-Week.md` | Sprint priorities | Weekly |
| `Context.md` | High-level snapshot | Monthly |
| `Rules.md` | Operating principles | As needed |
| `Pending-Decisions.md` | Items needing human input | As needed |

These are "hot" memory — always available, always current.

### Tier 2: Project and Topic Files (on-demand)

These files are loaded when relevant:

- `Projects/*.md` — Detailed project context
- `Clients/*/` — Client-specific information
- `Knowledge/` — Reference material
- `memory/topics/` — Detailed notes on specific subjects

Claude reads these when a conversation touches on that topic. They don't consume context window unless needed.

---

## Cockpit: The Daily Operations Hub

The Cockpit is the nerve center. Every session starts here.

```
Cockpit/
├── Chief-of-Staff.md      # WHO you are, WHAT you're working on
├── Daily-Briefing.md      # TODAY's focus (3 items max)
├── This-Week.md           # This WEEK's priorities (4 tiers)
├── Context.md             # BIG PICTURE snapshot
├── Rules.md               # HOW you work (principles, preferences)
└── Pending-Decisions.md   # BLOCKED items needing human input
```

**Session flow:**

1. Claude reads `Chief-of-Staff.md` for identity and current state
2. Claude reads `Daily-Briefing.md` for today's priorities
3. Claude presents a 30-second summary
4. You give instructions; Claude executes

The Cockpit keeps Claude oriented without needing to reload your entire history every session.

---

## How Skills Work

A skill is a Markdown file that teaches Claude how to perform a specific task. Skills live in `Operations/Claude/skills/` organized by category.

### SKILL.md Format

```markdown
# Skill Name

## Purpose
What this skill does and when to use it.

## Process
Step-by-step instructions Claude follows.

## Inputs
What information is needed before starting.

## Outputs
What gets produced.

## Example
A concrete example of the skill in action.
```

### Using Skills

Skills become slash commands when symlinked into `commands/`:

- Type `/briefing` in Claude Code to run the briefing skill
- Type `/commit` to run the commit skill
- Type `/meeting-prep` to prepare for a meeting

### Adding New Skills

Use the `add-skill.sh` script:

```bash
./scripts/add-skill.sh thinking my-new-skill
```

This creates the SKILL.md file and the command symlink. See [CUSTOMIZATION.md](CUSTOMIZATION.md) for details.

---

## How Agents Work

Agents are specialized personas that Claude can delegate sub-tasks to. Each agent has focused expertise and instructions.

### Agent File Format

```markdown
# Agent: Fullstack Developer

## Role
You are a senior fullstack developer.

## Expertise
- TypeScript, React, Next.js
- Supabase, PostgreSQL
- Tailwind CSS, shadcn/ui

## Behavior
- Write clean, tested code
- Follow the project's coding rules
- Explain tradeoffs when making architectural decisions
```

### Available Agents

| Agent | Tier | Purpose |
|-------|------|---------|
| chief-of-staff | Consultant | General operations, prioritization |
| pm | Consultant | Project management, scoping |
| fullstack | Tech | Full-stack web development |
| frontend | Tech | UI/UX, React components |
| backend | Tech | APIs, data, server logic |
| architect | Tech | System design, technical decisions |
| reviewer | Tech | Code review |
| debugger | Tech | Bug investigation |
| qa-devops-engineer | Tech | Testing, CI/CD |

---

## How Rules Work

Rules are coding guidelines that auto-load based on the file type you're working with. They live in `Operations/Claude/rules/`.

For example, when you're editing a `.tsx` file, Claude automatically loads:
- `rules/typescript.md`
- `rules/react.md`

Rules cover things like:
- Code style and conventions
- Framework-specific patterns
- Deployment procedures
- Debugging methodology

Rules are only included in the **Tech** tier. The **Consultant** tier doesn't need coding guidelines.

---

## The Daily Workflow

A typical day with Cortex:

### Morning: Briefing

```
You: /briefing
Cortex: [syncs tasks and email, updates Daily-Briefing.md]
        Today: 3 focus items
        Slipping: 1 overdue task
        I can do: Draft follow-up email, review PR #247
```

### During the Day: Execution

```
You: Draft a follow-up email to Sarah about the design sprint
Cortex: [reads client context, drafts email, presents for review]

You: /commit
Cortex: [reviews staged changes, writes commit message, waits for approval]

You: What's the status of the Metricflow enterprise launch?
Cortex: [reads project file, checks recent commits, summarizes]
```

### End of Day: Debrief

```
You: /debrief
Cortex: [reviews what was accomplished, updates Chief-of-Staff.md,
         flags anything that slipped, suggests tomorrow's priorities]
```

### Weekly: Review

```
You: /weekly-review
Cortex: [reviews the week, updates This-Week.md for next week,
         surfaces stuck projects, suggests archives]
```

---

## File Naming Conventions

| Convention | Example | Used For |
|------------|---------|----------|
| Date prefix | `260215` (yyMMdd) | Journal entries, time-stamped files |
| Wikilinks | `[[Projects/Metricflow]]` | Cross-references in Obsidian |
| Kebab-case | `meeting-prep` | Skill names, command names |
| PascalCase | `Chief-of-Staff.md` | Cockpit files |
| Placeholders | `{USER_NAME}` | Template variables |
