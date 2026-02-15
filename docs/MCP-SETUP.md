# MCP Setup Guide

MCP (Model Context Protocol) lets Claude Code interact with external services — email, task managers, deployment platforms, and more. This guide walks through setting up MCP for Cortex.

## What is super-mcp?

[super-mcp](https://github.com/nichochar/super-mcp) is a single MCP server that bundles multiple service integrations. Instead of running 6 separate MCP servers, you run one that manages all your connections.

**Why use it:**
- One config file for all services
- Built-in health checking
- Simplified authentication
- Lower resource usage than running separate servers

## Installing super-mcp

### Prerequisites

- Node.js 18+ (check with `node --version`)
- npm or npx available

### Installation

```bash
npm install -g @nichochar/super-mcp
```

### Configuration

super-mcp reads from `~/.super-mcp/config.json`. The setup script creates a starter config, but you can also create it manually:

```bash
mkdir -p ~/.super-mcp
```

Then create `~/.super-mcp/config.json` with your chosen services (see templates below).

### Connecting to Claude Code

Add super-mcp to your Claude Code MCP settings. In your Claude Code configuration:

```json
{
  "mcpServers": {
    "super-mcp": {
      "command": "super-mcp",
      "args": ["--config", "~/.super-mcp/config.json"]
    }
  }
}
```

---

## Service Setup Guides

### Gmail

**Tier:** Consultant and Tech

Gmail MCP lets Claude read, search, draft, and send emails on your behalf.

**Setup:**

1. Create a Google Cloud project at [console.cloud.google.com](https://console.cloud.google.com)
2. Enable the Gmail API
3. Create OAuth 2.0 credentials (Desktop application type)
4. Download the credentials JSON

**Config entry:**

```json
{
  "gmail": {
    "type": "gmail",
    "credentials_path": "~/.secrets/gmail-credentials.json",
    "token_path": "~/.secrets/gmail-token.json"
  }
}
```

**First run:** You'll be prompted to authorize in your browser. The token is saved for future sessions.

**Tips:**
- Claude drafts emails but should not send without your approval
- Use labels to help Claude triage effectively
- Consider a dedicated "AI triage" label

---

### TickTick

**Tier:** Consultant and Tech

TickTick MCP lets Claude manage your tasks — create, update, filter, and complete.

**Setup:**

1. Go to [developer.ticktick.com](https://developer.ticktick.com)
2. Create an application to get client ID and secret
3. Run the OAuth flow

**Config entry:**

```json
{
  "ticktick-mcp-v2": {
    "type": "ticktick",
    "client_id": "your-client-id",
    "client_secret": "your-client-secret",
    "token_path": "~/.config/ticktick-mcp/token.json"
  }
}
```

**Tips:**
- Tag tasks with your `TASK_TAG` (default: `#cortex`) for AI-executable items
- Use `ticktick_filter_tasks` with `{"tag_label": "cortex"}` to find AI tasks
- Note: filtering by `{"tags": ["cortex"]}` is broken in current MCP — always use `tag_label`

---

### GitHub

**Tier:** Tech (optional for Consultant)

GitHub MCP lets Claude manage repositories, issues, PRs, and code.

**Setup:**

1. Create a personal access token at [github.com/settings/tokens](https://github.com/settings/tokens)
2. Select scopes: `repo`, `read:org`, `read:user`

**Config entry:**

```json
{
  "github": {
    "type": "github",
    "token": "ghp_your-token-here"
  }
}
```

**Tips:**
- Store the token in `~/.secrets/github` rather than directly in config
- Claude can create PRs, review code, and manage issues
- Works well with the `commit` and `pr-tester` skills

---

### Vercel

**Tier:** Tech

Vercel MCP lets Claude manage deployments, domains, and environment variables.

**Setup:**

1. Create an API token at [vercel.com/account/tokens](https://vercel.com/account/tokens)
2. Select the scope (personal or team)

**Config entry:**

```json
{
  "vercel": {
    "type": "vercel",
    "token": "your-vercel-token"
  }
}
```

**Tips:**
- Claude can deploy, check build status, and manage environment variables
- Use `vercel --prod` for production deployments (Claude will ask for confirmation)
- Preview deployments are safe for Claude to create autonomously

---

### Supabase

**Tier:** Tech

Supabase MCP lets Claude manage databases, run migrations, and query data.

**Setup:**

1. Get your project reference and service role key from your Supabase dashboard
2. Go to Project Settings > API

**Config entry:**

```json
{
  "supabase": {
    "type": "supabase",
    "project_ref": "your-project-ref",
    "service_role_key": "your-service-role-key"
  }
}
```

**Tips:**
- Always use MCP for migrations — never run SQL locally
- Service role bypasses RLS — use carefully
- Claude knows Supabase patterns (RLS, auth, storage) via the `supabase.md` rule file

---

### Exa

**Tier:** Consultant and Tech

Exa MCP lets Claude search the web with high-quality results.

**Setup:**

1. Get an API key at [exa.ai](https://exa.ai)

**Config entry:**

```json
{
  "exa": {
    "type": "exa",
    "api_key": "your-exa-api-key"
  }
}
```

**Tips:**
- Exa returns better results than generic web search for research tasks
- Works well with the `web-researcher` skill
- Rate limits apply — check your plan

---

## Starter Config Template

Here's a minimal `~/.super-mcp/config.json` to get started:

### Consultant Tier (minimal)

```json
{
  "gmail": {
    "type": "gmail",
    "credentials_path": "~/.secrets/gmail-credentials.json",
    "token_path": "~/.secrets/gmail-token.json"
  },
  "ticktick-mcp-v2": {
    "type": "ticktick",
    "client_id": "YOUR_CLIENT_ID",
    "client_secret": "YOUR_CLIENT_SECRET",
    "token_path": "~/.config/ticktick-mcp/token.json"
  },
  "exa": {
    "type": "exa",
    "api_key": "YOUR_EXA_API_KEY"
  }
}
```

### Tech Tier (full)

```json
{
  "gmail": {
    "type": "gmail",
    "credentials_path": "~/.secrets/gmail-credentials.json",
    "token_path": "~/.secrets/gmail-token.json"
  },
  "ticktick-mcp-v2": {
    "type": "ticktick",
    "client_id": "YOUR_CLIENT_ID",
    "client_secret": "YOUR_CLIENT_SECRET",
    "token_path": "~/.config/ticktick-mcp/token.json"
  },
  "github": {
    "type": "github",
    "token": "YOUR_GITHUB_PAT"
  },
  "vercel": {
    "type": "vercel",
    "token": "YOUR_VERCEL_TOKEN"
  },
  "supabase": {
    "type": "supabase",
    "project_ref": "YOUR_PROJECT_REF",
    "service_role_key": "YOUR_SERVICE_ROLE_KEY"
  },
  "exa": {
    "type": "exa",
    "api_key": "YOUR_EXA_API_KEY"
  }
}
```

---

## Troubleshooting

### "Package not found" or "Tool not available"

- Run `super-mcp health` to check package status
- Verify your config file has valid JSON (no trailing commas)
- Restart Claude Code after config changes

### Authentication Errors

- Gmail: Delete `~/.secrets/gmail-token.json` and re-authenticate
- TickTick: Re-run the OAuth flow — tokens expire
- GitHub: Verify your PAT hasn't expired and has correct scopes

### "Rate limited" Errors

- Most services have rate limits. Space out requests.
- Exa: Check your plan's request quota
- Gmail: Google imposes daily sending limits (~500/day for consumer accounts)

### MCP Server Won't Start

- Check Node.js version: `node --version` (need 18+)
- Check super-mcp is installed: `which super-mcp`
- Check config file syntax: `cat ~/.super-mcp/config.json | python3 -m json.tool`
- Check Claude Code MCP settings reference the correct config path

### Services Not Showing in Claude Code

- Restart Claude Code after adding new services
- Run `super-mcp health` to verify the service is connected
- Check that the service type matches what super-mcp expects

---

## Recommended Services by Tier

| Service | Consultant | Tech | Priority |
|---------|:---------:|:----:|----------|
| Gmail | Yes | Yes | Essential — email management |
| TickTick | Yes | Yes | Essential — task management |
| Exa | Yes | Yes | Recommended — web research |
| GitHub | Optional | Yes | Essential for Tech |
| Vercel | No | Yes | If deploying to Vercel |
| Supabase | No | Yes | If using Supabase |

Start with Gmail and TickTick. Add others as you need them.
