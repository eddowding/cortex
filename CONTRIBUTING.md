# Contributing to Cortex

Thanks for your interest in making Cortex better! Here's how to help.

## Ways to Contribute

### Report Issues
Found a bug or have a suggestion? [Open an issue](../../issues) with:
- What you expected to happen
- What actually happened
- Your tier (Consultant or Tech) and OS (macOS/Linux)

### Submit Skills
The best contributions are new skills. A skill is a single `SKILL.md` file that teaches Claude how to do something useful.

**To submit a skill:**
1. Fork the repo
2. Create your skill: `./add-skill.sh <category> <skill-name>`
3. Write the SKILL.md following the [BRACKET] section format (see any existing skill for reference)
4. Test it by running `/<skill-name>` in Claude Code
5. Open a PR with a description of what the skill does and when to use it

**Good skill ideas:**
- Domain-specific workflows (legal, finance, marketing, healthcare)
- Integration playbooks for specific tools
- Thinking frameworks you use regularly
- Automation workflows that save time

### Submit Agents
Agents are specialized personas in `vault/Operations/Claude/agents/`. Each is a single `.md` file defining expertise and working style. Follow existing agents as templates.

### Improve Documentation
Docs live in `docs/`. Improvements to setup guides, troubleshooting tips, and workflow examples are always welcome.

### Fix Bugs in Scripts
`setup.sh` and the helper scripts could always be more robust, especially across different OS configurations.

## Development Setup

```bash
# Clone your fork
git clone https://github.com/YOUR_USERNAME/cortex.git
cd cortex

# Test setup in a temp directory
mkdir /tmp/cortex-test
cp -r . /tmp/cortex-test/
cd /tmp/cortex-test
./setup.sh
```

## Skill Format

Every skill follows this structure:

```markdown
---
name: skill-name
description: "One-line description shown in Claude Code's skill list"
---

# Skill Name

Brief overview.

## [GOAL]

What this skill accomplishes.

## [PROCESS]

Step-by-step instructions Claude follows.

## [IMPORTANT]

Constraints, safety rules, or key behaviors.
```

Optional sections: `[CONTEXT]`, `[SAFETY]`, `[WHEN TO USE]`, `[TOOL REFERENCE]`.

## Pull Request Guidelines

- **One skill/feature per PR** — easier to review
- **Test your changes** — run the skill or script and verify it works
- **No personal data** — check for hardcoded names, emails, paths
- **Keep it generic** — skills should work for any user, not just your workflow
- **Preserve placeholders** — use `{USER_NAME}`, `{SYSTEM_NAME}`, etc. where appropriate

## Tier Guidelines

When adding features, consider which tier they belong to:

| Tier | Who it's for | Examples |
|------|-------------|----------|
| Universal | Everyone | Thinking skills, documentation, research |
| Consultant | Non-technical users | Operations, meetings, email, tasks |
| Tech | Developers | Coding skills, dev agents, engineering rules |

Update `config/tiers.json` if your contribution adds a new skill category.

## Code of Conduct

Be kind, be constructive, be helpful. We're building tools to help people work better.

## License

By contributing, you agree that your contributions will be licensed under the MIT License.
