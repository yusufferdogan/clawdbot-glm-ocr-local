#!/usr/bin/env bash
set -euo pipefail

# Create a dedicated venv for GLM-OCR under the workspace root.
# This avoids PEP 668 "externally-managed-environment" issues on macOS/Homebrew Python.

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
VENV_DIR="$ROOT_DIR/.venv-glm-ocr"

PYTHON_BIN="${PYTHON_BIN:-python3}"

if [ ! -d "$VENV_DIR" ]; then
  "$PYTHON_BIN" -m venv "$VENV_DIR"
fi

# shellcheck disable=SC1091
source "$VENV_DIR/bin/activate"

python -m pip install -U pip setuptools wheel

# CPU wheels (macOS arm64 supported). If you want GPU/CUDA, use a different index on Linux.
python -m pip install -U \
  torch torchvision torchaudio \
  --index-url https://download.pytorch.org/whl/cpu

# GLM-OCR currently recommends Transformers from source.
python -m pip install -U \
  git+https://github.com/huggingface/transformers.git \
  pillow accelerate huggingface_hub safetensors sentencepiece

echo "✅ GLM-OCR venv ready: $VENV_DIR"
