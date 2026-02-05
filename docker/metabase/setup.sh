#!/bin/bash
# Metabase Auto-Configuration Script
# This script automatically configures Metabase with:
# 1. Initial admin user
# 2. Workshop sample database connection

set -e

METABASE_URL="${METABASE_URL:-http://localhost:3001}"
ADMIN_EMAIL="${METABASE_USERNAME:-admin@workshop.com}"
ADMIN_PASSWORD="${METABASE_PASSWORD:-WorkshopAdmin123}"
ADMIN_FIRST_NAME="Workshop"
ADMIN_LAST_NAME="Admin"

echo "🔧 Metabase Auto-Configuration"
echo "================================"

# Wait for Metabase to be ready
echo "⏳ Waiting for Metabase to be ready..."
MAX_ATTEMPTS=60
ATTEMPT=0
while [ $ATTEMPT -lt $MAX_ATTEMPTS ]; do
    if curl -s -f "${METABASE_URL}/api/health" > /dev/null 2>&1; then
        echo "✅ Metabase is ready!"
        break
    fi
    ATTEMPT=$((ATTEMPT + 1))
    echo "   Attempt $ATTEMPT/$MAX_ATTEMPTS..."
    sleep 2
done

if [ $ATTEMPT -eq $MAX_ATTEMPTS ]; then
    echo "❌ Metabase failed to start within expected time"
    exit 1
fi

# Wait a bit more for Metabase to fully initialize
sleep 5

# Check if setup is already complete
SETUP_TOKEN=$(curl -s "${METABASE_URL}/api/session/properties" | grep -o '"setup-token":"[^"]*"' | cut -d'"' -f4 || echo "")

if [ -z "$SETUP_TOKEN" ]; then
    echo "ℹ️  Metabase already configured"

    # Try to login and check if database exists
    SESSION_TOKEN=$(curl -s -X POST "${METABASE_URL}/api/session" \
        -H "Content-Type: application/json" \
        -d "{\"username\":\"${ADMIN_EMAIL}\",\"password\":\"${ADMIN_PASSWORD}\"}" | grep -o '"id":"[^"]*"' | cut -d'"' -f4 || echo "")

    if [ -n "$SESSION_TOKEN" ]; then
        echo "✅ Admin login successful"

        # Check if workshop_data database already exists
        DATABASES=$(curl -s -X GET "${METABASE_URL}/api/database" \
            -H "X-Metabase-Session: ${SESSION_TOKEN}")

        if echo "$DATABASES" | grep -q "workshop_data"; then
            echo "✅ Workshop database already configured"
            exit 0
        else
            echo "📊 Adding workshop_data database..."
        fi
    else
        echo "⚠️  Could not login with configured credentials"
        exit 0
    fi
else
    echo "🚀 Running initial setup..."

    # Complete initial setup
    SETUP_RESPONSE=$(curl -s -X POST "${METABASE_URL}/api/setup" \
        -H "Content-Type: application/json" \
        -d "{
            \"token\":\"${SETUP_TOKEN}\",
            \"user\":{
                \"first_name\":\"${ADMIN_FIRST_NAME}\",
                \"last_name\":\"${ADMIN_LAST_NAME}\",
                \"email\":\"${ADMIN_EMAIL}\",
                \"password\":\"${ADMIN_PASSWORD}\",
                \"site_name\":\"Metabase MCP Workshop\"
            },
            \"prefs\":{
                \"site_name\":\"Metabase MCP Workshop\",
                \"allow_tracking\":false
            }
        }")

    # Extract session token from setup response
    SESSION_TOKEN=$(echo "$SETUP_RESPONSE" | grep -o '"id":"[^"]*"' | cut -d'"' -f4 || echo "")

    if [ -z "$SESSION_TOKEN" ]; then
        echo "⚠️  Initial setup completed, but could not get session token"
        # Try to login
        SESSION_TOKEN=$(curl -s -X POST "${METABASE_URL}/api/session" \
            -H "Content-Type: application/json" \
            -d "{\"username\":\"${ADMIN_EMAIL}\",\"password\":\"${ADMIN_PASSWORD}\"}" | grep -o '"id":"[^"]*"' | cut -d'"' -f4)
    fi

    if [ -n "$SESSION_TOKEN" ]; then
        echo "✅ Initial setup complete"
    else
        echo "❌ Failed to get session token"
        exit 1
    fi
fi

# Add workshop_data database
echo "📊 Adding workshop_data database..."

DB_RESPONSE=$(curl -s -X POST "${METABASE_URL}/api/database" \
    -H "X-Metabase-Session: ${SESSION_TOKEN}" \
    -H "Content-Type: application/json" \
    -d '{
        "name": "Workshop Sample Data",
        "engine": "postgres",
        "details": {
            "host": "postgres",
            "port": 5432,
            "dbname": "workshop_data",
            "user": "workshop",
            "password": "workshop123",
            "ssl": false,
            "tunnel-enabled": false
        },
        "is_full_sync": true,
        "is_on_demand": false,
        "schedules": {
            "cache_field_values": {
                "schedule_day": null,
                "schedule_frame": null,
                "schedule_hour": 0,
                "schedule_type": "daily"
            },
            "metadata_sync": {
                "schedule_day": null,
                "schedule_frame": null,
                "schedule_hour": null,
                "schedule_type": "hourly"
            }
        }
    }')

