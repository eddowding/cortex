---
description: "Complete inventory of all skills, agents, and rules in Operations/Claude"
last_updated: {SETUP_DATE}
---

# TABLE OF CONTENTS

Complete index of {SYSTEM_NAME}'s AI infrastructure.

---

## Skills

Executable instructions organized by category. Each skill has a `SKILL.md` with [BRACKET] sections.

### thinking/ (Brainstorming, Decision-Making, Critique)

| Skill | Description |
|-------|-------------|
| [sounding-board-mode](skills/thinking/sounding-board-mode/SKILL.md) | Interactive brainstorming and advisory mode |
| [devils-advocate](skills/thinking/devils-advocate/SKILL.md) | Stress-test ideas via pre-mortem, inversion, red-teaming |
| [ask-questions-one-at-a-time](skills/thinking/ask-questions-one-at-a-time/SKILL.md) | Gather info without cognitive overload |
| [when-stuck](skills/thinking/when-stuck/SKILL.md) | Dispatch to right problem-solving technique |
| [consult](skills/thinking/consult/SKILL.md) | Expert consultation mode |
| [blindspots](skills/thinking/blindspots/SKILL.md) | Surface blind spots and uncertainty |
| [collision-zone-thinking](skills/thinking/collision-zone-thinking/SKILL.md) | Force unrelated concepts together |
| [simplification-cascades](skills/thinking/simplification-cascades/SKILL.md) | Find insight that eliminates components |
| [debate](skills/thinking/debate/SKILL.md) | Structured multi-perspective debate |
| [redteam](skills/thinking/redteam/SKILL.md) | Adversarial analysis and attack surface review |
| [scaffold](skills/thinking/scaffold/SKILL.md) | Build structured thinking frameworks |
| [scale-game](skills/thinking/scale-game/SKILL.md) | Explore scale-up/scale-down scenarios |
| [inversion-exercise](skills/thinking/inversion-exercise/SKILL.md) | Solve problems by inverting them |
| [meta-pattern-recognition](skills/thinking/meta-pattern-recognition/SKILL.md) | Identify recurring patterns across domains |

### documentation/ (Writing, Planning)

| Skill | Description |
|-------|-------------|
| [write-planning-doc](skills/documentation/write-planning-doc/SKILL.md) | Structured planning with stages and validation |
| [write-skill](skills/documentation/write-skill/SKILL.md) | Meta-skill for creating new skills |

### meetings/ (Prep, Follow-up)

| Skill | Description |
|-------|-------------|
| [meeting-prep](skills/meetings/meeting-prep/SKILL.md) | Auto-routes internal vs external prep |
| [meeting-follow-up](skills/meetings/meeting-follow-up/SKILL.md) | Draft follow-up emails and actions |

### research/ (Investigation)

| Skill | Description |
|-------|-------------|
| [web-researcher](skills/research/web-researcher/SKILL.md) | Multiple parallel searches, synthesized reports |
| [book-summarizer](skills/research/book-summarizer/SKILL.md) | Summarize books and extract key insights |

### memory/ (Context Management)

| Skill | Description |
|-------|-------------|
| [memory-update](skills/memory/memory-update/SKILL.md) | Maintain two-tier memory (Chief-of-Staff + topics/) |

### operations/ (Daily Workflows)

| Skill | Description |
|-------|-------------|
| [briefing](skills/operations/briefing/SKILL.md) | Daily focus update with task and email sync |
| [do](skills/operations/do/SKILL.md) | Execute a task autonomously |
| [email](skills/operations/email/SKILL.md) | Interactive inbox triage to inbox zero |
| [draft-email](skills/operations/draft-email/SKILL.md) | Compose email for approval |
| [inbox-file](skills/operations/inbox-file/SKILL.md) | Process and file Inbox/ items |
| [slipping](skills/operations/slipping/SKILL.md) | Show overdue tasks with days count |
| [status](skills/operations/status/SKILL.md) | Quick project health check |
| [sync](skills/operations/sync/SKILL.md) | Sync external systems with vault |
| [triage](skills/operations/triage/SKILL.md) | Ruthless weekly prioritization |
| [weekly-review](skills/operations/weekly-review/SKILL.md) | Friday retrospective and cleanup |
| [hygiene](skills/operations/hygiene/SKILL.md) | Backlog cleanup and system maintenance |

### personal/ (Life Management)

| Skill | Description |
|-------|-------------|
| [journal](skills/personal/journal/SKILL.md) | Create or update today's journal entry |
| [reflect](skills/personal/reflect/SKILL.md) | Guided reflection and insight extraction |

