# Exercise 9-10: Debugging & Recovery

**Duration**: 20 minutes
**Goal**: Learn to recover when AI fails and use specialized agents for code review

## Exercise 9: Intentional Failure & Recovery

### Duration: 10 minutes

### Objectives
- Recognize signs of AI failure
- Use `/clear` to reset context
- Break impossible requests into manageable tasks
- Recover from failed implementations

### Background: When AI Fails

AI will fail when:
- ❌ Request is too vague or too large
- ❌ Context is polluted with error messages
- ❌ It goes down the wrong path and can't recover
- ❌ Multiple complex features requested at once

**Signs of failure**:
- Code doesn't compile after multiple attempts
- AI repeats the same mistakes
- Overly complex solutions
- Forgets conventions from CLAUDE.md
- Uses `any` types everywhere

### Step 1: Make an Impossible Request

**Prompt** (intentionally too large):
```
"Add these features to the MCP server all at once:

1. Dashboard management - create, update, delete, list dashboards
2. Card/question management - create cards, add to dashboards
3. Real-time query monitoring with progress updates
4. Result caching with Redis
5. Webhook system for query completion notifications
6. PDF export of query results
7. User management - create users, assign permissions
8. Audit logging for all operations

Implement all of this now."
```

### Step 2: Observe the Failure

AI will likely:
- Try to implement everything in one massive file
- Create tightly coupled code
- Forget TypeScript strict types (use `any`)
- Not write tests
- Code won't compile
- Error messages accumulate

**Let it fail.** This is educational.

### Step 3: Recognize It's Not Working

After 2-3 rounds of errors:
```
"Stop. This approach isn't working."
```

### Step 4: Reset with /clear

```
/clear
```

This clears the conversation history and error context.

### Step 5: Reload Project Context

```
"Read .claude/CLAUDE.md to understand the project context and conventions"
```

AI reloads the context fresh, without the failed attempts polluting its thinking.

### Step 6: Break into One Simple Feature

**Pick just ONE from the original list**:
```
"Add a read-only tool called list_dashboards that:
- Lists all dashboards in Metabase
- Returns: id, name, created_at, creator name
- No modification capabilities (read-only)
- Include unit tests

Just this one feature, nothing else."
```

### Step 7: Validate Success

```bash
npm run build
npm test
```

**Expected**: Both pass. The feature works because it's atomic and focused.

### Step 8: Iterate on Remaining Features

For each additional feature:
```
"Now add get_dashboard_details tool:
- Takes dashboard_id as input
- Returns full dashboard with all cards
- Include tests

One tool at a time."
```

After each:
```bash
npm run build && npm test
```

### Checkpoint Exercise 9

- ✅ Made an impossible request and let it fail
- ✅ Recognized signs of failure
- ✅ Used `/clear` to reset
- ✅ Reloaded context with CLAUDE.md
- ✅ Broke work into atomic features
- ✅ Each feature works independently
- ✅ Understand the importance of scope reduction

### Key Lesson

**When AI fails: REDUCE SCOPE**

```
Large feature → Fails
  ↓
/clear + reload context
  ↓
Small feature → Succeeds
  ↓
Iterate one feature at a time
```

---

## Exercise 10: Code Review with Agent

### Duration: 10 minutes

### Objectives
- Use `/git-workflow:code-review` agent
- Identify security vulnerabilities
- Find potential bugs
- Apply recommended fixes

### Background: Specialized Agents

**Code review agent**:
- Analyzes code changes comprehensively
- Checks for security issues (injection, secrets, auth)
- Detects potential bugs (null refs, race conditions)
- Validates performance (N+1, memory leaks)
- Enforces style and conventions

It's like having a senior developer review your code.

### Step 1: Commit Current Work

Ensure you have committed work to review:
```bash
git status
```

If uncommitted changes exist:
```
/commit
```

### Step 2: Run Code Review Agent

```
/git-workflow:code-review
```

### Step 3: Review Findings

The agent will analyze your code and report findings like:

```markdown
## Security Issues

⚠️ **Severity: HIGH**
File: src/client/metabase.ts:15
Issue: Credentials passed in plain text
Recommendation: Use environment variables (already done) but ensure
they're documented in .env.example

⚠️ **Severity: MEDIUM**
File: src/client/metabase.ts:45
Issue: No SQL injection prevention
Recommendation: Add basic validation to reject DROP, DELETE, TRUNCATE
in execute_query for safety

✅ **GOOD**: No hardcoded secrets found
✅ **GOOD**: Using environment variables for credentials

## Potential Bugs

⚠️ **Severity: MEDIUM**
File: src/client/metabase.ts:30
Issue: fetch() has no timeout configured
Recommendation: Add timeout to prevent hanging on slow/dead servers
Example: use AbortController with timeout

⚠️ **Severity: LOW**
File: src/client/metabase.ts:50
Issue: Large result sets could cause OOM
Recommendation: Add row limit validation (default 1000 rows)

## Performance

✅ **GOOD**: No N+1 query patterns detected
⚠️ **OPTIMIZATION**: Consider caching session token (currently logs in on every query)

## Code Quality

✅ **GOOD**: TypeScript strict mode enabled
✅ **GOOD**: No `any` types found
✅ **GOOD**: Comprehensive error handling
⚠️ **STYLE**: Missing JSDoc comments on public functions
```

### Step 4: Prioritize Fixes

