# Google ADK Marketing Agent - Development Commands

.PHONY: help up down logs restart rebuild clean test

# Default target
help:
	@echo "Google ADK Marketing Agent Commands:"
	@echo "  make up       - Start the marketing agent"
	@echo "  make down     - Stop the agent"
	@echo "  make logs     - View agent logs"
	@echo "  make restart  - Restart the agent"
	@echo "  make rebuild  - Rebuild and start"
	@echo "  make clean    - Remove all containers and images"
	@echo "  make test     - Test the setup"

# Start the marketing agent
up:
	@echo "🚀 Starting Google ADK Marketing Agent..."
	@if [ ! -f .env ]; then \
		echo "📋 Creating .env from template..."; \
		cp .env.example .env; \
		echo "⚠️  Please edit .env and add your GOOGLE_API_KEY"; \
	fi
	docker compose up --build -d
	@echo "✅ Agent started at: http://localhost:8080"

# Stop the agent
down:
	docker compose down

# View logs
logs:
	docker compose logs -f

# Restart the agent
restart:
	docker compose restart

# Rebuild everything
rebuild:
	docker compose down
	docker compose up --build -d

# Clean everything
clean:
	docker compose down --volumes --remove-orphans
	docker system prune -f

# Test the setup
test:
	@echo "🧪 Testing Google ADK Marketing Agent setup..."
	@if [ ! -f .env ]; then \
		echo "❌ .env file not found. Run 'make up' first."; \
		exit 1; \
	fi
	@echo "✅ Environment file exists"
	@if docker compose ps | grep -q "marketing-agent"; then \
		echo "✅ Container is running"; \
	else \
		echo "❌ Container not running. Try 'make up'"; \
	fi
	@echo "🌐 Agent should be available at: http://localhost:8080"