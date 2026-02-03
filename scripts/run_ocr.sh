#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 /path/to/image" >&2
  exit 2
fi

IMAGE_PATH="$1"

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
VENV_DIR="$ROOT_DIR/.venv-glm-ocr"

if [ ! -d "$VENV_DIR" ]; then
  echo "Venv not found. Running setup..." >&2
  bash "$ROOT_DIR/skills/glm-ocr-local/scripts/setup_venv.sh" >&2
fi

# shellcheck disable=SC1091
source "$VENV_DIR/bin/activate"

python "$ROOT_DIR/skills/glm-ocr-local/scripts/glm_ocr_run.py" "$IMAGE_PATH"
