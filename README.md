# Metabase MCP Workshop

Build a functional Model Context Protocol (MCP) server for Metabase from scratch using AI pair programming.

## 🎯 Workshop Goals

By the end of this 3-hour hands-on workshop, you will:

- ✅ Build a complete MCP server that connects Claude Code to Metabase
- ✅ Learn MCP architecture by implementing one
- ✅ Master AI coding tools (context, skills, agents, plan mode)
- ✅ Write tested, typed TypeScript code with AI assistance
- ✅ Deploy a working tool you can use immediately

## 📋 Prerequisites

- **Claude Code, GitHub Copilot CLI, or Gemini CLI** installed
- **Node.js 20+** and npm
- **Git** for version control
- **Code editor** (VSCode recommended)
- **Basic TypeScript knowledge** (beginner friendly)
- **Docker Desktop** (for local Metabase instance)

## 🚀 Quick Start

```bash
# Clone the repository
git clone https://github.com/sfeir/metabase-mcp-workshop
cd metabase-mcp-workshop

# Start Metabase with Docker (includes sample data)
make metabase-up

# Auto-configure Metabase (creates admin user + sample database)
make metabase-setup

# Install dependencies
npm install

# Verify setup
npm run build
# ✅ Should compile without errors
```

**Docker Setup**: The workshop includes a complete Docker Compose environment with Metabase and PostgreSQL pre-configured with sample data. The `make metabase-setup` command automatically configures Metabase with an admin user and connects the sample database. See [Docker Setup Guide](docs/DOCKER_SETUP.md) for detailed instructions.

## 📚 Workshop Structure

### Part 0: Setup (10 min)
- Clone repository
- Install dependencies
- Understand MCP and Metabase

### Part 1: Context & Foundations (25 min)
**Exercise 1**: Create CLAUDE.md and scaffold MCP server
- Learn why context matters
- Define tech stack and conventions
- Generate MCP server structure

### Part 2: Skills & Agents (30 min)
**Exercise 2**: Commit code with `/commit` skill
- Understand skills vs agents
- Use conventional commit format

**Exercise 3**: Explore MCP SDK with Explore agent
- Navigate code autonomously
- Find tool definitions and patterns

### Part 3: Task Decomposition (45 min)
**Exercise 4**: Use Plan Mode for `executeQuery` tool
- Activate Plan Mode (Shift + Tab)
- Break work into atomic tasks
- Validate approach before coding

**Exercise 5**: Implement tasks one-by-one
- Task 1: Define tool schema
- Task 2: Create Metabase API client
- Task 3: Implement tool handler
- Task 4: Write unit tests

### Part 4: Quality & Validation (40 min)
**Exercise 6**: Enforce strict TypeScript typing
- Configure strict mode
- Add Metabase API types
- Eliminate all `any` types

**Exercise 7**: Write Jest unit tests
- Test Metabase client
- Test MCP tools
- Mock external APIs

**Exercise 8**: Integration test with Claude Code
- Build MCP server
- Configure in Claude Code
- Test queries end-to-end

### Part 5: Debugging & Recovery (30 min)
**Exercise 9**: Intentional failure and recovery
- Make an impossible request
- Use `/clear` to reset
- Break into smaller tasks

**Exercise 10**: Code review with specialized agent
- Run `/git-workflow:code-review`
- Fix security and bug issues
- Validate corrections

## 🛠️ Tech Stack

- **MCP SDK**: `@modelcontextprotocol/sdk` - Official MCP implementation
- **Language**: TypeScript 5.x with strict mode
- **Runtime**: Node.js 20+ with ESM modules
- **Testing**: Jest for unit and integration tests
- **API Client**: Native Fetch API
- **Transport**: stdio (stdin/stdout)

## 📂 Project Structure