if echo "$DB_RESPONSE" | grep -q '"id"'; then
    echo "✅ Workshop database added successfully!"

    # Extract database ID
    DB_ID=$(echo "$DB_RESPONSE" | grep -o '"id":[0-9]*' | head -1 | cut -d':' -f2)
    echo "   Database ID: $DB_ID"

    # Wait for database sync to complete
    echo "⏳ Waiting for database sync (this may take 30-60 seconds)..."
    sleep 15

    # Trigger sync
    curl -s -X POST "${METABASE_URL}/api/database/${DB_ID}/sync_schema" \
        -H "X-Metabase-Session: ${SESSION_TOKEN}" > /dev/null || true

    sleep 10

    # Get table IDs
    TABLES=$(curl -s -X GET "${METABASE_URL}/api/database/${DB_ID}/metadata" \
        -H "X-Metabase-Session: ${SESSION_TOKEN}")

    # Extract users table ID
    USERS_TABLE_ID=$(echo "$TABLES" | grep -o '"id":[0-9]*[^}]*"name":"users"' | grep -o '"id":[0-9]*' | cut -d':' -f2 | head -1)
    ORDERS_TABLE_ID=$(echo "$TABLES" | grep -o '"id":[0-9]*[^}]*"name":"orders"' | grep -o '"id":[0-9]*' | cut -d':' -f2 | head -1)

    if [ -n "$USERS_TABLE_ID" ] && [ -n "$ORDERS_TABLE_ID" ]; then
        echo "📝 Creating sample questions..."

        # Create "Recent Users" question
        QUESTION1=$(curl -s -X POST "${METABASE_URL}/api/card" \
            -H "X-Metabase-Session: ${SESSION_TOKEN}" \
            -H "Content-Type: application/json" \
            -d "{
                \"name\": \"Recent Users (2024-2026)\",
                \"display\": \"table\",
                \"visualization_settings\": {},
                \"dataset_query\": {
                    \"type\": \"query\",
                    \"query\": {
                        \"source-table\": ${USERS_TABLE_ID},
                        \"filter\": [\">\", [\"field\", $(echo "$TABLES" | grep -A 10 "\"name\":\"users\"" | grep -o '\"id\":[0-9]*[^}]*\"name\":\"created_at\"' | grep -o '\"id\":[0-9]*' | head -1 | cut -d':' -f2), null], \"2024-01-01\"],
                        \"order-by\": [[\"desc\", [\"field\", $(echo "$TABLES" | grep -A 10 "\"name\":\"users\"" | grep -o '\"id\":[0-9]*[^}]*\"name\":\"created_at\"' | grep -o '\"id\":[0-9]*' | head -1 | cut -d':' -f2), null]]],
                        \"limit\": 10
                    },
                    \"database\": ${DB_ID}
                }
            }")

        # Create "Users by Country" question
        QUESTION2=$(curl -s -X POST "${METABASE_URL}/api/card" \
            -H "X-Metabase-Session: ${SESSION_TOKEN}" \
            -H "Content-Type: application/json" \
            -d "{
                \"name\": \"Users by Country\",
                \"display\": \"bar\",
                \"visualization_settings\": {},
                \"dataset_query\": {
                    \"type\": \"query\",
                    \"query\": {
                        \"source-table\": ${USERS_TABLE_ID},
                        \"aggregation\": [[\"count\"]],
                        \"breakout\": [[\"field\", $(echo "$TABLES" | grep -A 10 "\"name\":\"users\"" | grep -o '\"id\":[0-9]*[^}]*\"name\":\"country\"' | grep -o '\"id\":[0-9]*' | head -1 | cut -d':' -f2), null]]
                    },
                    \"database\": ${DB_ID}
                }
            }")

        # Create "Total Orders by Status" question
        QUESTION3=$(curl -s -X POST "${METABASE_URL}/api/card" \
            -H "X-Metabase-Session: ${SESSION_TOKEN}" \
            -H "Content-Type: application/json" \
            -d "{
                \"name\": \"Orders by Status\",
                \"display\": \"pie\",
                \"visualization_settings\": {},
                \"dataset_query\": {
                    \"type\": \"query\",
                    \"query\": {
                        \"source-table\": ${ORDERS_TABLE_ID},
                        \"aggregation\": [[\"count\"]],
                        \"breakout\": [[\"field\", $(echo "$TABLES" | grep -A 10 "\"name\":\"orders\"" | grep -o '\"id\":[0-9]*[^}]*\"name\":\"status\"' | grep -o '\"id\":[0-9]*' | head -1 | cut -d':' -f2), null]]
                    },
                    \"database\": ${DB_ID}
                }
            }")

        if echo "$QUESTION1 $QUESTION2 $QUESTION3" | grep -q '"id"'; then
            echo "✅ Sample questions created"
        fi
    fi

    echo ""
    echo "================================"
    echo "🎉 Metabase Configuration Complete!"
    echo "================================"
    echo ""
    echo "📊 Access Metabase: ${METABASE_URL}"
    echo "👤 Username: ${ADMIN_EMAIL}"
    echo "🔑 Password: ${ADMIN_PASSWORD}"
    echo "🗄️  Database: Workshop Sample Data"
    echo "💡 Sample questions created:"
    echo "   - Recent Users (2024-2026)"
    echo "   - Users by Country"
    echo "   - Orders by Status"
    echo ""
else
    echo "⚠️  Database may already exist or there was an error"
    echo "Response: $DB_RESPONSE"
fi
