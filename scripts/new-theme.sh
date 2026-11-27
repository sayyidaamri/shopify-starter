#!/usr/bin/env bash
# Creates a new Shopify theme project: official Shopify Horizon + this repo's overlay.
# Usage: ./scripts/new-theme.sh <target-folder> [horizon-ref]
#   ./scripts/new-theme.sh ../frivolo-shopify
#   ./scripts/new-theme.sh ../frivolo-shopify v4.5.0
set -euo pipefail

TARGET="${1:?Usage: new-theme.sh <target-folder> [horizon-ref]}"
REF="${2:-main}"
HERE="$(cd "$(dirname "$0")/.." && pwd)"
HORIZON="https://github.com/Shopify/horizon.git"

if [ -e "$TARGET" ]; then
  echo "Target $TARGET already exists. Pick a new folder." >&2
  exit 1
fi

echo "→ Cloning Shopify Horizon ($REF) into $TARGET"
git clone --depth 1 --branch "$REF" "$HORIZON" "$TARGET"

echo "→ Re-initialising git with Horizon as upstream"
git -C "$TARGET" remote rename origin upstream

echo "→ Copying the starter overlay"
cp -R "$HERE/overlay/." "$TARGET/"
cp "$HERE/AGENTS.md" "$TARGET/AGENTS.md"

git -C "$TARGET" add -A
git -C "$TARGET" commit -q -m "Add shopify-starter overlay (sections + AI build rules)"

cat <<EOF

Done. Next steps:
  cd $TARGET
  git remote add origin <your-new-repo-url>   # keep this repo PRIVATE (Horizon licence)
  git push -u origin HEAD
  shopify theme dev --store <your-store>.myshopify.com
Pull future Horizon updates with:
  git fetch upstream && git merge upstream/main
EOF