### tasks/ (Task Management)

| Skill | Description |
|-------|-------------|
| [print-week](skills/tasks/print-week/SKILL.md) | Generate printable Markdown view of tasks for next 7 days |

### system/ (Internal)

| Skill | Description |
|-------|-------------|
| [onboard](skills/system/onboard/SKILL.md) | Guided interview to populate Chief-of-Staff.md |
| [chief-of-staff](skills/system/chief-of-staff/SKILL.md) | Core system instructions and persona |
| [list-extensions](skills/system/list-extensions/SKILL.md) | List installed community skills and extensions |

<!-- TIER:TECH -->
### coding/ (Git, Refactoring, Review)

| Skill | Description |
|-------|-------------|
| [commit](skills/coding/commit/SKILL.md) | Batch changes into logical commits safely |
| [refactor](skills/coding/refactor/SKILL.md) | Focused refactoring with behavior preservation |
| [debrief](skills/coding/debrief/SKILL.md) | Session-end self-review and rule updates |
| [secrets-audit](skills/coding/secrets-audit/SKILL.md) | Scan for exposed secrets and credentials |
<!-- /TIER:TECH -->

---

## Agents

Specialized AI personas in `agents/`. Reference with `@agent-name` or use in Task tool.

| Agent | File | Focus |
|-------|------|-------|
| chief-of-staff | agents/chief-of-staff.md | Life orchestration, priority management |
| pm | agents/pm.md | AI project management, sprint planning |
| architect | agents/architect.md | Enterprise system design, MVP architecture |

<!-- TIER:TECH -->
| Agent | File | Focus |
|-------|------|-------|
| fullstack | agents/fullstack.md | Full-stack React/TS development |
| frontend | agents/frontend.md | UI/CSS/responsive design |
| backend | agents/backend.md | APIs, databases, server systems |
| supabase-backend | agents/supabase-backend.md | PostgreSQL, RLS, Edge Functions |
| reviewer | agents/reviewer.md | Code quality and security review |
| debugger | agents/debugger.md | Root cause analysis |
| unittest | agents/unittest.md | Test generation |
| qa-devops-engineer | agents/qa-devops-engineer.md | QA/DevOps/CI-CD |
| playwright-automation-engineer | agents/playwright-automation-engineer.md | E2E browser testing |
| pr-tester | agents/pr-tester.md | PR testing with Supabase branches |
| llmbrains | agents/llmbrains.md | LLM engineering and prompt design |
<!-- /TIER:TECH -->

---

## Rules

<!-- TIER:TECH -->
Coding guidelines in `rules/`. Auto-loaded based on file type.

| Rule | File | Applies To |
|------|------|------------|
| typescript | rules/typescript.md | .ts/.tsx files |
| react | rules/react.md | React components |
| nextjs | rules/nextjs.md | Next.js apps |
| vercel | rules/vercel.md | Deployments, env vars |
| supabase | rules/supabase.md | RLS, migrations, auth |
| debugging | rules/debugging.md | Bug investigation |
| ai-first | rules/ai-first.md | Planning, meta-work |
<!-- /TIER:TECH -->

---

## Memory System

Two-tier memory in `Cockpit/`:

| Location | Purpose | Utility |
|----------|---------|---------|
| `Cockpit/Chief-of-Staff.md` | Auto-loaded context | 50%+ (every conversation) |
| `Cockpit/memory/topics/*.md` | On-demand details | <50% (loaded when relevant) |

**How to use:**
- Put high-utility facts in Chief-of-Staff.md (current priorities, active projects, working preferences)
- Create topic files in `memory/topics/` for detailed context on specific subjects
- Run `/memory-update` to maintain both tiers
- Claude loads Chief-of-Staff.md automatically; topic files are loaded when the conversation topic matches

---

## Operational Playbooks

Service-specific guides in `Operations/Playbooks/`:

| Playbook | Use When |
|----------|----------|
| eBay.md | Marketplace selling (example format) |

Add your own playbooks for any service you use regularly. See `eBay.md` for the recommended format.

---

## Community Skills (Tech Tier)

<!-- TIER:TECH -->
Community skills from [skills.sh](https://skills.sh) can extend {SYSTEM_NAME}:

```bash
# Find skills
npx skills find "your query"

# Install a skill
npx skills add owner/repo@skill -g -y

# Wire it into {SYSTEM_NAME}
./link-community-skill.sh skill-name
```

Installed community skills appear in `~/.agents/skills/` and are symlinked into the vault.
<!-- /TIER:TECH -->

---

*Last updated: {SETUP_DATE}*
