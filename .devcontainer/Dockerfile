# Vibe Coding Dev Container — Odoo Edition
# Multi-language environment optimized for Odoo module development
FROM mcr.microsoft.com/devcontainers/universal:2-linux

# --- Odoo system dependencies ---
RUN apt-get update && apt-get install -y --no-install-recommends \
    # PostgreSQL
    postgresql-client \
    libpq-dev \
    # Odoo build deps
    build-essential \
    libxml2-dev \
    libxslt1-dev \
    libldap2-dev \
    libsasl2-dev \
    libtiff5-dev \
    libjpeg8-dev \
    libopenjp2-7-dev \
    liblcms2-dev \
    libwebp-dev \
    libharfbuzz-dev \
    libfribidi-dev \
    libxcb1-dev \
    # Terminal & shell
    zsh \
    fish \
    tmux \
    ranger \
    # Dev tools
    entr \
    fswatch \
    ripgrep \
    fd-find \
    bat \
    fzf \
    jq \
    yq \
    httpie \
    tree \
    # Multimedia (for ambient)
    sox \
    libsox-fmt-all \
    ffmpeg \
    && rm -rf /var/lib/apt/lists/*

# --- Starship prompt ---
RUN curl -sS https://starship.rs/install.sh | sh -s -- -y

# --- GitHub CLI ---
RUN curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg \
    | dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" \
    | tee /etc/apt/sources.list.d/github-cli.list > /dev/null \
    && apt-get update && apt-get install -y gh

# --- Python Odoo tools ---
RUN pip install --no-cache-dir \
    pre-commit \
    odoo-autodiscover \
    yapf \
    erpp \
    xmltodict

# --- Odoo CLI aliases (system-wide) ---
RUN echo 'alias odoo-vibe="cd ~/workspace && echo \"🔵 entering Odoo vibe mode...\" && fastfetch"' >> /etc/bash.bashrc \
    && echo 'alias odoo-check="pre-commit run --all-files"' >> /etc/bash.bashrc \
    && echo 'alias odoo-update="odoo-bin -u \$1 -d odoo --stop-after-init 2>/dev/null || echo \"run odoo-bin from your project dir\" "' >> /etc/bash.bashrc \
    && echo 'alias odoo-scaffold="odoo-bin scaffold"' >> /etc/bash.bashrc

COPY .devcontainer/scripts/vibe-init.sh /usr/local/bin/vibe-init
RUN chmod +x /usr/local/bin/vibe-init
