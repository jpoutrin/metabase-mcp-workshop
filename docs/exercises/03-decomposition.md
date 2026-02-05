# Exercise 4-5: Task Decomposition

**Duration**: 40 minutes
**Goal**: Plan and implement the executeQuery MCP tool using structured decomposition

## Exercise 4: Plan Mode

### Duration: 15 minutes

### Objectives
- Learn the Idea → Spec → Tasks methodology
- Use Plan Mode (Shift + Tab) to design implementation
- Get AI to ask clarifying questions
- Generate a structured plan before coding

### Background: Why Decompose?

**The problem with vague requests**:
```
❌ "Add Metabase functionality"

Too vague:
- Which functionality? (query, dashboards, users?)
- How should it work?
- What about errors?
- How to test?
```

AI will improvise and likely fail.

**The solution**:
```
✅ Idea: "Add query execution"
✅ Spec: "executeQuery tool, takes SQL + DB ID, returns rows"
✅ Tasks: [Schema, Client, Handler, Tests] - atomic steps
```

### Step 1: Activate Plan Mode

In Claude Code, press **Shift + Tab** or type `/plan`

This enters a special mode where AI focuses on planning, not coding.

### Step 2: Describe Your Goal

```
"I want to add an MCP tool called executeQuery that allows
Claude to execute SQL queries on Metabase and get results.

Before we code, create a detailed implementation plan with:
- Tool schema design
- Required functions
- Tasks in logical order
- Validation criteria for each task
- Dependencies between tasks"
```

### Step 3: Answer AI's Questions

Plan Mode AI will ask clarifying questions like:

**Q: "What format should the query be in?"**
A: "Plain SQL string (e.g., SELECT * FROM users LIMIT 10)"

**Q: "How should we handle query errors?"**
A: "Throw descriptive Error with query context"

**Q: "What output format?"**
A: "JSON with { columns: string[], rows: any[][] }"

**Q: "Should we validate SQL?"**
A: "Basic validation: non-empty string, limit 1000 rows"

**Q: "Session management?"**
A: "Environment variables for login, cache session token"

### Step 4: Review Generated Plan

AI should produce a plan like:

```markdown
# Implementation Plan: executeQuery Tool

## Overview
Create an MCP tool that executes SQL queries on Metabase via REST API.

## Architecture
- Tool: execute_query (exposed to Claude)
- Client: MetabaseClient (API wrapper)
- Types: TypeScript interfaces for requests/responses
- Tests: Unit tests with mocked API

## Tasks

### Task 1: Define Tool Schema (5 min)
**File**: `src/tools/execute-query.ts`
**What**: Export tool definition with JSON Schema
**Schema**:
- name: "execute_query"
- description: "Execute SQL query on Metabase database"
- inputSchema:
  - query: string (required)
  - database_id: number (required)

**Validation**: Export compiles, follows MCP tool structure

### Task 2: Create Metabase Client (15 min)
**File**: `src/client/metabase.ts`
**Functions**:
- login(url, user, pass): Promise<string> - Get session token
- executeQuery(url, token, query, dbId): Promise<QueryResult> - Run query

**Error handling**:
- 401: Auth failed
- 400: Invalid query
- 500: Server error

**Validation**: Functions compile with strict types, no any

### Task 3: Implement Tool Handler (10 min)
**File**: `src/index.ts`
**What**: Update CallToolRequest handler
**Logic**:
1. Check if tool name is "execute_query"
2. Parse arguments (query, database_id)
3. Validate inputs (non-empty, positive DB ID)
4. Call client.login() then client.executeQuery()
5. Format result as MCP response
6. Catch errors and return descriptive messages

**Validation**: npm run build succeeds, handler logic is clear

### Task 4: Add Unit Tests (10 min)
**Files**:
- `test/client/metabase.test.ts` - Test client functions
- `test/tools/execute-query.test.ts` - Test tool schema and handler

**Test cases**:
- login() success → returns token
- login() failure → throws error
- executeQuery() success → returns formatted results
- executeQuery() invalid query → throws error
- Tool handler with valid input → calls client correctly
- Tool handler with invalid input → throws validation error

**Mocking**: Mock fetch() with jest.fn(), no real API calls

**Validation**: npm test passes all tests

### Task 5: Environment Configuration (5 min)
**What**: Document how to configure the MCP server
**File**: Update README with .claude/settings.json example
**Validation**: Clear instructions for end users

## Dependencies
- Task 2 → Task 3 (handler needs client)
- Task 1 → Task 3 (handler needs schema)
- Tasks 1-3 → Task 4 (tests need implementations)

## Success Criteria
- ✅ All tasks completed in order
- ✅ npm run build: no errors
- ✅ npm test: all pass
- ✅ No TypeScript any types
- ✅ Error handling for all edge cases
```

### Step 5: Validate and Exit Plan Mode

If the plan looks good:
```
"This plan is clear and complete. Let's proceed with implementation.
Exit plan mode."
```

If you want adjustments:
```
"Add a task to validate SQL before execution (prevent DROP/DELETE)"
```

### Checkpoint Exercise 4

- ✅ Plan Mode activated successfully
- ✅ AI asked clarifying questions
- ✅ You provided clear answers
- ✅ Plan includes 4-5 atomic tasks
- ✅ Each task has clear validation criteria
- ✅ Dependencies identified
- ✅ Plan validated and exited

---

## Exercise 5: Execute Tasks

### Duration: 25 minutes

### Objectives
- Implement the plan task-by-task
- Validate each task before moving to the next
- Experience focused, incremental development

### Background: Task-by-Task Execution

**Why not do everything at once?**
- ❌ Large changes are hard to debug
- ❌ AI context becomes confused
- ❌ Hard to know where failure happened

