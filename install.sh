#!/usr/bin/env bash
# install.sh — pasang obsidian-config sebagai vault Obsidian.
# Usage:
#   bash install.sh                     # default: ~/Obsidian
#   bash install.sh ~/Vaults/Obsidian   # path kustom
#   curl -fsSL <raw-url>/install.sh | bash

set -euo pipefail

VAULT_PATH="${1:-$HOME/Obsidian}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || pwd)"
REPO_URL="${OBSIDIAN_CONFIG_REPO:-https://github.com/gh0st4n/obsidian-config.git}"

info()  { printf '\033[1;34m[i]\033[0m %s\n' "$*"; }
ok()    { printf '\033[1;32m[✓]\033[0m %s\n' "$*"; }
die()   { printf '\033[1;31m[✗]\033[0m %s\n' "$*" >&2; exit 1; }

# --- guard: jangan timpa vault yang sudah ada -------------------------------
if [ -e "$VAULT_PATH" ]; then
  die "Path '$VAULT_PATH' sudah ada. Pilih path lain atau hapus dulu."
fi

# --- sumber vault: repo lokal (jika dijalankan dari clone) atau clone remote --
if [ -d "$SCRIPT_DIR/Obsidian" ]; then
  info "Sumber: clone lokal ($SCRIPT_DIR/Obsidian)"
  SRC="$SCRIPT_DIR/Obsidian"
else
  command -v git >/dev/null || die "git tidak terpasang."
  TMP="$(mktemp -d)"
  trap 'rm -rf "$TMP"' EXIT
  info "Sumber: clone dari $REPO_URL"
  git clone --depth 1 "$REPO_URL" "$TMP/repo" >/dev/null
  SRC="$TMP/repo/Obsidian"
fi

# --- copy vault --------------------------------------------------------------
info "Memasang vault ke: $VAULT_PATH"
mkdir -p "$VAULT_PATH"
cp -a "$SRC/." "$VAULT_PATH/"

# tambahkan setelah `cp -a "$SRC/." "$VAULT_PATH/"`
find "$VAULT_PATH" -name '.gitkeep' -delete

# --- init git opsional -------------------------------------------------------
if command -v git >/dev/null && [ ! -d "$VAULT_PATH/.git" ]; then
  ( cd "$VAULT_PATH" && git init -q && git add . && git commit -qm "init from obsidian-config" )
  ok "Git repo lokal diinisialisasi."
fi

ok "Vault siap di: $VAULT_PATH"
echo
echo "Langkah selanjutnya:"
echo "  1. Buka Obsidian → 'Open folder as vault' → pilih $VAULT_PATH"
echo "  2. Settings → Community plugins → Turn on → install 13 plugin (lihat README)"
echo "  3. Settings → Templater  → Template folder: 99-System/Templates"
echo "  4. Settings → Obsidian Git → remote ke repo private kamu sendiri"