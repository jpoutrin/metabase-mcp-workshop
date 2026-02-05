# Docker Setup for Metabase MCP Workshop

This guide shows how to set up a local Metabase instance with PostgreSQL using Docker Compose. The setup includes sample data for workshop exercises.

## Prerequisites

Before starting, ensure you have:

- **Docker Desktop** (macOS/Windows) or **Docker Engine** (Linux)
  - Download from: https://www.docker.com/products/docker-desktop
  - Verify installation: `docker --version` and `docker-compose --version`
- **Minimum 2GB RAM** available for Docker containers
- **Ports 3000 and 5432** available (not in use by other applications)

## Quick Start

Start Metabase and PostgreSQL with a single command:

```bash
# Clone the repository (if not already done)
git clone https://github.com/sfeir/metabase-mcp-workshop
cd metabase-mcp-workshop

# Start services (creates .env automatically from .env.example)
make metabase-up
```

Wait approximately 60 seconds for Metabase to initialize. You'll see:

```
✅ Services started!
📊 Metabase: http://localhost:3000
🗄️  PostgreSQL: localhost:5432

Run 'make metabase-logs' to view logs
Run 'make metabase-status' to check health
```

## Available Make Commands

The Makefile provides convenient commands for managing the Docker environment:

| Command | Description |
|---------|-------------|
| `make help` | Show all available commands |
| `make metabase-up` | Start Metabase and PostgreSQL services |
| `make metabase-down` | Stop all services |
| `make metabase-logs` | View real-time logs from both services |
| `make metabase-status` | Check service health and display access credentials |
| `make metabase-setup` | Auto-configure Metabase with admin user and sample database |
| `make metabase-reset` | Reset all data and restart (prompts for confirmation) |
| `make metabase-shell` | Open PostgreSQL shell for direct SQL queries |

### Example Workflows

**View logs during startup:**
```bash
make metabase-up
make metabase-logs
# Press Ctrl+C to exit log view
```

**Check if services are healthy:**
```bash
make metabase-status
```

Expected output:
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

**Reset everything and start fresh:**
```bash
make metabase-reset
# Prompts: Are you sure? [y/N]
# Type 'y' to confirm
```

## Accessing Metabase

### First-Time Setup

