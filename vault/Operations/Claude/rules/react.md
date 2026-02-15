---
paths: "**/*.tsx,**/*.jsx"
---
# React Development Patterns

## Component Structure
- Use function components with explicit prop types (NO `React.FC`)
- Props interface above component, exported for reuse
- Destructure props in function signature
- One component per file for non-trivial components

## State Management
- Use discriminated unions for complex state
- Prefer useReducer for state with multiple sub-values
- Local state first, lift when needed
- Context for cross-cutting concerns only

## Hooks
- Custom hooks for reusable logic (prefix with `use`)
- Memoize expensive computations with useMemo
- Memoize callbacks passed to children with useCallback
- Extract complex effects into custom hooks

## Event Handlers
- Type all event handlers explicitly
- Name pattern: `handle{Element}{Event}` (e.g., `handleButtonClick`)
- Avoid inline handlers in JSX for complex logic

## Performance
- Lazy load heavy components with React.lazy + Suspense
- Use React.memo for expensive pure components
- Avoid inline object/function definitions in JSX
- Split large components into smaller, memoizable pieces

## Error Boundaries
- Wrap major UI sections in error boundaries
- Provide meaningful fallback UI
- Log errors for debugging

## Testing
- Test behavior, not implementation
- Use React Testing Library patterns
- Mock external dependencies, not internal modules
