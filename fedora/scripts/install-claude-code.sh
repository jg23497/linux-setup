#!/usr/bin/env bash

set -Eeuo pipefail

readonly FEDORA_SETUP_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
LOG_CONTEXT="claude-code"

source "$FEDORA_SETUP_DIR/lib/logging.sh"

if rpm -q claude-code >/dev/null 2>&1 || command -v claude >/dev/null 2>&1 || [[ -x $HOME/.local/bin/claude ]]; then
    log "Claude Code is already installed; skipping"
    exit 0
fi

# https://code.claude.com/docs/en/setup#dnf
if [[ ! -f /etc/yum.repos.d/claude-code.repo ]]; then
    log "Adding the Claude Code stable repository"
    sudo tee /etc/yum.repos.d/claude-code.repo >/dev/null <<'EOF'
[claude-code]
name=Claude Code
baseurl=https://downloads.claude.ai/claude-code/rpm/stable
enabled=1
gpgcheck=1
gpgkey=https://downloads.claude.ai/keys/claude-code.asc
EOF
fi

log "Installing Claude Code"
sudo dnf install -y claude-code
log "Claude Code installation finished"
