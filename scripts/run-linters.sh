#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "Running Super-Linter locally (requires Docker)..."
docker run --rm -e RUN_LOCAL=true -e VALIDATE_MARKDOWN=true -e VALIDATE_YAML=true \
  -v "$ROOT_DIR":/tmp/lint github/super-linter:latest

echo "Done. If Docker is unavailable, run the GitHub workflow in CI or install linters locally."
