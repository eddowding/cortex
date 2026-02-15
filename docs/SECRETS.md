# Secrets Management

Cortex needs API keys and tokens to connect to external services. This guide covers two approaches to storing them securely. Choose whichever fits your workflow.

---

## Option A: ~/.secrets/ Directory

The simplest approach. Store secrets as shell files in a hidden directory.

### Setup

```bash
# Create the directory with restricted permissions
mkdir -p ~/.secrets
chmod 700 ~/.secrets
```

### Storing a Secret

Create a file per service. Each file exports environment variables:

```bash
# ~/.secrets/gmail
export GMAIL_CLIENT_ID="your-client-id"
export GMAIL_CLIENT_SECRET="your-client-secret"
```

```bash
# ~/.secrets/github
export GITHUB_TOKEN="ghp_your-token-here"
```

```bash
# ~/.secrets/vercel
export VERCEL_TOKEN="your-vercel-token"
```

```bash
# ~/.secrets/exa
export EXA_API_KEY="your-exa-api-key"
```

### Using Secrets

Source the file before running a command that needs it:

```bash
source ~/.secrets/github
echo $GITHUB_TOKEN  # Now available in this shell session
```

In scripts:

```bash
#!/bin/bash
source ~/.secrets/cloudflare
curl -X GET "https://api.cloudflare.com/client/v4/zones" \
  -H "X-Auth-Email: $CLOUDFLARE_EMAIL" \
  -H "X-Auth-Key: $CLOUDFLARE_API_KEY"
```

### Security Considerations

**Do:**
- Set directory permissions to 700 (`chmod 700 ~/.secrets`)
- Set file permissions to 600 (`chmod 600 ~/.secrets/*`)
- Add `~/.secrets` to your global `.gitignore`
- Back up secrets separately (encrypted)

**Don't:**
- Commit secrets to any repository
- Share the directory via cloud sync (Dropbox, iCloud)
- Leave secrets in shell history (use `export` in files, not command line)

### Adding to Global .gitignore

```bash
echo ".secrets" >> ~/.gitignore_global
git config --global core.excludesfile ~/.gitignore_global
```

---

## Option B: Bitwarden CLI

For users who want a password manager-backed approach. Secrets live in your Bitwarden vault and are retrieved on demand.

### Installation

```bash
# macOS
brew install bitwarden-cli

# Or via npm
npm install -g @bitwarden/cli
```

### Initial Setup

```bash
# Login
bw login your@email.com

# Unlock (needed each session)
export BW_SESSION=$(bw unlock --raw)
```

### Storing Secrets

Create secure notes in Bitwarden for each service:

1. Open Bitwarden (web vault or desktop app)
2. Create a new **Secure Note**
3. Name it with a prefix like `cortex/gmail`, `cortex/github`
4. Add the secret values in the notes field
5. Sync: `bw sync`

Or via CLI:

```bash
# Create a login item with the API key as password
bw create item "$(echo '{"type":2,"name":"cortex/exa","notes":"YOUR_EXA_API_KEY","secureNote":{"type":0}}' | bw encode)"
```

### Retrieving Secrets

```bash
# Get a specific secret
bw get notes "cortex/github"

# Use in a script
export GITHUB_TOKEN=$(bw get notes "cortex/github")
```

### Using in Shell Scripts

```bash
#!/bin/bash
# Ensure session is unlocked
if [ -z "$BW_SESSION" ]; then
  export BW_SESSION=$(bw unlock --raw)
fi

export VERCEL_TOKEN=$(bw get notes "cortex/vercel")
vercel deploy --token $VERCEL_TOKEN
```

### Security Considerations

**Do:**
- Lock your vault when not in use (`bw lock`)
- Use a strong master password
- Enable 2FA on your Bitwarden account
- Use `--raw` flag to avoid JSON parsing issues

**Don't:**
- Store `BW_SESSION` in a file
- Leave the vault unlocked indefinitely
- Share vault items without Bitwarden's sharing feature

---

## Comparison

| Factor | ~/.secrets/ | Bitwarden CLI |
|--------|:-----------:|:-------------:|
| **Setup complexity** | Very simple | Moderate |
| **Cross-device sync** | Manual | Automatic |
| **Encryption at rest** | No (relies on filesystem permissions) | Yes (AES-256) |
| **Works offline** | Yes | Yes (cached vault) |
| **Speed** | Instant (file read) | Slight delay (vault unlock) |
| **Backup** | Manual | Automatic (cloud vault) |
| **Sharing** | Copy files | Bitwarden organizations |
| **Audit trail** | None | Bitwarden event log |
| **Best for** | Single machine, simple setup | Multiple machines, security-conscious |

### Recommendation

- **Starting out?** Use `~/.secrets/`. It's simple and works immediately.
- **Multiple machines?** Use Bitwarden. Secrets sync automatically.
- **Security-critical work?** Use Bitwarden. Encrypted at rest, audit trail, 2FA.
- **Both?** Some users keep low-risk keys in `~/.secrets/` for speed and sensitive credentials in Bitwarden.

---

## What Secrets Does Cortex Need?

| Service | Secret Type | Where Used |
|---------|-------------|-----------|
| Gmail | OAuth credentials + token | Email operations |
| TickTick | OAuth client ID + secret | Task management |
| GitHub | Personal access token | Code repos |
| Vercel | API token | Deployments |
| Supabase | Service role key | Database ops |
| Exa | API key | Web search |
| Cloudflare | Email + API key | DNS management |

Not all services are required. Start with what you need and add more later. See [MCP-SETUP.md](MCP-SETUP.md) for which services each tier uses.
