# Exercise 6-8: Quality & Validation

**Duration**: 40 minutes
**Goal**: Ensure code quality with TypeScript strict mode, comprehensive tests, and end-to-end validation

## Exercise 6: TypeScript Strict Mode

### Duration: 10 minutes

### Objectives
- Verify strict TypeScript configuration
- Add complete type definitions for Metabase API
- Eliminate all implicit `any` types
- Catch type errors at compile time

### Background: Why Strict Types?

**The problem**:
```typescript
// Without strict types
function login(creds) {  // any
  return fetch(url, { body: creds });  // Wrong! Need to stringify
}
```

AI doesn't see the error. Code compiles but fails at runtime.

**With strict types**:
```typescript
function login(creds: LoginRequest): Promise<Response> {
  return fetch(url, {
    body: JSON.stringify(creds)  // Type system catches missing stringify
  });
}
```

TypeScript catches the error before you run the code.

### Step 1: Verify tsconfig.json

Open `tsconfig.json` and confirm these settings:

```json
{
  "compilerOptions": {
    "strict": true,                      // ✅ Master strict switch
    "noImplicitAny": true,               // ✅ No implicit any types
    "strictNullChecks": true,            // ✅ Handle null/undefined
    "noUnusedLocals": true,              // ✅ No unused variables
    "noUnusedParameters": true,          // ✅ No unused params
    "noImplicitReturns": true,           // ✅ All paths return
    "noFallthroughCasesInSwitch": true   // ✅ No fallthrough cases
  }
}
```

All should already be enabled in the starter repo.

### Step 2: Review Metabase Types

Check `src/types/metabase.ts` - it should already have basic types.

Ask AI to enhance them:
```
"Review src/types/metabase.ts and ensure all Metabase API types
are complete and strictly typed.

Add any missing fields based on Metabase API documentation:
- LoginResponse might have more fields
- QueryColumn should have all metadata fields
- QueryResponse might have status, error fields
- Add MetabaseError type for error responses

Ensure no 'any' types except in QueryResult.rows (acceptable for unknown data)."
```

### Step 3: Type the Client Completely

```
"Review src/client/metabase.ts and ensure all functions are
strictly typed with no implicit any.

Specifically check:
- All fetch() calls have proper types
- All JSON parsing is typed
- All error paths are handled
- Return types are explicit and complete

Fix any type issues found."
```

### Step 4: Run Type Checker

```bash
npm run typecheck
```

**Expected**:
```
Found 0 errors
```

If errors appear, they'll show line numbers. AI can see them:
```
"Fix these TypeScript errors"
```

### Step 5: Verify No 'any' Types

```bash
# Search for any 'any' types
grep -r ": any" src/
grep -r "as any" src/

# Only acceptable: QueryResult.rows (truly unknown data)
```

### Checkpoint Exercise 6

- ✅ tsconfig.json has strict mode enabled
- ✅ All Metabase types are complete
- ✅ Client functions fully typed
- ✅ `npm run typecheck` passes
- ✅ No implicit `any` types (except QueryResult.rows)
- ✅ Error handling typed correctly

---

## Exercise 7: Unit Tests

### Duration: 15 minutes

### Objectives
- Write comprehensive Jest tests
- Mock external dependencies (Metabase API)
- Test success and failure cases
- Achieve >80% code coverage

### Background: Why Test?

AI can write code that compiles but doesn't work. Tests are proof.

**Types check structure. Tests check behavior.**

### Step 1: Create Test Fixtures

```
"Create test/fixtures/metabase-responses.json with mock data:

{
  "loginSuccess": { "id": "test-session-token" },
  "loginFailure": { "message": "Invalid credentials" },
  "querySuccess": {
    "data": {
      "rows": [[1, "Alice"], [2, "Bob"]],
      "cols": [
        { "name": "id", "display_name": "ID", "base_type": "type/Integer" },
        { "name": "name", "display_name": "Name", "base_type": "type/Text" }
      ]
    }
  },
  "queryFailure": {
    "message": "Query execution failed",
    "errors": { "query": "Syntax error near 'SELCT'" }
  }
}

Make it importable as JSON module."
```

### Step 2: Test Metabase Client

```
"Create comprehensive tests in test/client/metabase.test.ts

For login():
1. Success case:
   - Mock fetch to return loginSuccess fixture
   - Verify returns session token
   - Verify fetch called with correct URL and payload

2. HTTP 401 error:
   - Mock fetch with ok: false, status: 401
   - Verify throws error mentioning 'authentication failed'

3. Network error:
   - Mock fetch to reject with network error
   - Verify throws error with context

For executeQuery():
1. Success case:
   - Mock fetch to return querySuccess fixture
   - Verify returns { columns: ['ID', 'Name'], rows: [[1,'Alice'],[2,'Bob']] }
   - Verify fetch called with X-Metabase-Session header

2. Invalid query (HTTP 400):
   - Mock fetch with 400 status and queryFailure
   - Verify throws error with query text in message

3. Session expired (HTTP 401):
   - Mock fetch with 401 status
   - Verify throws error mentioning 'session' or 'authentication'

Use jest.fn() for mocking, beforeEach to reset mocks."
```

### Step 3: Test Tool Schema

```
"Create test/tools/execute-query.test.ts

Tests for executeQueryTool:
1. Has required fields (name, description, inputSchema)
2. name is 'execute_query'
3. inputSchema is valid JSON Schema with type 'object'
4. inputSchema.properties has 'query' and 'database_id'
5. Both are marked as required
6. query is type 'string', database_id is type 'number'

These tests validate the tool definition for MCP compliance."
```

### Step 4: Run Tests

```bash
npm test
```

