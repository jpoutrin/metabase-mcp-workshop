# Metabase MCP Server - AI Context

## Project Overview

This is a Model Context Protocol (MCP) server that connects Claude Code to Metabase, enabling natural language data analysis and querying.

## Stack Technique

- **SDK**: @modelcontextprotocol/sdk version 1.x
- **Language**: TypeScript 5.x with **strict mode enabled**
- **Runtime**: Node.js 20+ with ESM modules
- **API Client**: Native Fetch API (no external HTTP libraries)
- **Testing**: Jest with ts-jest for ESM support
- **Build**: tsc (TypeScript compiler)

## Architecture MCP

### Transport
- **Type**: stdio (stdin/stdout)
- **Why**: Standard for Claude Code MCP servers
- **Pattern**: Server reads from process.stdin, writes to process.stdout

### Tools
MCP tools are functions that Claude can call. Each tool:
- Has a unique `name` (snake_case)
- Has a clear `description` for Claude to understand when to use it
- Defines `inputSchema` using JSON Schema format
- Returns structured data (JSON serializable)

**Planned tools**:
- `execute_query` - Execute SQL query on Metabase database
- `list_databases` - List available Metabase databases
- `list_tables` - List tables in a database
- `get_table_schema` - Get schema for a specific table

### Resources
MCP resources are read-only data exposed to Claude. Not implemented in initial version.

### Pattern
- **Async/await** for all handlers (required by MCP SDK)
- **Error handling**: Throw descriptive Error objects
- **Logging**: Use console.error for server logs (stdout is reserved for MCP protocol)

## Metabase API

### Authentication
- **Endpoint**: POST /api/session
- **Payload**: `{ username: string, password: string }`
- **Response**: `{ id: string }` - Session token
- **Header**: Use session token in `X-Metabase-Session` header for subsequent requests

### Query Execution
- **Endpoint**: POST /api/dataset
- **Payload**:
  ```json
  {
    "database": number,
    "type": "native",
    "native": {
      "query": "SELECT * FROM users LIMIT 10"
    }
  }
  ```
- **Response**: `{ data: { rows: any[][], cols: Array<{ name: string, ... }> } }`

### Error Handling
- **HTTP 401**: Authentication failed (invalid credentials or expired session)
- **HTTP 400**: Invalid query or parameters
- **HTTP 500**: Metabase server error
- Always parse response body for error details

## Conventions de Code

### File Naming
- `kebab-case.ts` for files
- `PascalCase` for classes/interfaces/types
- `camelCase` for functions, variables, parameters

### TypeScript Style
- **ALWAYS** use explicit types (never use `any`)
- **ALWAYS** handle null/undefined cases (strictNullChecks enabled)
- **PREFER** interfaces over types for object shapes
- **USE** `readonly` for immutable properties
- **AVOID** type assertions (as/as const) unless absolutely necessary

### Error Handling
- **Throw** Error objects with descriptive messages
- **Include** context in error messages (e.g., query that failed, database ID)
- **Don't** catch errors unless you can handle them meaningfully
- **Example**: `throw new Error(\`Failed to execute query on database \${databaseId}: \${error.message}\`)`

### Exports
- **USE** named exports (not default exports)
- **EXPORT** types and functions that will be imported elsewhere
- **EXAMPLE**:
  ```typescript
  export interface MetabaseClient { ... }
  export async function login(url: string, username: string, password: string): Promise<string> { ... }
  ```

### Async Patterns
- **ALWAYS** use async/await (no .then() chains)
- **RETURN** Promise<T> from async functions
- **HANDLE** Promise rejections appropriately

## Environment Variables