1. Open your browser to http://localhost:3000
2. Complete the Metabase setup wizard:
   - **Language**: Select your preferred language
   - **Account**: Create admin account (or use credentials from `.env`)
   - **Database**: Skip for now (we'll add it in the next step)
   - **Preferences**: Configure as desired

### Adding the Sample Database

After completing initial setup:

1. Click **Settings** (gear icon) → **Admin settings**
2. Go to **Databases** → **Add database**
3. Enter the following connection details:

   | Field | Value |
   |-------|-------|
   | Database type | PostgreSQL |
   | Name | Workshop Sample Data |
   | Host | `postgres` (Docker network name) |
   | Port | `5432` |
   | Database name | `workshop_data` |
   | Username | `workshop` |
   | Password | `workshop123` |

4. Click **Save**
5. Metabase will test the connection and sync the schema

### Sample Database Schema

The `workshop_data` database contains three tables with realistic sample data:

**users** table (100 records):
- `id` - User ID (primary key)
- `name` - Full name
- `email` - Email address (unique)
- `created_at` - Account creation timestamp
- `country` - Country (USA, UK, France, Canada, Germany, Japan)
- `age` - Age (18-65)

**products** table (50 records):
- `id` - Product ID (primary key)
- `name` - Product name
- `category` - Category (Electronics, Furniture, Appliances, Books, Clothing)
- `price` - Price in USD (10.00 - 2000.00)
- `stock` - Stock quantity (0-200)
- `created_at` - Product creation timestamp

**orders** table (200 records):
- `id` - Order ID (primary key)
- `user_id` - Foreign key to users table
- `total` - Order total in USD
- `status` - Order status (completed, pending, shipped, cancelled)
- `created_at` - Order timestamp

## Verifying the Setup

### Test Database Connection

Open the PostgreSQL shell:

```bash
make metabase-shell
```

Run test queries:

```sql
-- Check table row counts
SELECT COUNT(*) FROM users;     -- Should return 100
SELECT COUNT(*) FROM products;  -- Should return 50
SELECT COUNT(*) FROM orders;    -- Should return 200

-- Sample data query
SELECT name, email, country
FROM users
WHERE created_at > '2024-01-01'
LIMIT 5;

-- Exit the shell
\q
```

### Test Metabase UI

1. Go to http://localhost:3000
2. Navigate to **Browse data** → **Workshop Sample Data**
3. Click on the **users** table
4. You should see 100 user records
5. Try creating a simple question:
   - Click **Ask a question** → **Simple question**
   - Select **Workshop Sample Data** → **users**
   - Add filter: `created_at > 2024-01-01`
   - Run query

### Test MCP Integration

After configuring the MCP server in `.claude/settings.json`, verify the connection:

1. Build the MCP server: `npm run build`
2. Test MCP connection from Claude Code
3. Run a sample query through the MCP server
4. Verify results match Metabase UI

## Stopping Services

When you're done with the workshop:

```bash
# Stop services (preserves data)
make metabase-down
```

To completely remove all data and start fresh:

```bash
# Reset everything (prompts for confirmation)
make metabase-reset
```

## Troubleshooting

### Port Conflicts

**Error**: `Bind for 0.0.0.0:3001 failed: port is already allocated`

**Solution**: The default ports (Metabase: 3001, PostgreSQL: 5433) are already in use.

**Option 1: Use .env.local to override ports** (recommended)
```bash
# Create .env.local with custom ports
cat > .env.local << EOF
METABASE_PORT=3002
POSTGRES_PORT=5434
EOF

# Restart services
make metabase-down
make metabase-up
```

**Option 2: Use direnv with .envrc**
```bash
# Create .envrc for automatic environment loading
cat > .envrc << EOF
export METABASE_PORT=3002
export POSTGRES_PORT=5434
EOF

# Allow direnv
direnv allow

# Restart services
make metabase-down
make metabase-up
```

**Option 3: Check what's using the ports**
```bash
# Check what's using the ports
lsof -i :3001
lsof -i :5433

# Kill the conflicting process if safe to do so
```

### Container Health Checks Failing

**Error**: Container shows as unhealthy in `make metabase-status`

**Solution**: Check container logs for errors.

```bash
# View detailed logs
make metabase-logs

# Check PostgreSQL logs specifically
docker-compose logs postgres

# Check Metabase logs specifically
docker-compose logs metabase
```

### Database Connection Issues

**Error**: "Unable to connect to database" in Metabase UI

**Checklist**:
1. Verify PostgreSQL is healthy: `make metabase-status`
2. Ensure you used `postgres` (not `localhost`) as the host
3. Check credentials match `.env` file
4. Try connecting from the shell: `make metabase-shell`

### Metabase Initialization Timeout

**Error**: Metabase takes longer than 60 seconds to start

**Solution**: This is normal on first startup or slower machines.

```bash
# Watch logs for "Metabase Initialization COMPLETE"
make metabase-logs

# Wait until you see this message before accessing the UI
```

### Docker Not Found

**Error**: `command not found: docker-compose`

**Solution**: Install Docker Desktop or Docker Engine.

- macOS/Windows: https://www.docker.com/products/docker-desktop
- Linux: https://docs.docker.com/engine/install/

### Permission Denied

**Error**: `permission denied while trying to connect to the Docker daemon`

**Solution** (Linux): Add your user to the docker group.

```bash
sudo usermod -aG docker $USER
# Log out and log back in for changes to take effect
```

### Reset Not Working

**Error**: `make metabase-reset` doesn't remove old data

**Solution**: Manually remove Docker volumes.

```bash
# Stop services
make metabase-down

# Remove volumes manually
docker-compose down -v

# Start fresh
make metabase-up
```

## Advanced Usage

### Using Docker Compose Directly

If you prefer not to use the Makefile:

```bash
# Start services
docker-compose up -d

# View logs
docker-compose logs -f

# Check status
docker-compose ps

# Stop services
docker-compose down

# Reset data
docker-compose down -v
```

### Customizing Configuration

#### Option 1: Edit .env directly
```bash
# Edit .env with your preferred values
nano .env

# Restart services for changes to take effect
make metabase-down
make metabase-up
```

#### Option 2: Use .env.local for local overrides (recommended)
```bash
# Create .env.local to override specific values
cat > .env.local << EOF
METABASE_PORT=3002
POSTGRES_PORT=5434
METABASE_USERNAME=custom@example.com
EOF

# .env.local is gitignored and won't be committed
# Restart services
make metabase-down
make metabase-up
```

#### Option 3: Use direnv for automatic environment loading
```bash
# Create .envrc that loads both .env and .env.local
cat > .envrc << 'EOF'
# Load base environment
dotenv .env

# Load local overrides if they exist
dotenv_if_exists .env.local
EOF

# Allow direnv to load variables
direnv allow

# Variables are automatically loaded when you cd into the directory
# Restart services
make metabase-down
make metabase-up
```

### Customizing Ports

The default ports can be changed using environment variables:

| Variable | Default | Purpose |
|----------|---------|---------|
| `METABASE_PORT` | 3001 | Metabase web UI port |
| `POSTGRES_PORT` | 5433 | PostgreSQL database port |

**Example: Change Metabase to port 8080**
```bash
# Option 1: .env.local
echo "METABASE_PORT=8080" > .env.local

# Option 2: direnv (.envrc)
echo "export METABASE_PORT=8080" >> .envrc
direnv allow

# Option 3: One-time override
METABASE_PORT=8080 make metabase-up
```

### Persisting Data

Data is stored in Docker volumes:
- `postgres_data` - PostgreSQL database files
- `metabase_data` - Metabase application data

Volumes persist across `make metabase-down` and `make metabase-up` commands.

To completely remove data, use `make metabase-reset` or `docker-compose down -v`.

## Next Steps

After successfully setting up Docker:

1. **Complete Metabase setup**: http://localhost:3000
2. **Add sample database**: Follow instructions in "Adding the Sample Database"
3. **Test queries**: Try the sample queries in "Verifying the Setup"
4. **Configure MCP server**: Update `.claude/settings.json` with credentials
5. **Start workshop exercises**: See `GETTING_STARTED.md` for exercise instructions

## Additional Resources

- [Metabase Documentation](https://www.metabase.com/docs/latest/)
- [Docker Compose Reference](https://docs.docker.com/compose/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Workshop README](../README.md)
- [Workshop Exercises](../GETTING_STARTED.md)

## Support

If you encounter issues not covered in this guide:

1. Check `make metabase-logs` for error messages
2. Review the troubleshooting section above
3. Consult workshop instructor
4. File an issue in the repository
