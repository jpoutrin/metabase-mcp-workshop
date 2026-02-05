# Workshop Summary: Build a Metabase MCP Server with AI

## Quick Reference

### Workshop Structure

| Part | Duration | Exercises | Key Concepts |
|------|----------|-----------|--------------|
| **Setup** | 10 min | Environment setup | MCP, Metabase, Node.js |
| **1. Foundations** | 25 min | Ex. 1: Context | CLAUDE.md, MCP scaffold |
| **2. Skills & Agents** | 30 min | Ex. 2-3: Commit, Explore | Skills vs Agents |
| **3. Decomposition** | 45 min | Ex. 4-5: Plan Mode, Tasks | Idea → Spec → Tasks |
| **4. Quality** | 40 min | Ex. 6-8: Types, Tests, Integration | TypeScript strict, Jest |
| **5. Debugging** | 30 min | Ex. 9-10: Recovery, Review | /clear, code review agent |
| **Total** | **3h 00min** | 10 exercises | Production-ready MCP server |

### Learning Outcomes

**AI Coding Skills**:
- ✅ Create effective context files (CLAUDE.md)
- ✅ Use skills for workflows (/commit, /code-review)
- ✅ Use agents for exploration (Explore, Plan, Task)
- ✅ Decompose work (Idea → Spec → Tasks)
- ✅ Recover from AI failures (/clear, reduce scope)

**Technical Skills**:
- ✅ Build MCP server with stdio transport
- ✅ Define tools with JSON Schema
- ✅ Implement TypeScript with strict mode
- ✅ Write Jest unit tests with mocks
- ✅ Integrate with Claude Code end-to-end

**Deliverable**:
- ✅ Working Metabase MCP server
- ✅ Tested, typed, documented
- ✅ Usable in Claude Code immediately
- ✅ Extensible for more features

## Exercise Cheat Sheet

### Exercise 1: Context & Scaffold
```
Goal: Create MCP server structure with proper context
Time: 10 min
Actions:
  1. Read .claude/CLAUDE.md
  2. Ask AI: "Based on CLAUDE.md, complete src/index.ts with MCP server structure"
  3. Verify: npm run build
Checkpoint: ✅ Compiles without errors
```

### Exercise 2: /commit Skill
```
Goal: Commit code with conventional format
Time: 5 min
Actions:
  1. Run: /commit
  2. Observe AI analyzing changes
  3. Verify: git log -1
Checkpoint: ✅ Commit created with conventional format
```

### Exercise 3: Explore Agent
```
Goal: Find MCP SDK patterns
Time: 5 min
Actions:
  1. Ask: "Use Explore agent to find MCP tool definition patterns in SDK"
  2. Review findings (Tool interface, handlers)
Checkpoint: ✅ Understand tool schema structure
```

### Exercise 4: Plan Mode
```
Goal: Design executeQuery implementation
Time: 15 min
Actions:
  1. Press: Shift + Tab (activate Plan Mode)
  2. Describe: "Add executeQuery tool for SQL execution"
  3. Answer: AI's clarifying questions
  4. Review: Generated plan (4-5 tasks)
  5. Validate: Exit Plan Mode
Checkpoint: ✅ Clear, atomic task plan
```

### Exercise 5: Execute Tasks
```
Goal: Implement executeQuery task-by-task
Time: 25 min
Actions:
  1. Task 1: Define tool schema (src/tools/execute-query.ts)
  2. Task 2: Create client (src/client/metabase.ts)
  3. Task 3: Implement handler (src/index.ts)
  4. Task 4: Write tests (test/client/, test/tools/)
  5. Validate each: npm run build && npm test
Checkpoint: ✅ All tasks complete, tests pass
```

### Exercise 6: TypeScript Strict
```
Goal: Enforce strict typing
Time: 10 min
Actions:
  1. Verify: tsconfig.json strict mode
  2. Ask: "Complete Metabase types in src/types/metabase.ts"
  3. Ask: "Ensure client is fully typed"
  4. Verify: npm run typecheck
Checkpoint: ✅ No type errors, no 'any' types
```

### Exercise 7: Unit Tests
```
Goal: Write comprehensive tests
Time: 15 min
Actions:
  1. Create: test/fixtures/metabase-responses.json
  2. Ask: "Write client tests with mocks"
  3. Ask: "Write tool schema tests"
  4. Run: npm test
Checkpoint: ✅ All tests pass, >80% coverage
```

### Exercise 8: Integration Test
```
Goal: Test in Claude Code
Time: 15 min
Actions:
  1. Build: npm run build
  2. Configure: .claude/settings.json with absolute path
  3. Restart Claude Code
  4. Test: "Execute query on Metabase database 1: SELECT * FROM users LIMIT 5"
Checkpoint: ✅ Claude executes query successfully
```

### Exercise 9: Recovery
```
Goal: Handle AI failure
Time: 10 min
Actions:
  1. Request: Large, impossible feature
  2. Observe: AI fails, code doesn't compile
  3. Reset: /clear
  4. Reload: "Read .claude/CLAUDE.md"
  5. Simplify: One small feature
Checkpoint: ✅ Understand scope reduction strategy
```

### Exercise 10: Code Review
```
Goal: Audit and fix issues
Time: 10 min
Actions:
  1. Run: /git-workflow:code-review
  2. Review: Security and bug findings
  3. Fix: High and medium severity issues
  4. Update: Tests for new validations
  5. Commit: /commit
Checkpoint: ✅ Security issues resolved
```

## Command Reference

