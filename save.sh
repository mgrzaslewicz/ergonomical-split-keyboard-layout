#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

LAYOUT_FILES=("silakka54.vil" "cyboard-imprint.vil")
for LAYOUT_FILE in "${LAYOUT_FILES[@]}"; do
  LAYOUT_FILE_TMP="${LAYOUT_FILE}.tmp"
  jq . "$LAYOUT_FILE" > "$LAYOUT_FILE_TMP" && mv "$LAYOUT_FILE_TMP" "$LAYOUT_FILE"
  python3 generate_layout.py "$LAYOUT_FILE"
  git add "$LAYOUT_FILE" "${LAYOUT_FILE%.vil}.html"
done

if git diff --cached --quiet; then
  echo "No layout changes to commit"
  exit 0
fi
git commit -m "${1:-Update layout}"
