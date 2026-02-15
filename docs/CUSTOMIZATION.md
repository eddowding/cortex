# Customization Guide

How to extend Cortex with your own skills, agents, rules, and playbooks.

---

## Adding a New Skill

Skills are reusable instructions that teach Claude how to perform specific tasks. Each skill becomes a slash command in Claude Code.

### Using the Script

The fastest way to add a skill:

```bash
./scripts/add-skill.sh <category> <skill-name>
```

Example:

```bash
./scripts/add-skill.sh operations weekly-report
```

This creates:
1. `Operations/Claude/skills/operations/weekly-report/SKILL.md` (the master file)
2. `Operations/Claude/commands/weekly-report.md` (symlink to master)

### Manual Creation

If you prefer to create skills by hand:

**1. Create the skill file:**

```bash
mkdir -p Operations/Claude/skills/operations/weekly-report
```

Then create `SKILL.md` in that directory:

```markdown
# Weekly Report

## Purpose
Generate a weekly summary of accomplishments, blockers, and next week's plan.

## Trigger
User says `/weekly-report` or asks for a weekly summary.

## Process
1. Read Cockpit/This-Week.md for current priorities
2. Check completed tasks from TickTick for this week
3. Review git log for commits this week (if Tech tier)
4. Compile into structured report

## Inputs
- Week ending date (defaults to current Friday)
- Optional: specific projects to highlight

## Output Format
### Week of {DATE}

**Completed:**
- [list of accomplishments]

**In Progress:**
- [list of ongoing work]

**Blockers:**
- [list of blockers, if any]

**Next Week:**
- [list of planned priorities]

## Example
[Show a concrete example of the output]
```

**2. Create the command symlink:**

```bash
cd Operations/Claude/commands
ln -s ../skills/operations/weekly-report/SKILL.md weekly-report.md
```

**3. Verify it works:**

In Claude Code, type `/weekly-report`. Claude should find and execute the skill.

### Skill Categories

| Category | Purpose | Examples |
|----------|---------|---------|
| thinking | Strategic reasoning | sounding-board, devils-advocate |
| documentation | Writing and planning | write-planning-doc, write-skill |
| memory | Context management | memory-update |
| research | Investigation | web-researcher |
| system | System maintenance | hygiene, debrief |
| operations | Daily ops | briefing, triage, slipping |
| meetings | Meeting workflows | meeting-prep, meeting-follow-up |
| personal | Life management | journal |
| tasks | Task management | task-triage |
| coding | Dev workflows | commit, refactor (Tech tier only) |

You can create new categories by making a new directory in `skills/`.

### SKILL.md Best Practices

- **Be specific.** Vague instructions produce vague results. Tell Claude exactly what to read, what to output, and in what format.
- **Include examples.** A concrete example of the expected output teaches the format better than any description.
- **Define triggers.** Specify when the skill should activate (slash command, keywords, context).
- **List inputs and outputs.** What information does Claude need? What does it produce?
- **Keep it focused.** One skill, one job. If a skill is doing too many things, split it.

---

## Adding a Community Skill

