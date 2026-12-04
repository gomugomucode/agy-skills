#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

for plugin in ai-ml frontend-design coding-engineering superpowers gsd-project-workflow; do
  echo "Installing plugin: $plugin ..."
  agy plugin install "$ROOT_DIR/$plugin"
done

echo ""
echo "All 5 Antigravity skill plugins installed. Start a new agy session to load them."
