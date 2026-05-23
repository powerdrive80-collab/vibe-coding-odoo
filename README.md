<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:1a237e,100:0d47a1&height=200&section=header&text=🔵%20Odoo%20Vibe%20Coding&fontSize=60&fontColor=ffffff&animation=fadeIn" width="100%"/>
</p>

<p align="center">
  <b>Flow-state Odoo development. Devcontainer · Codespaces · AI rules · CI/CD.</b><br>
  A ready-to-code GitHub template for Odoo module development.
</p>

<p align="center">
  <a href="#-quick-start">Quick Start</a> •
  <a href="#-features">Features</a> •
  <a href="#-usage">Usage</a> •
  <a href="#-odoo-development-workflow">Workflow</a> •
  <a href="#-template-structure">Structure</a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Odoo-15.0-1a237e?logo=odoo">
  <img src="https://img.shields.io/badge/devcontainer-ready-0d1117?logo=codespaces&color=%231a237e">
  <img src="https://img.shields.io/badge/pre--commit-enabled-brightgreen?logo=pre-commit">
  <img src="https://img.shields.io/badge/license-LGPL--3-blue">
  <a href="https://github.com/codespaces/new"><img src="https://img.shields.io/badge/Open_in_Codespaces-0d1117?logo=github"></a>
</p>

---

## 🔵 Quick Start

**Use this as a template:**

```bash
# 1. Click "Use this template" on GitHub → "Create a new repository"
# 2. Clone your new repo
git clone https://github.com/your-username/your-odoo-project.git
cd your-odoo-project

# 3. Run setup
chmod +x scripts/setup.sh scripts/odoo-vibe.sh
./scripts/setup.sh

# 4. Start PostgreSQL (Docker)
docker compose up -d db-dev

# 5. Create database
./scripts/odoo-vibe.sh db create

# 6. Install Odoo & scaffold your first module
pip install odoo
./scripts/odoo-vibe.sh scaffold my_module "My Module"

# 7. Enter the flow
./scripts/odoo-vibe.sh
```

**Or use GitHub Codespaces instantly:**

