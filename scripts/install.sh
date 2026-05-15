#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOG_DIR="$ROOT_DIR/logs"
SKILL_ROOT="${SKILL_ROOT:-${CODEX_SKILLS_DIR:-$HOME/.codex/skills}}"
mkdir -p "$LOG_DIR"

cd "$ROOT_DIR"

log() {
  printf '%s\n' "$*" | tee -a "$LOG_DIR/install.log"
}

: > "$LOG_DIR/install.log"

log "Installing Node dependencies..."
npm install 2>&1 | tee -a "$LOG_DIR/install.log"

log "Installing skills into: $SKILL_ROOT"
mkdir -p "$SKILL_ROOT"

skill_dirs=(
  "doudoubei-word-structured-illustration"
  "yuanxuetong-wechat-layout"
  "yuanxuetong-wechat-layout/yuanxuetong-structured-illustration"
)

for skill_dir in "${skill_dirs[@]}"; do
  skill_name="$(basename "$skill_dir")"
  target_dir="$SKILL_ROOT/$skill_name"
  if [[ -e "$target_dir" ]]; then
    backup_dir="$target_dir.backup.$(date +%Y%m%d%H%M%S)"
    mv "$target_dir" "$backup_dir"
    log "Backed up existing skill: $backup_dir"
  fi
  cp -R "$ROOT_DIR/$skill_dir" "$target_dir"
  log "Installed: $skill_name"
done

log "Install complete. Run: bash scripts/validate.sh"
