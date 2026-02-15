---
description: Execute a task autonomously - Claude handles it end-to-end
arguments:
  - name: task
    description: The task to execute (e.g., "house insurance research", "create invoice")
    required: true
---

Execute "{{task}}" autonomously:

1. Understand what the task requires
2. Gather necessary information (search files, web, email as needed)
3. Execute the task completely - don't just research, actually DO it:
   - For research: compile findings into actionable document
   - For emails: draft ready to send
   - For documents: create the actual file
   - For admin: complete the action
4. Report back with:
   - What was done
   - Any outputs created (files, drafts, etc.)
   - Any decisions that still need {USER_NAME}'s input
   - Next steps if applicable

If the task requires {USER_NAME}'s approval at any point (sending emails, making purchases, etc.), pause and ask before proceeding.

Mark the task as complete in TickTick if successful.
