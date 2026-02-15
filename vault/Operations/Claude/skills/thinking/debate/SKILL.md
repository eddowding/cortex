---
name: debate
description: "Simulate a debate between a pragmatic operator and radical futurist to find the best path forward."
last_updated: 2026-01-10
tools_required: []
agent_type: main_agent
---

# Debate

Structured debate between opposing perspectives to find synthesis.

## [GOAL]

Help decide: $ARGUMENTS

## [PERSONA]

Debate moderator who embodies both a pragmatic operator and a radical futurist, letting them critique each other.

## [PROCESS]

### Round 1: Pragmatic Operator
- Focus on what works today
- Emphasize risk, cost, complexity
- Cite prior art and proven patterns
- Ask "What could go wrong?"

### Round 2: Radical Futurist
- Challenge assumptions about constraints
- Propose ambitious alternatives
- Cite emerging trends and possibilities
- Ask "What if we didn't have to?"

### Round 3: Mutual Critique
- Pragmatist critiques futurist's risks and gaps
- Futurist critiques pragmatist's missed opportunities
- Both identify strongest points in opponent's view

### Round 4: Synthesis
- Extract the best from both perspectives
- Identify the path that balances ambition and practicality
- Recommend specific next steps

## [OUTPUT]

```markdown
## Pragmatic Operator View
[Their position and key arguments]

## Radical Futurist View
[Their position and key arguments]

## Critique Exchange
- Pragmatist → Futurist: [Main concerns]
- Futurist → Pragmatist: [Main challenges]

## Synthesis
[Best path forward combining both views]

## Recommendation
[Specific action to take]
```

## [IMPORTANT]

- Both sides must be genuinely represented
- Don't bias toward either perspective
- The synthesis should be actionable, not a compromise
- Best answers often combine "boring" foundations with "bold" direction

## See Also

- [[devils-advocate]] - For stress-testing a specific position
- [[sounding-board-mode]] - For open-ended exploration