**Required**:
- `METABASE_URL` - Base URL of Metabase instance (e.g., http://localhost:3000)
- `METABASE_USERNAME` - Metabase username for authentication
- `METABASE_PASSWORD` - Metabase password for authentication

**Docker Environment (default)**:
The workshop includes Docker Compose for local Metabase setup:
- Metabase: http://localhost:3000
- PostgreSQL: localhost:5432
- Sample database: `workshop_data` (users, products, orders tables)
- Credentials: `workshop` / `workshop123` (see .env.example)

Start with: `make metabase-up`

**Example** (in `.claude/settings.json` for MCP configuration):
```json
{
  "mcpServers": {
    "metabase": {
      "command": "node",
      "args": ["dist/index.js"],
      "env": {
        "METABASE_URL": "http://localhost:3000",
        "METABASE_USERNAME": "admin@workshop.com",
        "METABASE_PASSWORD": "WorkshopAdmin123"
      }
    }
  }
}
```

**Sample Database Schema** (workshop_data):
- **users**: id, name, email, created_at, country, age (100 records)
- **products**: id, name, category, price, stock, created_at (50 records)
- **orders**: id, user_id, total, status, created_at (200 records)

## Testing Guidelines

### Unit Tests
- **File naming**: `*.test.ts` in `test/` directory mirroring `src/` structure
- **Mock** external dependencies (Metabase API, fetch calls)
- **Test** success cases AND error cases
- **Coverage**: Aim for >80% code coverage

### Test Structure
```typescript
describe('Module/Function name', () => {
  describe('functionName', () => {
    it('should do X when Y', async () => {
      // Arrange
      const input = ...;
      const expected = ...;

      // Act
      const result = await functionName(input);

      // Assert
      expect(result).toEqual(expected);
    });

    it('should throw error when Z', async () => {
      // Arrange
      const invalidInput = ...;

      // Act & Assert
      await expect(functionName(invalidInput)).rejects.toThrow('Expected error message');
    });
  });
});
```

### Mocking Fetch
Use Jest's `jest.fn()` to mock fetch:
```typescript
global.fetch = jest.fn(() =>
  Promise.resolve({
    ok: true,
    json: async () => ({ id: 'test-session-token' }),
  })
) as jest.Mock;
```

## Important Constraints

### What NOT to do
- ❌ **NEVER** use `any` type
- ❌ **NEVER** commit secrets or credentials to git
- ❌ **NEVER** use console.log for debugging (use console.error instead, stdout is for MCP)
- ❌ **NEVER** use CommonJS (require/module.exports) - ESM only
- ❌ **NEVER** mutate function parameters
- ❌ **DON'T** add features not explicitly requested
- ❌ **DON'T** use external HTTP libraries (use fetch)

### What to ALWAYS do
- ✅ **ALWAYS** read this file before starting work
- ✅ **ALWAYS** type everything explicitly
- ✅ **ALWAYS** write tests for new code
- ✅ **ALWAYS** handle errors gracefully
- ✅ **ALWAYS** validate inputs
- ✅ **ALWAYS** run `npm run build` to verify compilation
- ✅ **ALWAYS** run `npm test` before committing

## Getting Started (for AI)

When asked to implement a feature:

1. **Read** this CLAUDE.md file first
2. **Understand** the MCP architecture and patterns
3. **Check** existing code for similar patterns
4. **Implement** following the conventions above
5. **Test** with unit tests
6. **Verify** with `npm run build && npm test`
7. **Commit** using `/commit` skill

## Helpful MCP SDK Patterns

### Server initialization
```typescript
import { Server } from '@modelcontextprotocol/sdk/server/index.js';
import { StdioServerTransport } from '@modelcontextprotocol/sdk/server/stdio.js';
import { ListToolsRequestSchema, CallToolRequestSchema } from '@modelcontextprotocol/sdk/types.js';

const server = new Server(
  {
    name: 'metabase-mcp-server',
    version: '0.1.0',
  },
  {
    capabilities: {
      tools: {},
    },
  }
);
```

### Tool definition
```typescript
server.setRequestHandler(ListToolsRequestSchema, async () => ({
  tools: [
    {
      name: 'execute_query',
      description: 'Execute a SQL query on a Metabase database',
      inputSchema: {
        type: 'object',
        properties: {
          query: {
            type: 'string',
            description: 'SQL query to execute',
          },
          database_id: {
            type: 'number',
            description: 'Metabase database ID',
          },
        },
        required: ['query', 'database_id'],
      },
    },
  ],
}));
```

### Tool handler
```typescript
server.setRequestHandler(CallToolRequestSchema, async (request) => {
  if (request.params.name === 'execute_query') {
    const { query, database_id } = request.params.arguments as {
      query: string;
      database_id: number;
    };

    // Implementation here
    const result = await executeQueryOnMetabase(query, database_id);

    return {
      content: [
        {
          type: 'text',
          text: JSON.stringify(result, null, 2),
        },
      ],
    };
  }

  throw new Error(`Unknown tool: ${request.params.name}`);
});
```

### Transport and start
```typescript
const transport = new StdioServerTransport();
await server.connect(transport);

console.error('Metabase MCP Server running on stdio');
```

## Workshop Context

This is an educational project for SFEIR School workshop where participants:
1. Learn MCP architecture by building one
2. Practice AI-assisted development
3. Master context, skills, agents, and plan mode
4. Write production-quality TypeScript with tests

The code should be **simple**, **well-documented**, and **pedagogical**.
