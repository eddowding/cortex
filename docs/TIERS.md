# Tiers: Consultant vs Tech

Cortex comes in two tiers. Choose based on your work.

## Quick Comparison

| Feature | Consultant | Tech |
|---------|-----------|------|
| **Target user** | Operators, PMs, consultants | Developers, technical founders |
| **Cockpit** | Yes | Yes |
| **Skills** | 30+ operational skills | All operational + coding skills |
| **Agents** | 2 (chief-of-staff, pm) | 14 (full engineering team) |
| **Coding rules** | None | 7 rule files |
| **Community skills** | No | Yes |
| **Setup complexity** | Low | Medium |

## Consultant Tier

For people who manage projects, write documents, handle email, and think strategically — but don't write code.

### Included Skill Categories

| Category | Skills | Examples |
|----------|--------|---------|
| thinking | Strategic reasoning | Sounding board, devil's advocate, when-stuck |
| documentation | Writing and planning | Planning docs, skill authoring |
| memory | Context management | Memory updates, context refresh |
| research | Investigation | Web research, deep dives |
| system | System maintenance | Hygiene, debrief |
| operations | Daily ops | Briefing, triage, slipping |
| meetings | Meeting workflow | Prep, follow-up, notes |
| personal | Life management | Journal, health, finance |
| tasks | Task management | Task triage, batch processing |

### Included Agents

| Agent | Purpose |
|-------|---------|
| chief-of-staff | General operations, prioritization, email triage, daily management |
| pm | Project scoping, timeline planning, stakeholder communication |

### What You Can Do

- Morning briefing that syncs tasks and email
- Email drafting and triage
- Meeting preparation and follow-up
- Project status tracking
- Strategic thinking sessions (sounding board, devil's advocate)
- Document creation and editing
- Task prioritization and management
- Weekly reviews and retrospectives

---

## Tech Tier

Everything in Consultant, plus a full engineering team and coding workflows.

### Additional Skill Categories

| Category | Skills | Examples |
|----------|--------|---------|
| coding | Development workflow | Commit, refactor, code review, PR testing |

### Additional Agents

| Agent | Purpose |
|-------|---------|
| fullstack | Full-stack web development (React, Next.js, APIs) |
| frontend | UI components, styling, responsive design |
| backend | Server logic, APIs, data processing |
| supabase-backend | Database schema, RLS policies, migrations |
| architect | System design, technical decisions, architecture review |
| reviewer | Code review, best practices enforcement |
| debugger | Bug investigation, root cause analysis |
| unittest | Unit test creation and maintenance |
| qa-devops-engineer | Testing strategy, CI/CD pipelines |
| playwright-automation-engineer | End-to-end browser testing |
| pr-tester | Pull request validation and testing |
| llmbrains | AI/LLM integration patterns |

### Coding Rules (auto-loaded)

| Rule | Applies To |
|------|-----------|
| `typescript.md` | .ts/.tsx files |
| `react.md` | React components |
| `nextjs.md` | Next.js apps |
| `vercel.md` | Vercel deployments |
| `supabase.md` | Supabase database ops |
| `debugging.md` | Bug investigation |
| `ai-first.md` | AI-assisted planning |

### Community Skills

The Tech tier enables community skills from the skills.sh ecosystem. These are open-source skills maintained by the community:

- `next-best-practices` — Next.js patterns and conventions
- `supabase-postgres-best-practices` — Database optimization
- `seo-audit` — SEO analysis
- `webapp-testing` — Testing strategies
- `mcp-builder` — Building MCP servers
- And more via `npx skills find [query]`

### What You Can Do (beyond Consultant)

- Write and review code with specialized agents
- Automated commit messages and PR descriptions
- Code architecture decisions with the architect agent
- Database schema design and migrations
- Deployment management (Vercel, Supabase)
- Bug investigation with structured debugging methodology
- Test creation and CI/CD management
- AI/LLM integration guidance

---

## Which Tier Should You Choose?

### Choose Consultant if:

- You don't write code (or rarely do)
- Your work is primarily email, meetings, documents, and strategy
- You want the simplest possible setup
- You're a consultant, PM, executive, or operator

### Choose Tech if:

- You write code regularly
- You manage software projects with deployments
- You want AI pair programming and code review
- You're a developer, technical founder, or CTO

---

## Upgrading from Consultant to Tech

If you start with Consultant and later want Tech capabilities:

### 1. Run setup again with Tech tier

```bash
./scripts/setup.sh
# Select "Tech" when prompted for tier
```

The setup script is idempotent — it adds what's missing without removing what's there.

### 2. What gets added

- Additional skill symlinks for `coding/` category
- 12 new agent files in `Operations/Claude/agents/`
- 7 rule files in `Operations/Claude/rules/`
- Community skill support (`npx skills` CLI)
- Updated CLAUDE.md with coding guidelines section

### 3. What stays the same

- All your Cockpit files
- All your projects and clients
- All your existing skills and customizations
- Your Chief-of-Staff.md and memory files

The upgrade is additive. Nothing gets removed or overwritten.

---

## Feature Matrix

| Feature | Consultant | Tech |
|---------|:---------:|:----:|
| Cockpit (daily ops hub) | Yes | Yes |
| Chief-of-Staff memory | Yes | Yes |
| Daily briefing | Yes | Yes |
| Weekly review | Yes | Yes |
| Email triage + drafting | Yes | Yes |
| Meeting prep + follow-up | Yes | Yes |
| Task management | Yes | Yes |
| Sounding board / strategy | Yes | Yes |
| Document creation | Yes | Yes |
| Web research | Yes | Yes |
| Journal | Yes | Yes |
| Project tracking | Yes | Yes |
| Code writing + review | No | Yes |
| Automated commits | No | Yes |
| Deployment management | No | Yes |
| Database operations | No | Yes |
| Bug investigation | No | Yes |
| Test creation | No | Yes |
| Architecture review | No | Yes |
| Community skills | No | Yes |
| Coding rules (auto-load) | No | Yes |
| 14 specialized agents | No | Yes |
