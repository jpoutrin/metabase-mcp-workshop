# Exercise 1: Context & MCP Server Scaffold

**Duration**: 10 minutes
**Goal**: Create a working MCP server structure with proper context

## Objectives

By the end of this exercise, you will:
- Understand why context matters for AI coding
- Complete the CLAUDE.md context file
- Generate the MCP server scaffold
- Verify that the server compiles

## Background: The Context Problem

When you ask an AI to "create an MCP server," without context it will:
- ❌ Use random or outdated SDK versions
- ❌ Make up its own conventions
- ❌ Not follow your project structure
- ❌ Forget details between messages

**Solution**: Give the AI a `CLAUDE.md` file with your project context.

## Step 1: Review CLAUDE.md

Open `.claude/CLAUDE.md` and read through it. It already contains:
- Stack technical details (MCP SDK, TypeScript, Node.js)
- Architecture overview (stdio transport, tools, resources)
- Metabase API documentation
- Code conventions (naming, types, errors)
- Important constraints (what to do/not do)

This file is already complete for you to review the structure.

## Step 2: Ask AI to Read Context

In Claude Code, run:

```
"Read .claude/CLAUDE.md to understand this project's context.
Then confirm you understand the stack and conventions."
```

**Expected**: AI acknowledges the context and summarizes key points.

## Step 3: Generate MCP Server Structure

Now ask the AI to scaffold the server:

```
"Based on the context in CLAUDE.md, complete src/index.ts to:

1. Import MCP SDK modules (Server, StdioServerTransport, schemas)
2. Create a Server instance with name 'metabase-mcp-server' version '0.1.0'
3. Add capabilities: tools
4. Set up ListToolsRequest handler returning empty tools array for now
5. Set up CallToolRequest handler that throws 'Not implemented yet'
6. Connect to StdioServerTransport
7. Log to stderr that server is running
8. Handle errors properly

Follow ESM conventions and TypeScript strict mode."
```

## Step 4: Verify the Code

Run the build command:

```bash
npm run build
```

**Expected output**:
```
✓ Successfully compiled
```

If you see errors, the AI can see them too. Ask it to fix them:
```
"Fix the TypeScript errors"
```

## Step 5: Understand What Was Created

The AI should have created a basic MCP server with:

```typescript
import { Server } from '@modelcontextprotocol/sdk/server/index.js';
import { StdioServerTransport } from '@modelcontextprotocol/sdk/server/stdio.js';
import { ListToolsRequestSchema, CallToolRequestSchema } from '@modelcontextprotocol/sdk/types.js';

export async function main(): Promise<void> {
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

  server.setRequestHandler(ListToolsRequestSchema, async () => ({
    tools: [],
  }));

  server.setRequestHandler(CallToolRequestSchema, async (request) => {
    throw new Error(`Tool not implemented: ${request.params.name}`);
  });

  const transport = new StdioServerTransport();
  await server.connect(transport);

  console.error('Metabase MCP Server running on stdio');
}

if (import.meta.url === `file://${process.argv[1]}`) {
  main().catch((error) => {
    console.error('Fatal error:', error);
    process.exit(1);
  });
}
```

## Checkpoint

Before moving to Exercise 2, verify:

- ✅ `npm run build` succeeds without errors
- ✅ `src/index.ts` has proper imports from MCP SDK
- ✅ Server is configured with stdio transport
- ✅ Code follows TypeScript strict mode (no `any` types)
- ✅ Error handling is in place

## Why This Worked

**With CLAUDE.md**, the AI knew:
- Exact SDK to use (@modelcontextprotocol/sdk)
- Transport type (stdio)
- TypeScript configuration (strict, ESM)
- Logging convention (stderr, not stdout)
- Error handling pattern

**Without CLAUDE.md**, you'd waste 15-30 minutes on wrong SDK versions, incorrect patterns, and refactoring.

## Common Issues

**"Module not found" error**:
- Run `npm install` to ensure dependencies are installed
- Check that imports end with `.js` (ESM requirement)

**"Cannot find name" TypeScript errors**:
- Verify @modelcontextprotocol/sdk is in package.json dependencies
- Run `npm install` again

**Build succeeds but types seem loose**:
- Check tsconfig.json has `"strict": true`
- AI should never use `any` type

## Next Steps

Continue to [Exercise 2: Skills & Agents](./02-skills-agents.md) to commit your code and explore the MCP SDK.