**Why task-by-task?**
- ✅ Each task is validated immediately
- ✅ AI stays focused on one thing
- ✅ Easy to recover if something fails
- ✅ Clear progress tracking

### Task 1: Define Tool Schema

**Prompt**:
```
"Implement Task 1 from the plan: Define the executeQuery tool schema
in src/tools/execute-query.ts

Export a const 'executeQueryTool' with:
- name: 'execute_query'
- description: Clear description for Claude
- inputSchema: JSON Schema with query (string) and database_id (number)

Also export an ExecuteQueryArgs interface matching the schema.

Follow the pattern we found with Explore agent in Exercise 3."
```

**Validation**:
```bash
npm run build
# ✅ Should compile without errors
```

### Task 2: Create Metabase Client

**Prompt**:
```
"Implement Task 2: Create the Metabase client in src/client/metabase.ts

Implement two functions:

1. login(url, username, password): Promise<string>
   - POST to ${url}/api/session
   - Body: { username, password }
   - Return: session token from response.id
   - Throw descriptive error if login fails

2. executeQuery(url, token, query, databaseId): Promise<QueryResult>
   - POST to ${url}/api/dataset
   - Header: X-Metabase-Session: ${token}
   - Body: { database: databaseId, type: 'native', native: { query } }
   - Parse response.data.rows and response.data.cols
   - Return: { columns: string[], rows: any[][] }
   - Throw descriptive error with query context if fails

Use native fetch(), import types from src/types/metabase.ts,
follow strict TypeScript (no any types)."
```

**Validation**:
```bash
npm run build
npm run typecheck
# ✅ Both should pass
```

### Task 3: Implement Tool Handler

**Prompt**:
```
"Implement Task 3: Update src/index.ts to handle the execute_query tool

In the CallToolRequest handler:
1. Check if request.params.name === 'execute_query'
2. Parse arguments as ExecuteQueryArgs
3. Validate:
   - query is non-empty string
   - database_id is positive number
4. Read environment variables: METABASE_URL, METABASE_USERNAME, METABASE_PASSWORD
5. Call login() to get session token
6. Call executeQuery() with the session token
7. Return result as MCP response: { content: [{ type: 'text', text: JSON.stringify(result) }] }
8. Catch errors and include context (query, database_id)

Also update ListToolsRequest handler to include executeQueryTool from src/tools/execute-query.ts"
```

**Validation**:
```bash
npm run build
# ✅ Compiles successfully

# Check the code manually
cat src/index.ts
# ✅ Handler logic looks correct
```

### Task 4: Write Unit Tests

**Prompt for client tests**:
```
"Create test/client/metabase.test.ts with Jest tests

Test login():
- Success case: Mock fetch to return { id: 'token' }, verify returns 'token'
- Failure case: Mock fetch with ok: false, verify throws error
- Network error: Mock fetch to reject, verify throws error

Test executeQuery():
- Success case: Mock fetch to return rows and cols, verify returns QueryResult
- Invalid query: Mock 400 response, verify throws error with query context
- Auth failure: Mock 401 response, verify throws error

Use jest.fn() to mock global.fetch, follow Jest ESM patterns."
```

**Prompt for tool tests**:
```
"Create test/tools/execute-query.test.ts

Tests:
- executeQueryTool schema is valid (has name, description, inputSchema)
- inputSchema has query and database_id as required fields
- inputSchema types are correct (string, number)

Mock the Metabase client functions for handler tests if needed."
```

**Validation**:
```bash
npm test
# ✅ All tests pass
```

### Task 5: Document Configuration

**Prompt**:
```
"Add a section to README.md showing how to configure this MCP server
in Claude Code.

Include example .claude/settings.json with:
- mcpServers.metabase configuration
- Environment variables: METABASE_URL, USERNAME, PASSWORD
- Absolute path to dist/index.js

Make it copy-pasteable for users."
```

**Validation**: Review README manually

### Final Validation

Run all checks:
```bash
# Build
npm run build
# ✅ No TypeScript errors

# Type check
npm run typecheck
# ✅ No type errors

# Tests
npm test
# ✅ All tests pass

# Review for any 'any' types
grep -r "any" src/
# ✅ Should only be in QueryResult.rows (acceptable for flexibility)
```

### Commit Your Work

```
/commit
```

Should create a commit like:
```
feat: implement executeQuery MCP tool

- Add tool schema with JSON Schema validation
- Create Metabase API client (login, executeQuery)
- Implement CallToolRequest handler
- Add comprehensive unit tests with mocks
- Document MCP server configuration

Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>
```

### Checkpoint Exercise 5

- ✅ All 5 tasks completed in order
- ✅ Each task validated before next
- ✅ Code compiles without errors
- ✅ Tests pass with good coverage
- ✅ No `any` types (except controlled cases)
- ✅ Work committed to git

## Common Issues

**fetch is not defined**:
- Ensure Node.js 20+ (fetch is built-in)
- Check tsconfig target is ES2022

**Tests fail with ESM errors**:
- Verify jest.config.js has extensionsToTreatAsEsm: ['.ts']
- Ensure imports end with .js (TypeScript ESM)

**Types don't match**:
- Review src/types/metabase.ts
- Ask AI: "Fix type mismatch between X and Y"

**Handler not called**:
- Check tool name matches exactly: 'execute_query'
- Verify ListToolsRequest includes the tool

## Key Takeaways

1. **Plan Mode** helps design before coding
2. **Task-by-task** prevents overwhelming the AI
3. **Validation** at each step catches errors early
4. **Focused prompts** get better results than vague requests
5. **Tests** give confidence the code actually works

## Next Steps

Continue to [Exercise 6-8: Quality & Validation](./04-quality.md) to add TypeScript strict checking and integration tests.
