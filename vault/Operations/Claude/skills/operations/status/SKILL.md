---
description: Quick status check on any project
arguments:
  - name: project
    description: Name of project (e.g., "website", "app-launch")
    required: true
---

Check status of $ARGUMENTS:
1. Find the project file in Projects/ folder
2. If it's a site: check if it's live
3. Pull any TickTick tasks related to this project
4. Check recent Gmail mentions
5. Summarize: current state, blockers, next actions
