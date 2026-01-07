#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ML_DIR="$ROOT_DIR/services/ml"
OUT_ZIP="$ML_DIR/ml_package.zip"

echo "Packaging ML lambda from $ML_DIR to $OUT_ZIP"
pushd "$ML_DIR" > /dev/null
rm -f ml_package.zip
zip -r "$OUT_ZIP" lambda_handler.py >/dev/null
popd > /dev/null
echo "Packaged $OUT_ZIP"
