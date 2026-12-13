
#!/usr/bin/env bash
# rename-org.sh — ganti placeholder "T4nLabs" dengan nama organisasi user.
# Usage: bash scripts/rename-org.sh "MyOrg"

set -euo pipefail

NEW="${1:-}"
[ -n "$NEW" ] || { echo "Usage: $0 <NamaOrganisasi>"; exit 1; }

OLD="T4nLabs"
VAULT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../Obsidian" && pwd)"
cd "$VAULT"

# 1) replace text di semua .md
grep -rlZ "$OLD" --include='*.md' . 2>/dev/null \
  | xargs -0 -r sed -i.bak "s/${OLD}/${NEW}/g"

# 2) hapus backup
find . -name '*.bak' -delete

# 3) rename file & folder
find . -depth -name "*${OLD}*" | while IFS= read -r p; do
  d="$(dirname "$p")"; b="$(basename "$p")"
  nb="${b//$OLD/$NEW}"
  mv "$p" "$d/$nb"
  echo "renamed: $p → $d/$nb"
done

echo "✅ Selesai. Cek ulang wikilink [[...]] yang mungkin perlu disesuaikan."