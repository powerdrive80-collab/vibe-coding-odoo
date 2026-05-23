#!/bin/bash
# Vibe Coding Init — Odoo Edition
# Sets up the environment for flow-state Odoo development

set -e

echo "
╔══════════════════════════════════════╗
║   🔵 VIBE CODING — ODOO EDITION 🔵  ║
║     flow state for ERP development    ║
╚══════════════════════════════════════╝
"

# --- Git config ---
git config --global alias.vibe '!git log --oneline --graph --all --decorate'
git config --global alias.vibe-diff 'diff --word-diff'
git config --global alias.fixup 'commit --fixup'
git config --global alias.squash 'commit --squash'
git config --global pull.rebase true
git config --global init.defaultBranch main
git config --global core.pager 'less -FRX'
git config --global diff.colorMoved zebra

# --- Starship prompt ---
mkdir -p ~/.config
if [ ! -f ~/.config/starship.toml ]; then
  cat > ~/.config/starship.toml << 'STAREOF'
format = """
$all
$fill
$shell\
$character"""
character = { success_symbol = "[🔵](bold blue)", error_symbol = "[🔴](bold red)" }
nodejs = { symbol = " ", format = "via [$symbol$version]($style) " }
python = { symbol = " ", format = "via [$symbol$version]($style) " }
git_branch = { symbol = "🔵 " }
git_status = { conflicted = "🏏", ahead = "⇡${count}", behind = "⇣${count}", diverged = "⇕${count}" }
cmd_duration = { show_milliseconds = false }
STAREOF
fi

# --- Shell aliases ---
cat >> ~/.bashrc << 'ALIASEOF'
# ---- Vibe aliases ----
alias vibe="echo '🔵 in the Odoo zone...' && fastfetch 2>/dev/null || neofetch 2>/dev/null || echo 'ready.'"

# ---- Git shortcuts ----
alias gs="git status"
alias gc="git commit"
alias gcm="git commit -m"
alias gp="git push"
alias gpl="git pull"
alias gco="git checkout"
alias gb="git branch"
alias gl="git log --oneline --graph --all --decorate"
alias fixup="git add -A && git commit --fixup HEAD"
alias wip="git add -A && git commit -m 'wip: 🤖 vibe checkpoint'"
alias done="git add -A && git commit -m 'feat: ✅ complete'"
alias amend="git commit --amend --no-edit"
alias pr="gh pr create --fill"
alias prv="gh pr view --web"
alias ci-status="gh run list --limit 5"

# ---- Odoo shortcuts ----
alias odb="psql -h localhost -U odoo -d odoo"
alias odoo-update-module='f() { odoo-bin -u "$1" -d odoo --stop-after-init; }; f'
alias odoo-scaffold='f() { odoo-bin scaffold "$1" ./addons; }; f'
alias odoo-logs='docker compose logs -f odoo 2>/dev/null || docker logs odoo-app -f 2>/dev/null || echo "no odoo container running"'
alias odoo-restart='docker compose restart odoo 2>/dev/null || docker restart odoo-app 2>/dev/null || echo "no odoo container running"'
alias odoo-shell='odoo-bin shell -d odoo 2>/dev/null || echo "run from odoo directory"'
alias odoo-db-drop='dropdb -h localhost -U odoo odoo'
alias odoo-db-create='createdb -h localhost -U odoo odoo -T template0 --encoding=UTF8'

# ---- Docker shortcuts ----
alias dcu="docker compose up -d"
alias dcd="docker compose down"
alias dcl="docker compose logs -f"
alias dps="docker ps --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'"
ALIASEOF

# Install pre-commit hooks if config exists
if [ -f /workspace/.pre-commit-config.yaml ]; then
  cd /workspace && pre-commit install --hook-type pre-commit --hook-type commit-msg 2>/dev/null || true
fi

# Create addons directory if not exists
mkdir -p /workspace/addons /workspace/etc

# Create default odoo.conf if not exists
if [ ! -f /workspace/etc/odoo.conf ]; then
  cat > /workspace/etc/odoo.conf << 'ODOOCONF'
[options]
addons_path = /workspace/addons
db_host = localhost
db_port = 5432
db_user = odoo
db_password = odoo
db_name = odoo
http_port = 8069
longpolling_port = 8072
dev_mode = reload,qweb,werkzeug,xml
log_level = debug
ODOOCONF
fi

echo "✅ Odoo vibe environment ready. Happy coding!"
