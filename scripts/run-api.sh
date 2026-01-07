#!/usr/bin/env bash
set -euo pipefail
echo "Starting API (services/api/main.py) on http://localhost:8000"
cd "$(dirname "$0")/.." || exit 1
cd services/api
uvicorn main:app --reload --host 0.0.0.0 --port 8000