**Expected output**:
```
PASS test/client/metabase.test.ts
  login
    ✓ should return session token on success
    ✓ should throw error on HTTP 401
    ✓ should throw error on network failure
  executeQuery
    ✓ should return formatted results on success
    ✓ should throw error on invalid query
    ✓ should throw error on session expiry

PASS test/tools/execute-query.test.ts
  executeQueryTool
    ✓ should have all required fields
    ✓ should have correct name
    ✓ should have valid JSON Schema
    ✓ should require query and database_id

Tests: 10 passed, 10 total
```

### Step 5: Check Coverage

```bash
npm test -- --coverage
```

Review the coverage report. Aim for:
- **Statements**: >80%
- **Branches**: >75%
- **Functions**: >80%
- **Lines**: >80%

If coverage is low:
```
"Add tests for uncovered branches in src/client/metabase.ts"
```

### Checkpoint Exercise 7

- ✅ Test fixtures created
- ✅ Client tests cover success and error cases
- ✅ Tool schema tests validate MCP compliance
- ✅ All tests pass
- ✅ Code coverage >80%
- ✅ Tests use mocks (no real API calls)

---

## Exercise 8: Integration Test

### Duration: 15 minutes

### Objectives
- Build the MCP server
- Configure it in Claude Code
- Test with real Claude Code queries
- Validate end-to-end functionality

### Background: Integration vs Unit Tests

- **Unit tests**: Test individual functions in isolation (with mocks)
- **Integration tests**: Test the whole system working together

For MCP servers, the ultimate integration test is: **Does it work in Claude Code?**

### Step 1: Build the Server

```bash
npm run build
```

Verify `dist/index.js` is created:
```bash
ls -lh dist/
# Should show index.js and other compiled files
```

### Step 2: Configure Claude Code

Open or create `.claude/settings.json`:

```json
{
  "mcpServers": {
    "metabase": {
      "command": "node",
      "args": ["/absolute/path/to/metabase-mcp-workshop/dist/index.js"],
      "env": {
        "METABASE_URL": "http://localhost:3000",
        "METABASE_USERNAME": "demo@metabase.com",
        "METABASE_PASSWORD": "metabase123"
      }
    }
  }
}
```

**Important**:
- Replace `/absolute/path/to/` with your actual path
- Update Metabase credentials for your instance
- Use absolute path, not relative

Get absolute path:
```bash
pwd
# Copy the output and append /dist/index.js
```

### Step 3: Restart Claude Code

1. Completely quit Claude Code (Cmd+Q / Ctrl+Q)
2. Start Claude Code again
3. Check logs for errors:
   ```bash
   tail -f ~/.claude/logs/mcp-server-metabase.log
   ```

**Expected log**:
```
Metabase MCP Server running on stdio
```

### Step 4: Test with Simple Query

In Claude Code main interface:
```
"List available tools from the Metabase MCP server"
```

**Expected**: Claude responds listing the `execute_query` tool.

### Step 5: Execute a Real Query

```
"Use the Metabase MCP to execute this query on database 1:

SELECT id, name, email
FROM users
LIMIT 5"
```

**What happens**:
1. Claude detects the executeQuery tool is available
2. Calls your MCP server via stdio
3. Your server logs in to Metabase
4. Executes the SQL query
5. Returns formatted results
6. Claude presents them to you in a readable format

### Step 6: Test Error Handling

```
"Execute an invalid SQL query:

SELCT * FORM users"
```

**Expected**: Claude shows an error message from Metabase about syntax error.

### Step 7: Test Missing Database

```
"Execute query on database 999:

SELECT * FROM users"
```

**Expected**: Error about database not found.

### Checkpoint Exercise 8

- ✅ MCP server builds successfully
- ✅ Configured in Claude Code settings
- ✅ Claude Code detects the tool
- ✅ Successfully executes queries
- ✅ Returns formatted results
- ✅ Handles errors gracefully
- ✅ End-to-end workflow confirmed

## Common Issues

**"MCP server not found"**:
- Check absolute path in settings.json
- Verify `dist/index.js` exists
- Check file permissions (should be readable)

**"Connection error"**:
- Verify Metabase URL is correct and accessible
- Check credentials are valid
- Look at server logs: `~/.claude/logs/mcp-server-metabase.log`

**"Tool not available"**:
- Restart Claude Code completely (Cmd+Q)
- Check server logs for initialization errors
- Verify ListToolsRequest handler returns the tool

**"Authentication failed"**:
- Check METABASE_USERNAME and METABASE_PASSWORD
- Try logging in via Metabase web UI with same credentials
- Check Metabase server is running

**Claude doesn't use the tool automatically**:
- Be explicit: "Use the Metabase MCP to execute..."
- Claude may need hints about which tool to use

## Debugging Tips

**Check server logs**:
```bash
tail -f ~/.claude/logs/mcp-server-metabase.log
```

**Test server manually**:
```bash
# Run server directly
node dist/index.js

# Should log: "Metabase MCP Server running on stdio"
# Press Ctrl+C to exit
```

**Validate environment variables**:
```bash
# In Claude Code settings.json env section
echo $METABASE_URL
# Should print your Metabase URL
```

## Key Takeaways

1. **TypeScript strict mode** catches errors before runtime
2. **Unit tests** validate individual functions work correctly
3. **Integration tests** (with real Claude Code) prove the whole system works
4. **MCP servers** communicate via stdio (stdin/stdout)
5. **Absolute paths** are required in Claude Code MCP configuration
6. **Environment variables** keep credentials out of code

## Next Steps

Continue to [Exercise 9-10: Debugging & Recovery](./05-debugging.md) to learn how to handle AI failures and code review.