[![Open in Codespaces](https://img.shields.io/badge/Open_in_Codespaces-0d1117?style=for-the-badge&logo=github)](https://github.com/codespaces/new)

---

## ✨ Features

### 🧘 Odoo Development Flow
- **Devcontainer** — PostgreSQL client, Odoo dependencies, Python 3.10
- **Codespaces ready** — develop Odoo modules from any device
- **Docker Compose** — spin up PostgreSQL (or full Odoo stack) locally
- **Auto-setup** — `postCreateCommand` configures everything on boot
- **Starship prompt** — Odoo-themed terminal prompt (🔵)

### 🤖 AI-First Odoo Development
- **GitHub Copilot** — pre-configured with Odoo-specific prompts
- **AI Rules** — model conventions, view templates, security best practices
- **Smart completions** — Copilot enabled for XML, Python, CSV, YAML
- **Conventional commits** — `[MODULE] type: description` format

### 🛠️ Odoo-Specific Tools
- **`odoo-vibe.sh`** — dedicated CLI for Odoo workflow
- **Module scaffold** — `odoo-vibe scaffold <name>` generates full module structure
- **Database ops** — create, drop, reset, psql shortcuts
- **Live reload** — dev mode with `--dev=reload,qweb,werkzeug,xml`
- **Pre-commit hooks** — manifest validation, model naming, security checks

### 🔒 Odoo Quality Gates
- **Manifest validation** — ensure `__manifest__.py` has all required keys
- **Security check** — CI verifies `ir.model.access.csv` exists for modules
- **Model naming** — enforce lowercase dotted convention
- **No print** — detect `print()` statements in production code
- **Ruff + Black** — consistent Python style

---

## 🎵 Usage

### Entering the flow

```bash
# Show project status
./scripts/odoo-vibe.sh

# First-time setup
./scripts/odoo-vibe.sh init

# Scaffold a new module
./scripts/odoo-vibe.sh scaffold sale_commission "Sales Commission"

# Update a module after changes
./scripts/odoo-vibe.sh update sale_commission

# Database operations
./scripts/odoo-vibe.sh db create
./scripts/odoo-vibe.sh db reset
./scripts/odoo-vibe.sh db psql

# Run quality checks
./scripts/odoo-vibe.sh check

# Quick commit
./scripts/odoo-vibe.sh commit "[sale] feat: add discount approval workflow"

# Create PR
./scripts/odoo-vibe.sh pr
```

### Shell aliases (auto-configured)

| Alias | Command | What it does |
|---|---|---|
| `vibe` | — | Show Odoo project info |
| `odb` | `psql -U odoo -d odoo` | Enter PostgreSQL console |
| `odoo-update-module` | `odoo-bin -u module -d odoo` | Quick module update |
| `odoo-scaffold` | `odoo-bin scaffold` | Scaffold new module |
| `odoo-restart` | `docker compose restart odoo` | Restart Odoo container |
| `odoo-logs` | `docker compose logs -f odoo` | Tail Odoo logs |
| `odoo-db-reset` | dropdb + createdb | Reset Odoo database |
| `wip` | `git add -A && git commit -m 'wip'` | Save checkpoint |
| `done` | `git add -A && git commit -m 'feat: ✅'` | Feature complete |
| `pr` | `gh pr create --fill` | Create PR |

---

## 🔵 Odoo Development Workflow

### 1. Scaffold a module

```bash
./scripts/odoo-vibe.sh scaffold my_module "My Module"
```

Generates:
```
addons/my_module/
├── __manifest__.py
├── models/
│   ├── __init__.py
│   └── main_model.py
├── views/
│   └── menu_views.xml
├── security/
│   └── ir.model.access.csv
├── data/
├── tests/
│   ├── __init__.py
│   └── test_main_model.py
├── wizard/
├── static/
│   └── description/
└── README.md
```

### 2. Develop (code → update → verify)

```bash
# Edit models, views, data files...
# Then update the module:
odoo-bin -u my_module -d odoo --stop-after-init

# Quick alias:
odoo-update-module my_module
```

### 3. Test & commit

```bash
# Run pre-commit checks
./scripts/odoo-vibe.sh check

# Commit with convention
./scripts/odoo-vibe.sh commit "[my_module] feat: add discount approval"
```

### 4. Create PR

```bash
./scripts/odoo-vibe.sh pr
```

### Odoo commit convention

```
[MODULE] type: description

Examples:
  [sale] feat: add discount approval workflow
  [stock] fix: correct inventory valuation on returns
  [hr] refactor: extract payroll computation to service class
  [account] docs: update reconciliation guide
  [base] chore: bump version to 15.0.1.1.0
```

---

## 📁 Template Structure

```
vibe-coding-odoo/
├── .devcontainer/
│   ├── Dockerfile              # Odoo dev container (Python 3.10, PG client)
│   ├── devcontainer.json       # Codespaces config (ports 8069, 8072, 5432)
│   └── scripts/
│       └── vibe-init.sh        # Post-create setup (aliases, config, hooks)
├── docker-compose.yml          # PostgreSQL + Odoo stack for local dev
├── addons/                     # Your Odoo modules go here
├── etc/
│   └── odoo.conf               # Odoo configuration
├── .github/
│   ├── workflows/
│   │   ├── vibe-check.yml      # Manifest check + lint + security audit
│   │   └── auto-merge.yml      # Auto-merge bot PRs
│   ├── ISSUE_TEMPLATE/
│   └── PULL_REQUEST_TEMPLATE.md
├── .vscode/
│   ├── settings.json           # Odoo workspace settings
│   └── extensions.json         # Odoo-IDE, SQLTools, snippets
├── ai-rules/
│   ├── COPILOT_INSTRUCTIONS.md # Odoo conventions for Copilot
│   └── AGENTS.md               # Claude/Cursor/Codex Odoo rules
├── scripts/
│   ├── setup.sh                # First-time project setup
│   ├── odoo-vibe.sh            # Odoo flow state CLI
│   └── scaffold-module.sh      # Module generator
├── .editorconfig               # XML + Python rules
├── .env.example                # Odoo environment template
├── .gitignore                  # Odoo-aware gitignore
├── .pre-commit-config.yaml     # Odoo quality gate hooks
├── LICENSE
└── README.md                   # This file
```

---

## 🚀 Customizing

1. **Edit** `etc/odoo.conf` — set your database, addons path, ports
2. **Adjust** `.devcontainer/devcontainer.json` — change Python version, ports, extensions
3. **Update** `docker-compose.yml` — change PostgreSQL version or add services
4. **Tweak** `.pre-commit-config.yaml` — add/remove Odoo quality hooks
5. **Set** `ai-rules/COPILOT_INSTRUCTIONS.md` — your team's Odoo conventions

---

## 📜 License

LGPL-3 — free to use, modify, and distribute.

---

<p align="center">
  <i>Built with 🔵 by <a href="https://github.com/erwan-ai">Erwan Harianto</a></i><br>
  <i>Happy Odoo coding. Stay in flow.</i>
</p>

<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:0d47a1,100:1a237e&height=120&section=footer"/>
</p>
