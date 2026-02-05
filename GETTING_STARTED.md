# Getting Started - Metabase MCP Workshop

## 🚀 Quick Setup (5 minutes)

### 1. Clone & Install

```bash
git clone https://github.com/sfeir/metabase-mcp-workshop
cd metabase-mcp-workshop
npm install
```

### 2. Start Metabase with Docker

```bash
make metabase-up
# ✅ Wait ~60 seconds for Metabase initialization
# 📊 Metabase will be available at http://localhost:3001
```

### 3. Auto-Configure Metabase

```bash
make metabase-setup
# ✅ Creates admin user and connects sample database
# 👤 Username: admin@workshop.com
# 🔑 Password: WorkshopAdmin123
# 🗄️  Database: Workshop Sample Data (already connected!)
```

**First time using Docker?** See [Docker Setup Guide](docs/DOCKER_SETUP.md) for detailed instructions.

### 5. Verify Setup

```bash
npm run build
# ✅ Should say "Successfully compiled"

make metabase-status
# ✅ Both services should show "healthy"
```

### 6. Open in Your Editor

```bash
code .  # VSCode
# or your preferred editor
```

### 7. Open Claude Code / Copilot / Gemini

Have your AI coding assistant ready.

## 📖 Workshop Flow

### Start Here
1. Open the presentation (if following along with slides)
2. Read [Exercise 1](./docs/exercises/01-context.md)
3. Follow the instructions step-by-step

### Exercise Order
1. **[Exercise 1](./docs/exercises/01-context.md)** - Context & MCP Scaffold (10 min)
2. **[Exercise 2-3](./docs/exercises/02-skills-agents.md)** - Skills & Agents (10 min)
3. **[Exercise 4-5](./docs/exercises/03-decomposition.md)** - Plan & Implement (40 min)
4. **[Exercise 6-8](./docs/exercises/04-quality.md)** - Quality & Tests (40 min)
5. **[Exercise 9-10](./docs/exercises/05-debugging.md)** - Debugging & Review (20 min)

### Quick Reference
- **[WORKSHOP_SUMMARY.md](./WORKSHOP_SUMMARY.md)** - Cheat sheet for all exercises
- **[README.md](./README.md)** - Full workshop documentation
- **[.claude/CLAUDE.md](./.claude/CLAUDE.md)** - Project context for AI

## 🎯 What You'll Build

A working MCP server that:
- ✅ Connects Claude Code to Metabase
- ✅ Executes SQL queries via natural language
- ✅ Returns formatted results
- ✅ Has TypeScript types and tests
- ✅ Is production-ready and extensible

## 🛠️ Commands You'll Use

```bash
# Docker (Metabase & PostgreSQL)
make metabase-up      # Start services
make metabase-down    # Stop services
make metabase-logs    # View logs
make metabase-status  # Check health
make metabase-shell   # PostgreSQL shell
make help             # Show all commands

# Development
npm run build         # Compile TypeScript
npm run typecheck     # Check types
npm test              # Run tests
npm run dev           # Watch mode

# In Claude Code
/commit               # Create git commit
/git-workflow:code-review  # Review code
/clear                # Reset conversation
Shift + Tab           # Enter Plan Mode
```

## ❓ Stuck? Check These

### Build fails
```bash
rm -rf node_modules package-lock.json
npm install
npm run build
```

### Tests fail
```bash
# Ensure Node.js 20+
node --version

# Re-run tests
npm test
```

### Claude Code doesn't see the server
- Use absolute path in `.claude/settings.json`
- Restart Claude Code (Cmd+Q / Ctrl+Q)
- Check logs: `~/.claude/logs/mcp-server-metabase.log`

### Need help understanding MCP
- Read [MCP Specification](https://modelcontextprotocol.io/specification/2025-11-25)
- Check `src/index.ts` comments
- Ask Claude Code: "Explain how MCP stdio transport works"

## 📚 Resources During Workshop

**In this repo**:
- `.claude/CLAUDE.md` - AI context
- `docs/exercises/` - Step-by-step guides
- `src/` - Source code (you'll complete this)
- `test/` - Test files (you'll write these)

**Online**:
- [MCP Docs](https://modelcontextprotocol.io/)
- [Claude Code Docs](https://code.claude.com/docs/)
- [Metabase API](https://www.metabase.com/docs/latest/api-documentation)

## 💡 Tips for Success

1. **Read exercise docs carefully** - They have copy-paste prompts
2. **Validate after each step** - Run `npm run build` and `npm test`
3. **Commit frequently** - Use `/commit` after each exercise
4. **Ask questions** - Your AI assistant is there to help
5. **Don't skip exercises** - Each builds on the previous

## 🎓 Learning Objectives

By the end, you'll know how to:
- ✅ Create effective CLAUDE.md context files
- ✅ Use skills (/commit) and agents (Explore, Plan)
- ✅ Decompose work (Idea → Spec → Tasks)
- ✅ Write strict TypeScript with tests
- ✅ Debug and recover when AI fails
- ✅ Build production-ready MCP servers

## ⏱️ Time Management

**If you have 3 hours**:
- Follow all exercises in order
- Complete all checkpoints
- Deploy to Claude Code

**If you have 2 hours**:
- Skip Exercise 9 (intentional failure)
- Focus on building, less on debugging practice

**If you have 1 hour**:
- Do Exercise 1 (context)
- Jump to Exercise 5 (use provided code)
- Focus on Exercise 8 (integration)

## 🚦 Ready to Start?

1. ✅ Repository cloned and dependencies installed
2. ✅ `make metabase-up` started Metabase and PostgreSQL
3. ✅ `make metabase-setup` configured Metabase with sample database
4. ✅ `make metabase-status` shows both services healthy
5. ✅ Metabase accessible at http://localhost:3001 (admin@workshop.com / WorkshopAdmin123)
6. ✅ `npm run build` succeeds
7. ✅ Editor open with the project
8. ✅ Claude Code / Copilot / Gemini ready
9. ✅ [Exercise 1](./docs/exercises/01-context.md) open

**Let's build!** 🚀

---

Questions? Check [README.md](./README.md) or [WORKSHOP_SUMMARY.md](./WORKSHOP_SUMMARY.md)
