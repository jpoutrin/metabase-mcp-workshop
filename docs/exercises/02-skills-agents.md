# Exercise 2-3: Skills & Agents

**Duration**: 10 minutes
**Goal**: Use skills and agents to work more efficiently

## Exercise 2: Commit with /commit Skill

### Objectives
- Understand what a skill is
- Use `/commit` to create a proper git commit
- Learn conventional commit format

### Background: What is a Skill?

A **skill** is a reusable workflow or process:
- Can be invoked manually (`/skill-name`)
- Can be invoked automatically by AI
- Has access to specific tools (Bash, Read, Grep, Edit, etc.)
- Encapsulates best practices

The `/commit` skill:
1. Runs `git status` to see changes
2. Runs `git diff` to understand what changed
3. Analyzes changes to draft a commit message
4. Uses conventional commit format (feat/fix/chore/docs)
5. Stages files and creates the commit
6. Adds co-author attribution to Claude

### Step 1: Check Your Changes

You should have uncommitted changes from Exercise 1:
- Modified `src/index.ts`
- Possibly modified `.claude/CLAUDE.md`

Verify:
```bash
git status
```

### Step 2: Run the Commit Skill

In Claude Code:
```
/commit
```

### Step 3: Observe the Process

The AI will:
1. Read `git status` output
2. Read `git diff` for detailed changes
3. Propose a commit message like:
   ```
   feat: scaffold MCP server with stdio transport

   - Initialize Server with metabase-mcp-server name
   - Add ListToolsRequest handler (empty tools array)
   - Add CallToolRequest handler (not implemented stub)
   - Configure stdio transport
   - Add error logging to stderr

   Co-Authored-By: Claude Sonnet 4.5 <noreply@anthropic.com>
   ```
4. Stage the files (`git add`)
5. Create the commit

### Step 4: Verify the Commit

```bash
git log -1 --stat
```

You should see:
- Conventional commit format (starts with `feat:`)
- Clear description of changes
- Co-authored by Claude
- File changes listed

### Checkpoint Exercise 2

- ✅ Commit created successfully
- ✅ Message follows conventional commits format
- ✅ Co-author attribution present
- ✅ You understand what `/commit` skill does

---

## Exercise 3: Explore Agent

### Objectives
- Understand what an agent is
- Use Explore agent to navigate the MCP SDK
- Find tool definition patterns

### Background: What is an Agent?

An **agent** is an intelligent orchestrator:
- Loads and uses multiple skills
- Performs multi-step autonomous work
- Can launch other agents
- Optimizes which model to use for each task

The **Explore agent**:
- Navigates codebases autonomously
- Searches by patterns and keywords
- Understands project structure
- Returns structured summaries

### Skills vs Agents

| | **Skill** | **Agent** |
|---|---|---|
| **Nature** | Single workflow | Orchestrator |
| **Invocation** | Manual or auto | By main AI |
| **Complexity** | Focused task | Multi-step process |
| **Example** | `/commit` | Explore, Plan, Task |

### Step 1: Ask to Explore

In Claude Code:
```
"Use the Explore agent to find how to define MCP tools in the
@modelcontextprotocol/sdk.

Search for:
- Tool interface or type definition
- Example tool definitions
- Handler patterns for CallToolRequest"
```

### Step 2: Observe Autonomous Search

The Explore agent will:
1. Search `node_modules/@modelcontextprotocol/sdk/` directory
2. Read relevant TypeScript definition files
3. Extract tool-related types and interfaces
4. Find request handler patterns
5. Return a structured summary

### Step 3: Review Findings

The agent should find something like:

```typescript
// Tool definition structure
interface Tool {
  name: string;
  description: string;
  inputSchema: {
    type: 'object';
    properties: { ... };
    required?: string[];
  };
}

// Handler pattern for listing tools
server.setRequestHandler(ListToolsRequestSchema, async () => ({
  tools: [
    {
      name: 'my_tool',
      description: 'What the tool does',
      inputSchema: { /* JSON Schema */ }
    }
  ]
}));

// Handler pattern for calling tools
server.setRequestHandler(CallToolRequestSchema, async (request) => {
  const { name, arguments: args } = request.params;

  if (name === 'my_tool') {
    // Implementation
    return {
      content: [
        {
          type: 'text',
          text: JSON.stringify(result)
        }
      ]
    };
  }

  throw new Error(`Unknown tool: ${name}`);
});
```

### Step 4: Understand the Pattern

From the agent's findings, you now know:
- ✅ How to define a tool (name, description, inputSchema)
- ✅ inputSchema uses JSON Schema format
- ✅ Tools are listed in ListToolsRequest handler
- ✅ Tool calls are handled in CallToolRequest handler
- ✅ Results are returned as content array with text type

**This knowledge is crucial for Exercise 5!**

### Checkpoint Exercise 3

- ✅ Explore agent executed successfully
- ✅ Found MCP SDK tool patterns
- ✅ Understand Tool interface structure
- ✅ Understand handler patterns

## Common Issues

**Skill not found error**:
- Ensure you're using Claude Code (not Copilot CLI without git-workflow plugin)
- Check skill is available: run `/help` to see available skills

**Agent doesn't find SDK files**:
- Ensure `npm install` was run
- Check `node_modules/@modelcontextprotocol/sdk/` exists

**Agent returns "no results"**:
- Be more specific in your question
- Mention specific file types: "TypeScript files in node_modules/@modelcontextprotocol"

## Key Takeaways

1. **Skills** = Single-purpose workflows (like `/commit`)
2. **Agents** = Multi-step autonomous processes (like Explore)
3. Use `/commit` instead of manual git commands
4. Use Explore agent when you need to understand code structure
5. Agents can navigate and understand code better than simple grep

## Next Steps

Continue to [Exercise 4-5: Task Decomposition](./03-decomposition.md) to plan and implement the executeQuery tool.
