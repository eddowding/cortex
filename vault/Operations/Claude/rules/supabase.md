# Supabase Patterns

## General Principles
- Use Supabase MCP for ALL migrations and queries
- Never use local Supabase - all instances are remote
- Service role is for system ops only - never for admin user data access

## RLS Admin Access Pattern

**For any Supabase project, use this pattern for admin access:**

### 1. Create ONE `is_admin()` function with SECURITY DEFINER:
```sql
CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS boolean
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  RETURN EXISTS (
    SELECT 1 FROM user_profiles
    WHERE id = (SELECT auth.uid()) AND role = 'admin'
  );
END;
$$;
```

### 2. Use in ALL RLS policies with SELECT wrapper (for caching):
```sql
CREATE POLICY "admin_access" ON table_name
USING ((SELECT is_admin()) OR user_id = (SELECT auth.uid()));
```

### Key Principles
- Views accessing auth.users need service role - auth schema not accessible via normal RLS
- Always use SELECT wrapper around function calls in policies for query plan caching
