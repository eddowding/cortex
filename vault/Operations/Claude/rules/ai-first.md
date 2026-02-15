# AI-First Development Principles

Based on Greg Detre's methodology. Apply when planning features, managing context, or working on documentation.

## Mindset Shift
> Let go of the idea that you are there to write code. Your job is to be a manager of an AI team of developers.

## Context Management
- Invest in evergreen documentation with cross-references
- Regular documentation housekeeping - update, consolidate, remove obsolete
- Provide signposts: well-named files, clear references between docs
- Address root causes: "Fix inputs, not outputs"
- When you see the same problem twice, fix the underlying system

## Quality Control
- Catch errors at compile-time or test-time, not human-review-time
- Blended productivity = minimize quicksand, not maximize burst speed
- If stuck after 2-3 tries, switch to a different model/approach
- Progress is bursty - have fortitude during troughs

## Planning Documents
For big features, use this workflow:
1. **Sounding board** - Requirements gathering conversation
2. **Write planning doc** - Break into strategic stages
3. **Critique** - Ask another AI to critique the plan
4. **Execute stage-by-stage** - Review/test/debrief between stages
5. **Compact** - Run /compact before proceeding to next stage

## Housekeeping Tasks (Regular)
- Update out-of-date docs
- Fix linter/type-checker issues
- Cull/consolidate broken tests
- Remove dead code and unused dependencies
- Make automated tests work/relevant/high-coverage

## Working in Parallel
- Use separate worktrees for features touching different areas
- Minimize merge conflicts through planning doc stages
- Each stage should end with working code
- Launch subagents for independent, non-conflicting work

## Fix Inputs, Not Outputs
When the 'factory' produces wrong output, improve the inputs:
- Add documentation for best practices/gotchas
- Improve CLAUDE.md instructions
- Strengthen type definitions for compile-time checking
- Write better tests
- Consider switching to a 3rd-party library

## Key Insight
> "If we see the same error or problem more than a couple of times, it's a sign that we need to address an underlying cause."

## Evidence-Based Prompting
- Reference specific files and docs rather than expecting AI to find them
- Include examples of desired output
- Break complex tasks into stages with clear deliverables
- Use planning docs as context after /compact
