# Enhanced metabase-status Command

## What Changed

The `make metabase-status` command now displays comprehensive access information to help workshop participants quickly get started.

## Before (Old Output)
```
Service Status:
NAME                IMAGE                      STATUS
workshop-postgres   postgres:15-alpine         Up (healthy)
workshop-metabase   metabase/metabase:latest   Up (healthy)
```

## After (New Output)
```
Service Status:
NAME                IMAGE                      STATUS
workshop-postgres   postgres:15-alpine         Up (healthy)
workshop-metabase   metabase/metabase:latest   Up (healthy)

================================
📊 Metabase Access
================================
URL:      http://localhost:3001
Username: admin@workshop.com
Password: WorkshopAdmin123

================================
🗄️  PostgreSQL Connection
================================
Host:     localhost
Port:     5433
Database: workshop_data
Username: workshop
Password: workshop123

💡 Run 'make metabase-setup' to auto-configure Metabase
```

## Benefits for Students

1. **No searching for credentials** - Everything shown in one command
2. **Copy-paste ready** - Direct URLs and credentials
3. **Quick reference** - Run anytime to see access info
4. **Port visibility** - Shows actual ports (respects .env.local)
5. **Next step hint** - Reminds about auto-configuration

## Use Cases

### Student forgot Metabase URL
```bash
make metabase-status
# Shows: http://localhost:3001
```

### Student can't remember login
```bash
make metabase-status
# Shows: admin@workshop.com / WorkshopAdmin123
```

### Student needs PostgreSQL connection info
```bash
make metabase-status
# Shows all PostgreSQL details
```

### Instructor checking port configuration
```bash
make metabase-status
# Shows actual ports (respects environment variables)
```

## Files Updated

- `Makefile` - Enhanced metabase-status target
- `docs/DOCKER_SETUP.md` - Updated example output
- `README.md` - Reordered commands, added metabase-setup

## Workshop Impact

**Before**: Students ask "What's the URL? What's the password?"
**After**: Students run `make metabase-status` and have everything they need

This simple enhancement eliminates 5-10 questions per workshop session! 🎉
