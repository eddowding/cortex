# Obsidian Setup Guide

Cortex is designed as an Obsidian vault. This guide covers recommended configuration, plugins, and tips for using Obsidian alongside Claude Code.

---

## Opening the Vault

1. Download [Obsidian](https://obsidian.md) (free for personal use)
2. Open Obsidian
3. Select "Open folder as vault"
4. Navigate to your Cortex directory (e.g., `~/cortex`)
5. Obsidian will detect the `.obsidian/` config directory and apply settings

---

## Recommended Plugins

Cortex ships with a `community-plugins.json` that lists recommended plugins. You need to install them manually (Obsidian doesn't auto-install from this file).

### Essential Plugins

| Plugin | Purpose | How It Helps |
|--------|---------|-------------|
| **Templater** | Template engine | Create journal entries, project files, meeting notes from templates |
| **Dataview** | Query engine | Create dynamic views of tasks, projects, and metadata |
| **Calendar** | Calendar view | Navigate journal entries by date, see daily notes at a glance |
| **Tasks** | Task management | Track to-dos across all files with due dates and priorities |
| **Periodic Notes** | Daily/weekly notes | Auto-create daily and weekly note files |
| **Obsidian Git** | Version control | Auto-commit vault changes, sync across machines |

### Installing Plugins

1. Open Settings (gear icon or `Cmd+,`)
2. Go to **Community Plugins**
3. Click **Turn on community plugins** (if first time)
4. Click **Browse**
5. Search for each plugin by name and click **Install**, then **Enable**

### Plugin Configuration

#### Templater

- **Template folder:** `Operations/Templates/`
- **Trigger on new file creation:** Enable
- Create templates for common file types (journal entries, project files, meeting notes)

#### Dataview

No special configuration needed. Use inline queries in your Markdown files:

````markdown
```dataview
TABLE status, priority
FROM "Projects"
SORT priority ASC
```
````

#### Calendar

- **Default note format:** `YYYY-MM-DD`
- **Note folder:** `Journal/`
- Click any date to create/open that day's journal entry

#### Tasks

- Works with standard Markdown checkboxes: `- [ ] Task description`
- Add due dates: `- [ ] Task description [due:: 2026-02-20]`
- Query tasks across files with Dataview

#### Periodic Notes

- **Daily note format:** `YYYY-MM-DD`
- **Daily note folder:** `Journal/`
- **Weekly note format:** `YYYY-[W]ww`
- **Weekly note folder:** `Journal/Weeks/`

#### Obsidian Git

- **Auto-commit interval:** 30 minutes (or your preference)
- **Commit message:** `Auto-commit: {{date}}`
- **Auto-pull on open:** Enable
- **Auto-push after commit:** Enable (if you want cloud backup)

---

## Optional Plugins

These are useful but not required:

| Plugin | Purpose |
|--------|---------|
| **Kanban** | Visual project boards |
| **Excalidraw** | Diagrams and sketching |
| **Quick Switcher++** | Fast file navigation |
| **Outliner** | Better list editing |
| **Advanced Tables** | Easy Markdown table editing |
| **Tag Wrangler** | Manage and rename tags |

---

## Theme Recommendations

Cortex works with any theme. Some good options:

| Theme | Style | Notes |
|-------|-------|-------|
| **Minimal** | Clean, focused | Most popular. Pairs well with the Minimal Theme Settings plugin. |
| **Things** | Apple-inspired | Clean task management aesthetic |
| **Blue Topaz** | Feature-rich | Many customization options |
| **Default** | Obsidian's default | Simple, reliable, no setup |

To install a theme: Settings > Appearance > Themes > Browse.

---

## Key Settings

The `.obsidian/app.json` file in Cortex sets these defaults:

| Setting | Value | Why |
|---------|-------|-----|
| Always update links | true | Moving files won't break cross-references |
| New file location | `Inbox/` folder | Unsorted files land in one place |
| Attachment folder | `Knowledge/Attachments/` | Images and files stay organized |
| Line numbers | On | Easier to reference specific lines |
| Spellcheck | On | Catch typos in notes |
| Readable line length | On | Comfortable reading width |

### Settings You May Want to Change

Open Settings (`Cmd+,`) and explore:

- **Editor > Default view:** "Source mode" (raw Markdown) vs "Live Preview" (rendered)
- **Editor > Vim key bindings:** Enable if you're a Vim user
- **Files & Links > Detect all extensions:** Enable to see non-Markdown files
- **Files & Links > Default location for new notes:** Already set to `Inbox/`

---

## Using Obsidian Alongside Claude Code

Obsidian and Claude Code work on the same files. Here's how to use them together effectively.

### The Workflow

1. **Obsidian** is your reading and browsing interface — navigate files, review dashboards, read the briefing
2. **Claude Code** is your action interface — execute tasks, draft emails, manage projects
3. Changes made by either tool are immediately visible to the other (they read the same files)

### Tips

**Keep Obsidian open while using Claude Code.** When Claude updates your Daily Briefing or This-Week files, you'll see the changes in real-time in Obsidian.

**Use Obsidian's graph view** to understand connections between projects, clients, and topics. This gives you a visual map that complements Claude's text-based navigation.

**Use Obsidian for reviewing, Claude for writing.** Claude drafts emails, updates project files, and manages tasks. You review the output in Obsidian's comfortable reading interface.

**Link liberally.** Use `[[wikilinks]]` in your notes. Both Obsidian and Claude understand them, and they make navigation fast.

**Don't worry about conflicts.** Claude Code reads files before editing them. As long as you're not editing the same file simultaneously in both Obsidian and Claude Code, there's no conflict risk. If you are editing simultaneously, save in Obsidian first, then let Claude re-read.

### Keyboard Shortcuts Worth Learning

| Shortcut | Action |
|----------|--------|
| `Cmd+O` | Quick file switcher |
| `Cmd+P` | Command palette |
| `Cmd+Shift+F` | Search across all files |
| `Cmd+E` | Toggle edit/preview mode |
| `Cmd+Click` | Open link in new pane |
| `Cmd+N` | New note |

---

## Folder Visibility

Some Cortex directories contain system files (like `Operations/Claude/`). In Obsidian, you can hide these:

1. Settings > Files & Links > Excluded files
2. Add patterns like `Operations/Claude/agents/*` if you don't want to see agent files

However, keeping them visible is fine — they're just Markdown files and won't clutter your workspace much.

**Important:** Don't reorganize `Cockpit/` or `Operations/`. Claude Code depends on these paths. Everything else is flexible.

---

## Wikilinks

Cortex uses Obsidian's wikilink format for cross-references:

```markdown
See [[Cockpit/Chief-of-Staff]] for current priorities.
Review [[Projects/MyProject/README]] for project status.
```

Claude understands wikilinks and can follow them. When Claude references a file with `[[path/file]]`, it maps to `path/file.md`.

---

## Syncing Across Devices

If you want your vault on multiple machines:

### Option 1: Git (recommended)

The Obsidian Git plugin handles this automatically. Push to a private GitHub repo.

```bash
# Initial setup
cd ~/cortex
git init
git remote add origin git@github.com:yourusername/cortex.git
git add -A
git commit -m "Initial vault"
git push -u origin main
```

Then enable auto-push in the Obsidian Git plugin settings.

### Option 2: iCloud / Dropbox / OneDrive

Place your vault in a synced folder. This works but can occasionally cause conflicts with `.obsidian/` config files.

**Tip:** If using cloud sync, add `.obsidian/workspace.json` to `.gitignore` — it changes frequently and causes unnecessary conflicts.

### Option 3: Obsidian Sync (paid)

Obsidian's official sync service. Most reliable but costs $8/month.

### What NOT to Sync

- `~/.secrets/` — Never sync credentials
- `.obsidian/workspace.json` — Device-specific layout
- MCP config files — Device-specific paths

---

## Troubleshooting

**"Community plugins" option is missing:** You need to disable Restricted Mode first. Settings > Community Plugins > Turn on community plugins.

**Plugin not working after install:** Make sure you clicked both "Install" AND "Enable". They're separate steps.

**Files not showing up:** Check that the file extension is `.md` and the file is inside the vault directory.

**Vault feels slow:** Large vaults (10,000+ files) may need the "Excluded files" setting to skip directories like `node_modules/` or `.git/`.

---

## Quick Start Checklist

After opening the vault in Obsidian:

- [ ] Enable community plugins (Settings > Community Plugins)
- [ ] Install the 6 essential plugins listed above
- [ ] Configure Periodic Notes to point to `Journal/`
- [ ] Star `Cockpit/Chief-of-Staff.md` and `Cockpit/Daily-Briefing.md`
- [ ] Choose a theme (or stick with default)
- [ ] Set up Obsidian Git if you want version control
- [ ] Try the graph view to see your vault's structure
