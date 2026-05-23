#!/bin/bash
# Setup script for Odoo vibe coding projects
# Run this after cloning to configure everything

set -e

echo "🔵 Odoo Vibe — Project Setup"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# --- Make scripts executable ---
chmod +x scripts/*.sh

# --- Git hooks ---
if command -v pre-commit &> /dev/null; then
  echo "🔗 Installing pre-commit hooks..."
  pre-commit install --hook-type pre-commit --hook-type commit-msg
else
  echo "⚠️ pre-commit not found. Install: pip install pre-commit"
fi

# --- Environment ---
if [ -f .env.example ] && [ ! -f .env ]; then
  echo "📄 Creating .env from .env.example..."
  cp .env.example .env
  echo "   → Edit .env with your Odoo configuration"
fi

# --- Create addons directory ---
mkdir -p addons etc

# --- Create default odoo.conf ---
if [ ! -f etc/odoo.conf ]; then
  cat > etc/odoo.conf << 'CONF'
[options]
addons_path = ./addons
db_host = localhost
db_port = 5432
db_user = odoo
db_password = odoo
db_name = odoo
http_port = 8069
longpolling_port = 8072
dev_mode = reload,qweb,werkzeug,xml
log_level = info
CONF
  echo "   → Default config created at etc/odoo.conf"
fi

# --- Python venv ---
if [ ! -d .venv ]; then
  echo "🐍 Creating Python virtual environment..."
  python3 -m venv .venv
  echo "   → Run: source .venv/bin/activate"
fi

# --- Docker check ---
if command -v docker &> /dev/null; then
  echo "🐳 Docker detected. Start PostgreSQL with: docker compose up -d db-dev"
fi

echo ""
echo "✅ Setup complete."
echo "   Run ./scripts/odoo-vibe.sh to enter flow state."
echo "   Or start with: docker compose up -d db-dev && ./scripts/odoo-vibe.sh db create"
