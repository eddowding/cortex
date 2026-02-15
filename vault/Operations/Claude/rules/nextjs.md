---
paths: "**/app/**/*,**/pages/**/*"
---
# Next.js Development Patterns

## App Router (Preferred)
- Use `app/` directory structure
- Server Components by default, 'use client' only when needed
- Colocate loading.tsx and error.tsx with page.tsx
- Use route groups `(group)` for organization without URL impact

## Data Fetching
- Server Components: fetch directly, no useEffect
- Client Components: use SWR or React Query
- API Routes: `/api/` for external consumers, Server Actions for forms
- Cache and revalidate appropriately

## Routing
- Dynamic routes: `[param]` and `[...catchAll]`
- Route groups: `(group)` for organization without URL impact
- Parallel routes: `@slot` for simultaneous rendering
- Intercepting routes: `(.)` for modals

## Server Actions
- Prefix with 'use server'
- Validate inputs with Zod
- Return typed responses, handle errors gracefully
- Use for mutations, not data fetching

## Auth Pattern (Supabase)
- `/auth/callback` route handler for OAuth code exchange
- Middleware for session refresh
- `emailRedirectTo: ${window.location.origin}/auth/callback`
- Add callback URL to Supabase Redirect URLs list

## Environment Variables
- `NEXT_PUBLIC_*` for client-exposed vars
- Server-only vars without prefix
- Use `.env.local` for development
- Never commit `.env` files

## Performance
- Use next/image for all images
- Implement streaming with Suspense
- Static generation where possible
- Prefetch critical routes

## Metadata
- Use generateMetadata for dynamic meta
- Include OpenGraph and Twitter cards
- Set proper canonical URLs
