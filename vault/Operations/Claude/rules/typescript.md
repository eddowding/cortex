---
paths: "**/*.ts,**/*.tsx"
---
# TypeScript Implementation Guidelines

## Type Safety
- NO `any` types - use `unknown` when necessary
- NO `@ts-ignore` or type assertions to bypass checks
- Enable strict mode in tsconfig.json
- Use exhaustive type checking with `never` type for discriminated unions

## Null Handling
- Explicit null/undefined checks required
- Use optional chaining (`?.`) and nullish coalescing (`??`)
- Never assume value existence
- NO unchecked non-null assertions (`!`)

## Dependency Injection
- Pass dependencies as parameters, never create internally
- Use small, focused interfaces for dependency contracts
- Avoid tight coupling

## State Management
- Use discriminated unions for state machines
- Leverage `never` type for exhaustive checking
- NEVER use boolean flags for complex states
- Implement proper state transitions

## Immutability
- Mark properties `readonly` by default
- Use `ReadonlyArray<T>` for arrays
- NEVER mutate parameters
- Prefer const over let/var

## Error Handling
- Create custom error classes for different failure scenarios
- Use Result pattern for expected errors (not exceptions)
- NEVER throw strings or raw errors
- Handle all Promise rejections

## React Patterns
- Explicit typing for component props (required)
- NO `React.FC` convention
- Use function components with proper typing
- Type all event handlers

## PROHIBITED
- `any` types
- `@ts-ignore`
- Parameter mutation
- `var` declarations
- Unhandled Promise rejections
- Loose equality (`==`)
- Unchecked non-null assertions (`!`)
- Skipping external data validation
