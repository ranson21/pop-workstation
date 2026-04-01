#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

"$ROOT_DIR/scripts/install_vscode_extensions.sh"
"$ROOT_DIR/scripts/validate.sh"

echo "Post-install checks complete."