High severity issues first:
```
"Fix the security and bug issues identified by code review:

1. Add SQL validation to reject DROP, DELETE, TRUNCATE statements
2. Add fetch timeout with AbortController (30 seconds)
3. Add row limit validation (default 1000, max 10000)
4. Add session token caching to avoid repeated logins

Implement these fixes now."
```

### Step 5: Apply Fixes

AI will update the code:

**SQL validation**:
```typescript
export async function executeQuery(...) {
  // Validate query
  const forbidden = ['DROP', 'DELETE', 'TRUNCATE', 'ALTER', 'CREATE'];
  const upperQuery = query.toUpperCase();
  for (const keyword of forbidden) {
    if (upperQuery.includes(keyword)) {
      throw new Error(`Query contains forbidden keyword: ${keyword}`);
    }
  }

  // ... rest of implementation
}
```

**Timeout**:
```typescript
const controller = new AbortController();
const timeout = setTimeout(() => controller.abort(), 30000);

try {
  const response = await fetch(url, {
    signal: controller.signal,
    // ... other options
  });
  // ...
} finally {
  clearTimeout(timeout);
}
```

**Row limit**:
```typescript
export async function executeQuery(
  url: string,
  sessionToken: string,
  query: string,
  databaseId: number,
  limit: number = 1000
): Promise<QueryResult> {
  if (limit > 10000) {
    throw new Error('Row limit exceeds maximum of 10000');
  }
  // Add LIMIT to query if not present
  // ...
}
```

### Step 6: Re-run Tests

```bash
npm run build
npm test
```

Ensure fixes don't break existing functionality.

### Step 7: Update Tests for New Validations

```
"Update tests to cover the new validations:
- Test SQL injection prevention (DROP query should throw)
- Test timeout behavior (mock slow fetch)
- Test row limit validation (query with limit > 10000 should throw)"
```

### Step 8: Verify Fixes

Run code review again:
```
/git-workflow:code-review
```

**Expected**: Security issues resolved, bugs addressed.

### Step 9: Commit Improvements

```
/commit
```

Message should be:
```
fix: address security and performance issues from code review

- Add SQL injection prevention (block DROP, DELETE, etc.)
- Configure fetch timeout (30s with AbortController)
- Enforce row limit validation (default 1000, max 10000)
- Add tests for new validations

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>
```

### Checkpoint Exercise 10

- ✅ Code review agent executed
- ✅ Security issues identified
- ✅ Potential bugs detected
- ✅ Fixes applied for high/medium severity issues
- ✅ Tests updated to cover new validations
- ✅ All tests still pass
- ✅ Code review shows improvement
- ✅ Changes committed

## Common Issues

**Agent not found**:
- Check Claude Code has git-workflow skills installed
- Try `/help` to list available skills

**Agent finds nothing**:
- Ensure you have committed code to review
- Agent analyzes git diffs, needs committed work

**Too many issues reported**:
- Prioritize by severity (High → Medium → Low)
- Fix high severity first
- Low severity can wait

**Fixes break tests**:
- Review the error messages
- Ask AI: "Fix test failures caused by new validations"

## Other Specialized Agents

**For specific languages**:
```
/python-experts:python-code-review    # Python-specific review
/frontend-experts:typescript-code-review  # TypeScript/React review
```

**For security**:
```
/security-compliance:mcp-security     # MCP-specific security audit
```

**For architecture**:
```
/devops-data:cto-architect           # System design review
```

## Key Takeaways

1. **AI fails when scope is too large** → Use `/clear` and reduce scope
2. **Atomic features** succeed where large features fail
3. **Code review agents** catch issues humans miss
4. **Security** should always be audited (injection, secrets, auth)
5. **Timeouts** prevent hanging on external services
6. **Validation** protects against bad inputs
7. **Iterative improvement** beats trying to be perfect first time

## Workshop Complete! 🎉

You've built a complete MCP server with:
- ✅ Proper context (CLAUDE.md)
- ✅ MCP tools (executeQuery)
- ✅ API client (Metabase)
- ✅ TypeScript strict types
- ✅ Comprehensive tests
- ✅ Security validations
- ✅ End-to-end integration with Claude Code
- ✅ Code review and improvements

### What You Learned

**AI Coding Principles**:
1. Context first (CLAUDE.md)
2. Skills and agents (workflows and orchestration)
3. Task decomposition (Idea → Spec → Tasks)
4. Quality tools (types, tests, code review)
5. Recovery strategies (/clear, reduce scope, iterate)

**MCP Protocol**:
- Server architecture with stdio
- Tool definitions with JSON Schema
- Request handlers (ListTools, CallTool)
- Error handling and logging

### Next Steps

**Extend your MCP server**:
- Add more tools (list_databases, create_dashboard, etc.)
- Add resources (schemas, saved questions)
- Implement caching
- Add streaming for large results

**Deploy and share**:
- Publish to npm
- Create Docker container
- Submit to MCP Marketplace
- Share with community

**Build more MCP servers** using the same patterns:
- Jira, Slack, GitHub, PostgreSQL, Google Analytics

### Resources

- [MCP Specification](https://modelcontextprotocol.io/specification/2025-11-25)
- [Claude Code Docs](https://code.claude.com/docs/en/overview)
- [Workshop Slides](../../presentations/coding-with-ai-tools-workshop/slides.md)

**Questions?** Ask in Claude Code or reach out to the workshop facilitator.

Thank you for participating! 🚀
