#!/usr/bin/env bash
set -euo pipefail

cd /workspace

export PATH="${HOME}/.local/bin:${PATH}"

if ! command -v uv >/dev/null 2>&1; then
  curl -LsSf https://astral.sh/uv/install.sh | sh
  export PATH="${HOME}/.local/bin:${PATH}"
fi

git config --global commit.gpgsign false
git config --global user.email "cursoragent@cursor.com"
git config --global user.name "Cursor Agent"

uv sync --extra dev
uv run code-review-graph build
