# Vercel Deployment Patterns

## Environment Variables
- Use Vercel CLI: `vercel env pull` to sync local
- Separate Preview/Production/Development values
- Never commit .env files
- Use `vercel env add` to set new variables

## Deployments
- `vercel --prod` for production
- `vercel` for preview deployment
- Preview URLs for PR review
- Automatic deployments from git pushes

## Domains
- Add via Vercel dashboard or `vercel domains add`
- DNS: A record to Vercel's recommended IP
- CNAME: www to [unique].vercel-dns.com
- SSL certificates handled automatically

## Edge Functions
- Use for auth, geo-routing, A/B testing
- Location: `middleware.ts` or `app/api/edge/`
- Limited runtime (no Node.js modules)
- ~25ms cold start, global distribution

## Serverless Functions
- Max 10s (hobby) / 60s (pro) timeout
- Cold starts: minimize dependencies
- Use Edge for low-latency requirements
- Bundle size affects cold start time

## Logs & Monitoring
- `vercel logs` for real-time logs
- Integrate with Axiom/Datadog for production
- Set up alerts for error rates
- Use Vercel Analytics for performance

## Build Optimization
- Cache dependencies between builds
- Use turbo for monorepos
- Optimize images at build time
- Tree-shake unused code