### npm Scripts
```bash
npm install          # Install dependencies
npm run build        # Compile TypeScript → dist/
npm run typecheck    # Check types without building
npm test             # Run Jest tests
npm run test:watch   # Run tests in watch mode
npm run dev          # Watch mode for development
npm run lint         # Run ESLint
```

### Claude Code Skills
```
/commit                           # Create git commit with conventional format
/git-workflow:code-review         # Comprehensive code review
/clear                            # Clear conversation history
/help                             # Show available skills
Shift + Tab                       # Enter Plan Mode
```

### Useful Git Commands
```bash
git status                        # See uncommitted changes
git log -1 --stat                 # Show last commit with files
git diff                          # See unstaged changes
```

### Debugging
```bash
# Check MCP server logs
tail -f ~/.claude/logs/mcp-server-metabase.log

# Test server manually
node dist/index.js

# Search for 'any' types
grep -r ": any" src/
```

## Common Issues & Solutions

### Build Errors

**"Module not found"**
```bash
npm install
npm run build
```

**"Cannot find name"**
- Check import paths end with `.js` (ESM requirement)
- Verify dependencies in package.json

### Type Errors

**"Type 'any' is not assignable"**
- Enable strict mode in tsconfig.json
- Add explicit types to function parameters

**"Object is possibly 'null'"**
- Add null checks: `if (value !== null)`
- Use optional chaining: `value?.property`

### Test Errors

**"Cannot use import statement"**
- Check jest.config.js has `extensionsToTreatAsEsm: ['.ts']`
- Ensure test command uses `--experimental-vm-modules`

**"fetch is not defined"**
- Requires Node.js 20+ (native fetch)
- Mock fetch in tests: `global.fetch = jest.fn()`

### MCP Server Issues

**"Server not found in Claude Code"**
- Use absolute path in .claude/settings.json
- Verify dist/index.js exists
- Restart Claude Code completely (Cmd+Q)

**"Authentication failed"**
- Check METABASE_URL, USERNAME, PASSWORD
- Test credentials in Metabase web UI

**"Tool not available"**
- Check server logs: ~/.claude/logs/
- Verify ListToolsRequest returns the tool
- Ensure tool name matches exactly

## Key Principles (The "5 Cs")

1. **Context First** - CLAUDE.md guides AI behavior
2. **Compose with Skills/Agents** - Use specialized workflows
3. **Chunk Work** - Idea → Spec → Tasks (atomic)
4. **Check Quality** - Types, tests, code review
5. **Clear & Retry** - /clear when stuck, reduce scope

## Files Created in Workshop

```
metabase-mcp-workshop/
├── .claude/
│   ├── CLAUDE.md                      # ✅ Project context (reviewed Ex. 1)
│   └── settings.json                  # ✅ MCP configuration (Ex. 8)
├── src/
│   ├── index.ts                       # ✅ MCP server (Ex. 1, 5)
│   ├── types/metabase.ts              # ✅ API types (Ex. 6)
│   ├── client/metabase.ts             # ✅ API client (Ex. 5)
│   └── tools/execute-query.ts         # ✅ Tool schema (Ex. 5)
├── test/
│   ├── client/metabase.test.ts        # ✅ Client tests (Ex. 7)
│   ├── tools/execute-query.test.ts    # ✅ Tool tests (Ex. 7)
│   └── fixtures/metabase-responses.json # ✅ Mock data (Ex. 7)
├── dist/                              # ✅ Compiled JS (Ex. 8)
├── package.json                       # ✅ Dependencies
├── tsconfig.json                      # ✅ TypeScript config
├── jest.config.js                     # ✅ Jest config
└── README.md                          # ✅ Documentation
```

## Extensions & Next Steps

### Easy Extensions (30 min each)
- `list_databases` - GET /api/database
- `list_tables` - GET /api/database/:id/metadata
- `get_table_schema` - GET /api/table/:id/query_metadata

### Medium Extensions (1-2 hours each)
- `create_question` - POST /api/card
- `list_dashboards` - GET /api/dashboard
- `create_dashboard` - POST /api/dashboard

### Advanced Features (2-4 hours each)
- Session token caching (avoid repeated logins)
- Result streaming for large datasets
- Query history and audit logging
- Webhook notifications on query completion
- Resource implementation (expose saved questions as MCP resources)

### Production Readiness
- Add Dockerfile for containerization
- Publish to npm registry
- Add CI/CD with GitHub Actions
- Submit to Anthropic MCP Marketplace
- Write blog post about your MCP server

## Additional Resources

**MCP Protocol**:
- [Specification](https://modelcontextprotocol.io/specification/2025-11-25)
- [Training Course](https://anthropic.skilljar.com/introduction-to-model-context-protocol)
- [GitHub](https://github.com/modelcontextprotocol/modelcontextprotocol)

**Claude Code**:
- [Documentation](https://code.claude.com/docs/en/overview)
- [Agent Skills](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview)
- [Skills Repository](https://github.com/anthropics/skills)

**Metabase**:
- [API Documentation](https://www.metabase.com/docs/latest/api-documentation)
- [Open Source Project](https://github.com/metabase/metabase)

**Community**:
- [Anthropic Discord](https://discord.gg/anthropic)
- [MCP Community GitHub](https://github.com/modelcontextprotocol)

## Workshop Feedback

Help improve this workshop! Share:
- What worked well
- What was confusing
- Suggestions for improvement
- Additional exercises you'd like

Contact: poutrin.j@sfeir.com

---

**Built with ❤️ for SFEIR School - February 2026**