```
metabase-mcp-workshop/
├── README.md                    # This file
├── .claude/
│   └── CLAUDE.md                # AI context template
├── src/
│   ├── index.ts                 # MCP server entry point
│   ├── types/
│   │   └── metabase.ts          # Metabase API types
│   ├── tools/
│   │   └── execute-query.ts     # executeQuery tool definition
│   └── client/
│       └── metabase.ts          # Metabase API client
├── test/
│   ├── client/
│   │   └── metabase.test.ts     # Client tests
│   ├── tools/
│   │   └── execute-query.test.ts # Tool tests
│   └── fixtures/
│       └── metabase-responses.json # Mock data
├── docs/
│   └── exercises/
│       ├── 01-context.md        # Exercise 1 guide
│       ├── 02-skills-agents.md  # Exercise 2-3 guide
│       ├── 03-decomposition.md  # Exercise 4-5 guide
│       ├── 04-quality.md        # Exercise 6-8 guide
│       └── 05-debugging.md      # Exercise 9-10 guide
├── package.json                 # Dependencies and scripts
├── tsconfig.json                # TypeScript configuration
└── jest.config.js               # Jest test configuration
```

## 🔧 Development Commands

### MCP Server Commands
```bash
# Build the MCP server
npm run build

# Type checking
npm run typecheck

# Run tests
npm test

# Run tests in watch mode
npm run test:watch

# Lint code
npm run lint
```

### Docker Commands
```bash
# Start Metabase and PostgreSQL
make metabase-up

# Auto-configure Metabase (admin user + sample database)
make metabase-setup

# Check service status and view credentials
make metabase-status

# View logs
make metabase-logs

# Stop services
make metabase-down

# Reset all data and restart
make metabase-reset

# Open PostgreSQL shell
make metabase-shell

# Show all available commands
make help
```

See [Docker Setup Guide](docs/DOCKER_SETUP.md) for complete Docker documentation.

## 🎓 What You'll Learn

### AI Coding Principles
1. **Context First**: Create CLAUDE.md to guide AI
2. **Skills & Agents**: Use specialized workflows
3. **Task Decomposition**: Idea → Spec → Tasks
4. **Quality Tools**: Types, tests, code review
5. **Recovery Strategies**: Debug when AI fails

### MCP Protocol
- Server architecture with stdio transport
- Tool definitions with JSON Schema
- Request/response handlers
- Error handling and logging

### API Integration
- REST API client design
- Authentication patterns
- Error handling strategies
- Type-safe API calls

## 🚢 Next Steps After Workshop

### Extend Your MCP Server
- Add more tools: `list_databases`, `create_dashboard`, `list_tables`
- Add resources: Database schemas, saved questions
- Implement caching and streaming
- Add webhook notifications

### Deploy and Share
- Publish as npm package
- Create Docker container
- Submit to MCP Marketplace
- Share with community

### Build More MCP Servers
Apply the same patterns to:
- Jira (issue management)
- Slack (notifications)
- GitHub (automation)
- PostgreSQL (direct DB access)
- Google Analytics (metrics)

## 📖 Resources

**MCP Protocol**
- [Specification](https://modelcontextprotocol.io/specification/2025-11-25)
- [Training Course](https://anthropic.skilljar.com/introduction-to-model-context-protocol)
- [GitHub Repository](https://github.com/modelcontextprotocol/modelcontextprotocol)

**Claude Code**
- [Documentation](https://code.claude.com/docs/en/overview)
- [Agent Skills](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview)

**Metabase**
- [API Documentation](https://www.metabase.com/docs/latest/api-documentation)

## ⚡ Quick Troubleshooting

**Build fails**
```bash
# Clear cache and reinstall
rm -rf node_modules package-lock.json
npm install
npm run build
```

**MCP server doesn't start in Claude Code**
- Check logs: `~/.claude/logs/mcp-server-metabase.log`
- Verify absolute path in `.claude/settings.json`
- Ensure `npm run build` succeeds

**Claude doesn't see the tool**
- Restart Claude Code completely (Cmd+Q / Ctrl+Q)
- Check tool is listed in `ListToolsRequest` handler
- Verify server connects (check logs)

## 👥 Credits

Created for **SFEIR School** by Jérémie Poutrin

Workshop designed to teach AI-assisted development through hands-on MCP implementation.

## 📄 License

MIT License - Feel free to use and modify for learning purposes
