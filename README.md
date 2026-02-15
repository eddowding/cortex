# Cortex

**Your AI Chief of Staff.** An Obsidian vault + Claude Code system that manages your priorities, executes tasks, and keeps you focused on what matters.

Cortex turns Claude Code into a proactive chief of staff — not just a code assistant, but an executive partner that manages your email, meetings, projects, tasks, and daily operations.

---

## What You Get

- **44 skills** across thinking, operations, coding, meetings, research, and more
- **14 specialized agents** (chief-of-staff, architect, fullstack, debugger, reviewer...)
- **7 coding rules** auto-loaded by file type (TypeScript, React, Next.js, Supabase...)
- **Cockpit system** — daily briefings, weekly sprints, decision tracking
- **Two-tier memory** — auto-loaded context + on-demand topic files
- **MCP integrations** — Gmail, TickTick, GitHub, Vercel, Supabase, and more
- **Obsidian vault** — structured knowledge management with wikilinks

## Tiers

| Feature | Consultant | Tech |
|---------|:----------:|:----:|
| Thinking skills (14) | x | x |
| Documentation skills (2) | x | x |
| Memory management (1) | x | x |
| Research skills (2) | x | x |
| Operations skills (11) | x | x |
| Meeting skills (2) | x | x |
| Personal skills (2) | x | x |
| Task management (1) | x | x |
| Coding skills (4) | | x |
| Coding rules (7) | | x |
| Dev agents (10+) | | x |
| Community skills support | | x |

**Consultant** — Operations, meetings, email triage, project management, strategic thinking.

**Tech** — Everything in Consultant plus coding workflows, dev agents, and engineering rules.

## Quick Start

```bash
# 1. Clone
git clone https://github.com/yourusername/cortex.git ~/cortex
cd ~/cortex

# 2. Run setup wizard
./setup.sh

# 3. Open in Obsidian
# (setup.sh will prompt you)

# 4. Set up your command center
claude
# Then type: /onboard
# (5-minute guided interview — populates your context)

# 5. Start using it
# /briefing — daily focus update
```

The setup wizard walks you through:
1. Prerequisites check (Claude Code, Node.js, git)
2. Your profile (name, email, location, role)
3. Tier selection (Consultant or Tech)
4. Template personalization
5. Symlink setup for Claude Code discovery
6. MCP integration guidance
7. Secrets management choice

## How It Works

### The Cockpit

Your daily command center lives in `vault/Cockpit/`:

```
Cockpit/
  Daily-Briefing.md    # 30-second scan of today's priorities
  This-Week.md         # Sprint view (must do / should do / could do)
  Chief-of-Staff.md    # Auto-loaded context for every AI conversation
  Pending-Decisions.md # Decisions only you can make
  Context.md           # High-level snapshot
  Rules.md             # Your operating principles
```

Run `/briefing` and Claude will sync your tasks, scan your email, check recent file changes, and update your Daily Briefing.

### Skills as Slash Commands

Every skill is a `/command` in Claude Code:

| Command | What It Does |
|---------|--------------|
| `/briefing` | Daily focus update with task sync |
| `/email` | Interactive inbox triage to inbox zero |
| `/sounding-board-mode` | Brainstorming and advisory mode |
| `/meeting-prep` | Auto-generate meeting briefing notes |
| `/triage` | Ruthless weekly prioritization |
| `/commit` | Smart git commits with logical batching |
| `/consult` | Expert consultation — asks until ready, then executes |
| `/web-researcher` | Parallel web searches with synthesis |

See the full [Table of Contents](vault/Operations/Claude/TABLE-OF-CONTENTS.md) for all 44 skills.

### Two-Tier Memory

**Tier 1: Auto-loaded** — `Chief-of-Staff.md` is read every conversation. Put your current priorities, active projects, and working preferences here.

**Tier 2: On-demand** — `Cockpit/memory/topics/*.md` files are loaded when relevant. Use these for detailed context on specific projects, contacts, or ongoing work.

### Agents

Specialized AI personas for delegated work:

| Agent | Focus |
|-------|-------|
| `chief-of-staff` | Life orchestration, priority management |
| `pm` | Project management, sprint planning |
| `architect` | System design, MVP architecture |
| `fullstack` | React/TypeScript development |
| `reviewer` | Code quality and security review |
| `debugger` | Root cause analysis |
| ...and 8 more | See `agents/` directory |

### MCP Integrations

Cortex works best with these MCP servers (via [super-mcp](https://github.com/nicholasgriffintn/super-mcp)):

| Service | What It Powers |
|---------|---------------|
| Gmail | Email triage, drafting, sending |
| TickTick | Task management, syncing |
| GitHub | PR reviews, issue tracking |
| Vercel | Deployments, environment sync |
| Supabase | Database operations |
| Exa | Web search |

Setup guide: [docs/MCP-SETUP.md](docs/MCP-SETUP.md)

## Directory Structure

```
cortex/
  setup.sh              # Interactive setup wizard
  upgrade.sh            # Pull updates from upstream
  add-skill.sh          # Create new skills easily
  link-community-skill.sh  # Wire community skills
  docs/                 # Architecture, setup guides
  config/               # Tier definitions, placeholders
  examples/             # Populated example files
  vault/                # Your Obsidian vault
    Cockpit/            # Daily operations
    Projects/           # Active work
    Clients/            # Paid consulting
    Journal/            # Daily reflections
    Knowledge/          # Reference material
    Personal/           # Life stuff
    Inbox/              # Quick capture
    Archive/            # Dormant projects
    Operations/
      Playbooks/        # Service-specific guides
      Claude/           # AI infrastructure
        skills/         # 43 executable skills
        agents/         # 14 specialized agents
        rules/          # 7 coding guidelines
        commands/       # Symlinks for Claude Code discovery
  .obsidian/            # Obsidian configuration
```

## Customization

### Adding a New Skill

```bash
./add-skill.sh thinking my-new-skill
# Creates skills/thinking/my-new-skill/SKILL.md from template
# Creates commands/my-new-skill.md symlink
# Immediately available as /my-new-skill in Claude Code
```

### Adding Community Skills

```bash
npx skills find "your query"
npx skills add owner/repo@skill -g -y
./link-community-skill.sh skill-name
```

### Writing Playbooks

See `vault/Operations/Playbooks/eBay.md` for the format. Playbooks are service-specific guides with authentication, API references, and step-by-step operations.

More in [docs/CUSTOMIZATION.md](docs/CUSTOMIZATION.md).

## Documentation

| Doc | Purpose |
|-----|---------|
| [ARCHITECTURE.md](docs/ARCHITECTURE.md) | How the system works |
| [TIERS.md](docs/TIERS.md) | Consultant vs Tech explained |
| [MCP-SETUP.md](docs/MCP-SETUP.md) | MCP server setup guides |
| [SECRETS.md](docs/SECRETS.md) | Credentials management |
| [CUSTOMIZATION.md](docs/CUSTOMIZATION.md) | Adding skills, agents, rules |
| [OBSIDIAN-SETUP.md](docs/OBSIDIAN-SETUP.md) | Plugin recommendations |

## Philosophy

**Ruthlessly archive** dormant projects. **Ruthlessly drive forward** projects that make money or need attention.

- Everything is a Project until archived
- Max 5 focus items — ruthless prioritization
- Daily Briefing is the single source of truth
- Only surface decisions that need human judgment
- Draft ready-to-send outputs, not research summaries
- Execute, don't just research

## Credits

Built by [Ed Dowding](https://roundbear.org). Inspired by years of running an AI Chief of Staff system for managing multiple ventures, consulting, and life.

## License

MIT
