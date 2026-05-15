#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOG_DIR="$ROOT_DIR/logs"
OUT_DIR="$ROOT_DIR/temp/validation"
LOG_FILE="$LOG_DIR/validate.log"

mkdir -p "$LOG_DIR" "$OUT_DIR"
: > "$LOG_FILE"

cd "$ROOT_DIR"

log() {
  printf '%s\n' "$*" | tee -a "$LOG_FILE"
}

required_files=(
  "doudoubei-word-structured-illustration/SKILL.md"
  "doudoubei-word-structured-illustration/assets/templates/structured-illustration.html"
  "doudoubei-word-structured-illustration/assets/logos/doudoubei-logo.png"
  "doudoubei-word-structured-illustration/references/brand-visual-guidelines.md"
  "yuanxuetong-wechat-layout/SKILL.md"
  "yuanxuetong-wechat-layout/assets/wechat-article-demo.html"
  "yuanxuetong-wechat-layout/yuanxuetong-structured-illustration/SKILL.md"
  "yuanxuetong-wechat-layout/yuanxuetong-structured-illustration/assets/templates/structured-illustration.html"
  "yuanxuetong-wechat-layout/yuanxuetong-structured-illustration/references/brand-visual-guidelines.md"
)

for file in "${required_files[@]}"; do
  if [[ ! -f "$file" ]]; then
    log "Missing required file: $file"
    exit 1
  fi
done

rm -rf "$OUT_DIR/doudoubei" "$OUT_DIR/yuanxuetong"

bash doudoubei-word-structured-illustration/scripts/render-illustrations.sh \
  doudoubei-word-structured-illustration/assets/templates/structured-illustration.html \
  "$OUT_DIR/doudoubei" 2>&1 | tee -a "$LOG_FILE"

bash yuanxuetong-wechat-layout/yuanxuetong-structured-illustration/scripts/render-illustrations.sh \
  yuanxuetong-wechat-layout/yuanxuetong-structured-illustration/assets/templates/structured-illustration.html \
  "$OUT_DIR/yuanxuetong" 2>&1 | tee -a "$LOG_FILE"

doudoubei_count="$(find "$OUT_DIR/doudoubei" -name '*.png' -type f | wc -l | tr -d ' ')"
yuanxuetong_count="$(find "$OUT_DIR/yuanxuetong" -name '*.png' -type f | wc -l | tr -d ' ')"

if [[ "$doudoubei_count" -lt 1 || "$yuanxuetong_count" -lt 1 ]]; then
  log "PNG export count is invalid: doudoubei=$doudoubei_count yuanxuetong=$yuanxuetong_count"
  exit 1
fi

log "Validation passed: doudoubei=$doudoubei_count yuanxuetong=$yuanxuetong_count"
