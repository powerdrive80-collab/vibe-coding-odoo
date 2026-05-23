#!/bin/bash
# 🔵 odoo-vibe — enter the Odoo flow state
# Usage: ./scripts/odoo-vibe.sh [init|update|scaffold|db|logs|check|commit|pr|status]

set -e

VIBE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$VIBE_DIR"

ODOO_CONF="${ODOO_CONF:-etc/odoo.conf}"
ADDONS_DIR="${ADDONS_DIR:-addons}"
DB_NAME="${DB_NAME:-odoo}"
DB_USER="${DB_USER:-odoo}"
DB_HOST="${DB_HOST:-localhost}"

case "${1:-}" in
  init)
    echo "🔵 Initializing Odoo vibe environment..."
    mkdir -p "$ADDONS_DIR" "$(dirname "$ODOO_CONF")"
    chmod +x scripts/*.sh
    command -v pre-commit >/dev/null && pre-commit install --hook-type pre-commit --hook-type commit-msg 2>/dev/null && echo "  🔗 pre-commit hooks installed"
    [ -f .env.example ] && [ ! -f .env ] && cp .env.example .env && echo "  📄 .env created"
    echo ""
    echo "  Next steps:"
    echo "  1. docker compose up -d db-dev    # start PostgreSQL"
    echo "  2. ./scripts/odoo-vibe.sh db create # create database"
    echo "  3. pip install odoo                # install odoo"
    echo "  4. odoo-bin -d $DB_NAME            # start odoo"
    echo "✅ Odoo vibe initialized."
    ;;

  update)
    module="${2:-}"
    if [ -z "$module" ]; then
      echo "Usage: odoo-vibe update <module_name>"
      exit 1
    fi
    echo "🔄 Updating module: $module..."
    odoo-bin -u "$module" -d "$DB_NAME" --stop-after-init --addons-path="$ADDONS_DIR"
    echo "✅ $module updated."
    ;;

  scaffold)
    module="${2:-}"
    if [ -z "$module" ]; then
      echo "Usage: odoo-vibe scaffold <module_name>"
      exit 1
    fi
    echo "🏗️  Scaffolding module: $module..."
    odoo-bin scaffold "$module" "$ADDONS_DIR"
    echo "✅ Module $module created in $ADDONS_DIR/$module"
    ;;

  db)
    action="${2:-}"
    case "$action" in
      create)
        echo "🗄️  Creating database $DB_NAME..."
        createdb -h "$DB_HOST" -U "$DB_USER" "$DB_NAME" -T template0 --encoding=UTF8 2>/dev/null || echo "DB may already exist"
        echo "✅ Done"
        ;;
      drop)
        echo "⚠️  Dropping database $DB_NAME..."
        dropdb -h "$DB_HOST" -U "$DB_USER" "$DB_NAME" 2>/dev/null || echo "DB does not exist"
        echo "✅ Dropped"
        ;;
      reset)
        echo "🔄 Resetting database $DB_NAME..."
        dropdb -h "$DB_HOST" -U "$DB_USER" "$DB_NAME" 2>/dev/null || true
        createdb -h "$DB_HOST" -U "$DB_USER" "$DB_NAME" -T template0 --encoding=UTF8
        echo "✅ Database reset"
        ;;
      psql)
        psql -h "$DB_HOST" -U "$DB_USER" -d "$DB_NAME"
        ;;
      *)
        echo "Usage: odoo-vibe db [create|drop|reset|psql]"
        ;;
    esac
    ;;

  logs)
    echo "📋 Tailing Odoo logs..."
    docker compose logs -f odoo 2>/dev/null || docker logs odoo-app -f 2>/dev/null || echo "No Odoo container found. Start with: docker compose up -d odoo"
    ;;

  restart)
    echo "🔄 Restarting Odoo..."
    docker compose restart odoo 2>/dev/null || docker restart odoo-app 2>/dev/null || echo "No Odoo container found."
    ;;

  check)
    echo "🧘 Running Odoo vibe checks..."
    command -v pre-commit >/dev/null && pre-commit run --all-files && echo "  ✅ pre-commit passed" || echo "  ⚠️ pre-commit had issues"
    echo "✅ Vibe check complete."
    ;;

  commit)
    msg="${2:-}"
    if [ -z "$msg" ]; then
      echo "Usage: odoo-vibe commit \"your message\""
      echo "Tip: use conventional commits: feat:, fix:, refactor:, docs:, chore:"
      echo "Odoo conventions: [MODULE] type: description"
      exit 1
    fi
    git add -A
    git commit -m "$msg"
    ;;

  pr)
    echo "🔄 Creating PR..."
    gh pr create --fill || { echo "⚠️ gh not available, pushing..."; git push; }
    ;;

  status)
    echo "🔵 Odoo Vibe Status"
    echo "━━━━━━━━━━━━━━━━━━━━"
    echo "📂 $(basename "$VIBE_DIR")"
    echo ""
    echo "🧩 Modules in $ADDONS_DIR:"
    ls -d "$ADDONS_DIR"/*/ 2>/dev/null | sed 's|^./||' | head -10 || echo "  (no modules yet)"
    echo ""
    echo "🐘 PostgreSQL:"
    pg_isready -h "$DB_HOST" -U "$DB_USER" 2>/dev/null && echo "  ✅ connected" || echo "  ⛔ not running"
    echo ""
    echo "📋 Git status:"
    git status -s 2>/dev/null | head -10 || true
    echo ""
    echo "🚀 vibe status done"
    ;;

  *)
    echo "
╔══════════════════════════════════════╗
║   🔵 ODOO VIBE CODING MODE 🔵       ║
║     flow state for ERP development    ║
╚══════════════════════════════════════╝
"
    echo "📁 Project: $(basename "$VIBE_DIR")"
    echo "🌿 Branch:  $(git branch --show-current 2>/dev/null || echo 'N/A')"
    echo ""

    if git status -s 2>/dev/null | head -20 | grep -q .; then
      echo "📝 Changes:"
      git status -s 2>/dev/null | head -20
    else
      echo "✨ Clean working tree. Time to build Odoo modules."
    fi

    echo ""
    echo "Commands:"
    echo "  init       — first-time setup"
    echo "  update     — upgrade module: odoo-vibe update <module>"
    echo "  scaffold   — create module: odoo-vibe scaffold <name>"
    echo "  db         — database ops: odoo-vibe db [create|drop|reset|psql]"
    echo "  logs       — tail Odoo logs"
    echo "  restart    — restart Odoo container"
    echo "  check      — run quality checks"
    echo "  commit     — stage + commit"
    echo "  pr         — create PR"
    echo "  status     — project overview"
    ;;
esac
