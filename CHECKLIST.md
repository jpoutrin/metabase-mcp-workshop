# Workshop Delivery Checklist

## Pre-Workshop Setup (1 hour before)

### Instructor Machine
- [ ] Clone metabase-mcp-workshop repository
- [ ] Run `npm install` successfully
- [ ] Run `npm run build` - compiles without errors
- [ ] Run `npm test` - all tests pass (or setup tests pass)
- [ ] Claude Code / Copilot / Gemini installed and working
- [ ] Docker Desktop installed and running
- [ ] Run `make metabase-up` - starts Metabase and PostgreSQL
- [ ] Run `make metabase-status` - both services show healthy
- [ ] Test Metabase login at http://localhost:3000
- [ ] Verify sample database connection (workshop_data)
- [ ] Test sample query: `SELECT * FROM users LIMIT 5`
- [ ] Presentation slides loaded (`npm run dev` from sfeir-perso root)
- [ ] Backup slides exported to PDF (in case of technical issues)

### Participant Verification
- [ ] Sent pre-workshop email with setup instructions
- [ ] Participants have Node.js 20+ installed
- [ ] Participants have Git installed
- [ ] Participants have Docker Desktop installed
- [ ] Participants have AI coding tool (Claude Code/Copilot/Gemini)
- [ ] Participants have code editor (VSCode recommended)
- [ ] Repository cloning instructions clear
- [ ] Docker setup instructions shared (docs/DOCKER_SETUP.md)

### Demo Environment
- [ ] Docker Compose stack tested with `make metabase-up`
- [ ] Metabase accessible at http://localhost:3000
- [ ] PostgreSQL healthy on port 5432
- [ ] Sample database `workshop_data` contains 3 tables (users, products, orders)
- [ ] Test query works: `make metabase-shell` → `SELECT COUNT(*) FROM users;`
- [ ] Environment variables documented in .env.example
- [ ] Credentials: workshop / workshop123 (PostgreSQL), admin@workshop.com (Metabase)
- [ ] `make metabase-reset` tested for quick data reset

## During Workshop Checkpoints

### Setup Phase (10 min)
- [ ] All participants cloned repository
- [ ] `npm install` succeeded for everyone
- [ ] `make metabase-up` started successfully for everyone
- [ ] `make metabase-status` shows healthy services
- [ ] `npm run build` works (TypeScript compiles)
- [ ] AI assistant tested (quick prompt response)
- [ ] Any blockers resolved before starting exercises

### Part 1: Foundations (25 min)
- [ ] **Exercise 1**: All participants completed MCP scaffold
- [ ] Checkpoint: `npm run build` succeeds for all
- [ ] Review CLAUDE.md concept with group
- [ ] Address any context-related questions

### Part 2: Skills & Agents (30 min)
- [ ] **Exercise 2**: Participants used `/commit` successfully
- [ ] **Exercise 3**: Explore agent found MCP patterns
- [ ] Checkpoint: Everyone understands skills vs agents
- [ ] Discuss when to use each

### Part 3: Decomposition (45 min)
- [ ] **Exercise 4**: Plan Mode activated, plan created
- [ ] **Exercise 5**: Tasks 1-4 implemented
- [ ] Checkpoint: `npm run build && npm test` passes
- [ ] Review atomic task benefits with group

### Part 4: Quality (40 min)
- [ ] **Exercise 6**: TypeScript strict mode verified
- [ ] **Exercise 7**: Unit tests written and passing
- [ ] **Exercise 8**: MCP integrated with Claude Code (BIG milestone!)
- [ ] Checkpoint: At least one person successfully queries Metabase via MCP
- [ ] Celebrate first working end-to-end integration!

### Part 5: Debugging (30 min)
- [ ] **Exercise 9**: Intentional failure → recovery demonstrated
- [ ] **Exercise 10**: Code review agent run, issues addressed
- [ ] Checkpoint: Everyone practiced recovery strategy
- [ ] Final commit with improvements

### Wrap-up (10 min)
- [ ] Review 5 key principles with group
- [ ] Show next steps (extensions, deployment)
- [ ] Share resources (MCP docs, Claude Code docs)
- [ ] Collect feedback (quick survey or verbal)
- [ ] Q&A session

## Post-Workshop Follow-up

### Immediate (Same Day)
- [ ] Share completed code repository link (if applicable)
- [ ] Share presentation slides PDF
- [ ] Send summary email with key takeaways
- [ ] Send feedback survey (Google Form or similar)

