.PHONY: metabase-up metabase-down metabase-logs metabase-reset metabase-status metabase-shell metabase-setup help

help: ## Show this help message
	@echo "Available commands:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

metabase-up: ## Start Metabase and PostgreSQL services
	@echo "Starting Metabase and PostgreSQL..."
	@if [ ! -f .env ]; then \
		echo "Creating .env from .env.example..."; \
		cp .env.example .env; \
	fi
	docker-compose up -d
	@. ./.env 2>/dev/null || true; \
	METABASE_PORT=$${METABASE_PORT:-3001}; \
	POSTGRES_PORT=$${POSTGRES_PORT:-5433}; \
	echo ""; \
	echo "✅ Services started!"; \
	echo "📊 Metabase: http://localhost:$$METABASE_PORT"; \
	echo "🗄️  PostgreSQL: localhost:$$POSTGRES_PORT"; \
	echo ""; \
	echo "Run 'make metabase-logs' to view logs"; \
	echo "Run 'make metabase-status' to check health"; \
	echo "Run 'make metabase-setup' to auto-configure Metabase"

metabase-down: ## Stop Metabase and PostgreSQL services
	@echo "Stopping services..."
	docker-compose down
	@echo "✅ Services stopped"

metabase-logs: ## View logs from Metabase and PostgreSQL
	docker-compose logs -f

metabase-status: ## Check service health and display access credentials
	@echo "Service Status:"
	@docker-compose ps
	@echo ""
	@. ./.env 2>/dev/null || true; \
	METABASE_PORT=$${METABASE_PORT:-3001}; \
	POSTGRES_PORT=$${POSTGRES_PORT:-5433}; \
	METABASE_USER=$${METABASE_USERNAME:-admin@workshop.com}; \
	METABASE_PASS=$${METABASE_PASSWORD:-WorkshopAdmin123}; \
	echo "================================"; \
	echo "📊 Metabase Access"; \
	echo "================================"; \
	echo "URL:      http://localhost:$$METABASE_PORT"; \
	echo "Username: $$METABASE_USER"; \
	echo "Password: $$METABASE_PASS"; \
	echo ""; \
	echo "================================"; \
	echo "🗄️  PostgreSQL Connection"; \
	echo "================================"; \
	echo "Host:     localhost"; \
	echo "Port:     $$POSTGRES_PORT"; \
	echo "Database: workshop_data"; \
	echo "Username: workshop"; \
	echo "Password: workshop123"; \
	echo ""; \
	echo "💡 Run 'make metabase-setup' to auto-configure Metabase"

metabase-reset: ## Reset all data and restart services
	@echo "⚠️  WARNING: This will delete all Metabase data and configurations!"
	@read -p "Are you sure? [y/N] " -n 1 -r; \
	echo; \
	if [[ $$REPLY =~ ^[Yy]$$ ]]; then \
		echo "Stopping and removing volumes..."; \
		docker-compose down -v; \
		echo "Restarting services..."; \
		$(MAKE) metabase-up; \
	else \
		echo "Cancelled."; \
	fi

metabase-shell: ## Open PostgreSQL shell
	@echo "Connecting to PostgreSQL (database: workshop_data)..."
	docker-compose exec postgres psql -U workshop -d workshop_data

metabase-setup: ## Configure Metabase with admin user and sample database
	@echo "Running Metabase auto-configuration..."
	@. ./.env 2>/dev/null || true; \
	METABASE_PORT=$${METABASE_PORT:-3001}; \
	METABASE_URL=http://localhost:$$METABASE_PORT \
	METABASE_USERNAME=$${METABASE_USERNAME:-admin@workshop.com} \
	METABASE_PASSWORD=$${METABASE_PASSWORD:-WorkshopAdmin123} \
	./docker/metabase/setup.sh