Community skills come from the [skills.sh](https://skills.sh) ecosystem. They're maintained by the community and installed via `npx skills`.

### Prerequisites

- Node.js 18+
- Tech tier selected (community skills are disabled in Consultant tier)

### Finding Skills

```bash
npx skills find "next.js"
npx skills find "testing"
npx skills find "supabase"
```

### Installing a Community Skill

```bash
npx skills add owner/repo@skill-name -g -y
```

This installs to `~/.agents/skills/` and symlinks into `~/.claude/skills/`.

### Creating the Command Symlink

Community skill installation does NOT create the command symlink that Claude Code needs. You must do this manually:

```bash
cd Operations/Claude/commands
ln -s /Users/yourusername/.agents/skills/skill-name/SKILL.md skill-name.md
```

**Important:** Use the absolute path to `~/.agents/skills/` because community skills live outside the Cortex vault.

Or use the helper script:

```bash
./scripts/link-community-skill.sh skill-name
```

### Managing Community Skills

```bash
# List installed skills
npx skills list

# Check for updates
npx skills check

# Update a skill
npx skills update skill-name
```

---

## Writing Playbooks

Playbooks are operational guides for specific tools or services. They live in `Operations/Playbooks/`.

### Format

```markdown
# Service Name Playbook

## Overview
What this service is and when to use it.

## Authentication
How to authenticate. Where credentials are stored.

## Common Operations

### Operation 1: Description
Step-by-step instructions.

```bash
# Include actual commands
```

### Operation 2: Description
Step-by-step instructions.

## Gotchas
- Known issues and workarounds
- Rate limits
- Common mistakes

## Reference
- API docs link
- Dashboard link
- Support contact
```

### Example: eBay Playbook Structure

```markdown
# eBay Playbook

## Overview
For selling items on eBay. Covers listing creation, pricing, and shipping.

## Authentication
API keys stored in ~/.secrets/ebay

## Common Operations

### Create a Listing
1. Research comparable items for pricing
2. Take photos (minimum 5)
3. Write title (80 chars max, include keywords)
4. Write description (condition, dimensions, flaws)
5. Set price (10-15% above target for Best Offer buffer)
6. Select shipping (calculated, based on item weight)

### Handle a Sale
1. Ship within 1 business day
2. Upload tracking number
3. Send buyer a thank-you message

## Gotchas
- eBay takes 13.25% of final sale price
- Listings expire after 30 days (GTC renews automatically)
- PayPal no longer supported — payments go to connected bank
```

---

## Creating New Agents

Agents are specialized personas that Claude delegates to for sub-tasks. They live in `Operations/Claude/agents/`.

### Agent File Format

Create a Markdown file in `agents/`:

```markdown
# Agent: Content Writer

## Role
You are a professional content writer specializing in technical blog posts and documentation.

## Expertise
- Technical writing for developer audiences
- SEO-optimized content structure
- Clear explanations of complex topics
- Markdown formatting

## Behavior
- Write in active voice
- Use short paragraphs (3-4 sentences max)
- Include code examples where relevant
- Always suggest a compelling title and meta description
- Target 800-1200 words unless specified otherwise

## Constraints
- Do not make up technical facts — verify against documentation
- Match the tone of existing content on the site
- Include a clear call-to-action at the end

## Context
When activated, read:
- The target site's existing blog posts for tone matching
- Any provided outline or topic brief
```

### When to Create an Agent

- You have a recurring task type that benefits from specialized instructions
- The task requires different expertise than the default chief-of-staff persona
- You want Claude to be able to delegate sub-tasks efficiently

### Agent vs Skill

| | Skill | Agent |
|---|-------|-------|
| **What** | Step-by-step instructions | A persona with expertise |
| **When** | Specific, repeatable task | Broad domain of work |
| **How** | Follows a process | Makes judgment calls |
| **Example** | "Generate a commit message" | "You are a senior developer" |

Use skills for processes. Use agents for expertise.

---

## Adding Rules

Rules are coding guidelines that auto-load by file type. They live in `Operations/Claude/rules/`.

### Creating a Rule File

```markdown
# Python Development Rules

## Style
- Follow PEP 8
- Use type hints for all function signatures
- Docstrings for public functions (Google style)

## Patterns
- Use dataclasses for data containers
- Prefer pathlib over os.path
- Use contextlib for resource management

## Testing
- pytest for all tests
- Fixtures over setUp/tearDown
- Aim for 80%+ coverage on business logic

## Dependencies
- Pin exact versions in requirements.txt
- Use virtual environments (venv or poetry)
- Separate dev and production dependencies
```

### Registering a Rule

After creating the rule file, add it to the rules table in your `CLAUDE.md`:

```markdown
| Python | `rules/python.md` | .py files |
```

Claude will auto-load matching rules when you work on files of that type.

---

## Modifying the Tier System

The tier system is defined in `config/tiers.json`. You can modify it to create custom tiers.

### Adding a New Tier

```json
{
  "tiers": {
    "consultant": { ... },
    "tech": { ... },
    "data": {
      "name": "Data",
      "description": "Data science and analytics workflows",
      "skill_categories": [
        "thinking",
        "documentation",
        "memory",
        "research",
        "system",
        "operations",
        "tasks",
        "data"
      ],
      "agents": [
        "chief-of-staff",
        "pm",
        "data-analyst",
        "ml-engineer"
      ],
      "rules": [
        "python",
        "sql",
        "jupyter"
      ],
      "community_skills": true
    }
  }
}
```

Then create the corresponding skill category, agents, and rules.

### Modifying an Existing Tier

Edit the tier entry in `config/tiers.json` and re-run setup:

```bash
./scripts/setup.sh
```

---

## Creating Custom Cockpit Views

The Cockpit is your daily operations hub. You can add custom files for specific views.

### Examples

**Finance Dashboard:**

```markdown
# Finance — February 2026

## Revenue
| Source | Amount | Status |
|--------|--------|--------|
| Client A | $15,000 | Invoiced |
| SaaS MRR | $18,200 | Collected |

## Expenses
| Category | Amount |
|----------|--------|
| Contractors | $8,000 |
| Infrastructure | $1,500 |

## Net: $23,700
```

**Content Calendar:**

```markdown
# Content Calendar — February 2026

| Date | Type | Topic | Status |
|------|------|-------|--------|
| Feb 10 | Blog | Analytics patterns | Published |
| Feb 17 | Newsletter | Enterprise launch preview | Draft |
| Feb 24 | Blog | Enterprise tier announcement | Planned |
```

**Client Tracker:**

```markdown
# Active Clients

| Client | Retainer | Next Milestone | Health |
|--------|----------|---------------|--------|
| NovaTech | $15k/mo | Design sprint Feb 18 | Good |
| Ridgeline | $12k fixed | Feedback due Feb 14 | At risk |
```

Place these in `Cockpit/` and reference them from your `Chief-of-Staff.md` so Claude knows they exist.