### Short-term (1 week)
- [ ] Review feedback and note improvements
- [ ] Update exercise docs based on participant questions
- [ ] Add FAQ section for common issues encountered
- [ ] Share summary of what was built (blog post, internal doc)

### Long-term (1 month)
- [ ] Check if participants deployed their MCP servers
- [ ] Gather success stories (who built what)
- [ ] Plan follow-up session if interest (advanced MCP topics)
- [ ] Update materials for next workshop iteration

## Emergency Troubleshooting

### If Repository Clone Fails
- **Backup**: USB drive with zipped repository
- **Action**: Share via USB or local network
- **Prevention**: Test clone URL before workshop

### If npm install Fails
- **Backup**: Pre-installed node_modules folder (zipped)
- **Action**: Copy to participants' machines
- **Prevention**: Test on clean machine before workshop

### If Metabase is Down
- **Backup**: Run `make metabase-reset` to reset and restart
- **Action**: Use fixtures for Exercise 7-8 without real Metabase if reset fails
- **Prevention**: Test `make metabase-up` before workshop, verify health checks

### If Claude Code Fails for Participant
- **Backup**: Copilot CLI or Gemini CLI work similarly
- **Action**: Show equivalent commands in alternative tool
- **Prevention**: Test all three tools before workshop

### If TypeScript Won't Compile
- **Backup**: Provide pre-compiled dist/ folder
- **Action**: Skip to Exercise 8 with working code
- **Prevention**: Verify tsconfig.json in starter repo

## Success Indicators

### Minimum Success (70% threshold)
- [ ] 70%+ participants complete Exercise 1-5
- [ ] 70%+ have code that compiles
- [ ] 50%+ successfully test in Claude Code (Exercise 8)
- [ ] 80%+ positive feedback on hands-on approach

### Ideal Success (90% threshold)
- [ ] 90%+ participants complete Exercise 1-7
- [ ] 90%+ have working tests
- [ ] 80%+ successfully integrate with Claude Code
- [ ] 90%+ would recommend workshop to colleagues

### Exceptional Success
- [ ] 100% complete all exercises
- [ ] Multiple participants extend with additional features
- [ ] Participants share MCP servers with community
- [ ] Follow-up workshops requested

## Materials Checklist

### Physical / Digital Setup
- [ ] Projector / screen for slides
- [ ] Backup laptop in case of failure
- [ ] WiFi credentials shared
- [ ] Power strips for participants
- [ ] Whiteboard / markers for diagrams

### Digital Assets
- [ ] Presentation slides (URL or PDF)
- [ ] Starter repository (GitHub or zip)
- [ ] Exercise documentation (docs/exercises/)
- [ ] WORKSHOP_SUMMARY.md (cheat sheet)
- [ ] Example solutions (for instructor reference)
- [ ] Troubleshooting guide (this document)

### Communication
- [ ] Slack / Discord channel for questions (optional)
- [ ] Instructor email for post-workshop support
- [ ] Feedback form link
- [ ] Resources list (MCP docs, Claude Code docs)

## Time Management

| Time | Activity | Fallback if Behind |
|------|----------|-------------------|
| 0:00 | Setup & Intro | Skip detailed intro, jump to Exercise 1 |
| 0:10 | Exercise 1 | Provide completed src/index.ts scaffold |
| 0:25 | Exercise 2-3 | Demo /commit instead of everyone doing it |
| 0:40 | Exercise 4 | Skip Plan Mode, jump to implementation |
| 1:00 | Exercise 5 | Provide completed Task 1-2, do 3-4 together |
| 1:40 | Break | Skip or shorten |
| 1:50 | Exercise 6-7 | Skip Exercise 6, focus on Exercise 7 (tests) |
| 2:10 | Exercise 8 | **Priority**: Everyone must complete this |
| 2:40 | Exercise 9-10 | Skip if time constrained |
| 3:00 | Wrap-up | Quick 5-min summary if needed |

## Notes Section

Use this space during the workshop to note:
- Common issues encountered:
- Questions that came up:
- Timing adjustments needed:
- Participant feedback (real-time):
- Ideas for next iteration:

---

**Workshop**: Build a Metabase MCP Server with AI
**Duration**: 3 hours
**Audience**: Developers (all levels)
**Tools**: Claude Code / Copilot CLI / Gemini CLI
**Deliverable**: Working MCP server integrated with Claude Code
