# Debugging & Verification Methodology

## Core Rules

### 1. NO FIXES WITHOUT ROOT CAUSE
Complete investigation before proposing fixes. Read errors carefully, reproduce consistently, check recent changes, gather evidence. Symptom fixes are failure.

### 2. NO COMPLETION CLAIMS WITHOUT VERIFICATION
Run the command, read full output, THEN claim success. "Should work" is not evidence.

### 3. TRACE BUGS BACKWARD
Find original trigger, don't fix at symptom point. Keep asking "what called this with bad value?" until you reach the source.

### 4. DEFENSE-IN-DEPTH REVIEW
After fixing root cause, add validation at every layer data passes through:
- Entry point validation
- Business logic guards
- Environment guards
- Debug logging

Make bugs structurally impossible.

### 5. THREE STRIKES RULE
If 3+ fix attempts fail, STOP - question the architecture, don't attempt fix #4.

### 6. DATA-FIRST DEBUGGING
When debugging data flow or integration issues, ALWAYS inspect the actual data before theorizing about causes.

**The Pattern:**
1. A component fails to receive/parse expected data
2. Instinct: investigate architecture, configurations, network, auth flows
3. Reality: the data format is simply different than expected

**The Fix:**
- Add console.log or equivalent at the exact failure point showing raw values
- Inspect the actual shape/format/encoding before any fix attempts
- Most "mysterious" integration bugs become obvious once you see the real data

**Anti-Pattern (avoid this):**
```
getSession() hangs -> must be auth architecture issue ->
try different auth methods -> still fails ->
investigate env vars -> still fails ->
add cookie parsing -> parsing fails ->
WHY? -> finally log the cookie value ->
see "base64-eyJ..." -> oh, there's a prefix ->
5-second fix
```

**Correct Pattern:**
```
getSession() hangs -> log what data IS available ->
see cookie exists -> log cookie value ->
see "base64-" prefix -> strip prefix -> done
```

> **Rule:** Never attempt a fix for data-related issues until you've printed the actual data at the failure point. "What does this value actually contain?" should be your first question, not your last.

---

## Investigation Process

1. **Read the error** - Understand exactly what failed
2. **Reproduce** - Confirm you can trigger the issue consistently
3. **Check recent changes** - What changed since it last worked?
4. **Gather evidence** - Logs, stack traces, state at failure
5. **Form hypothesis** - What could cause this specific error?
6. **Test hypothesis** - Add logging, check assumptions
7. **Fix root cause** - Not symptoms
8. **Verify fix** - Run the actual command, read output
9. **Add guards** - Make this bug impossible in future
