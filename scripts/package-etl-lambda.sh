#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LAMBDA_DIR="$ROOT_DIR/services/etl"
OUT_ZIP="$LAMBDA_DIR/etl_package.zip"

echo "Packaging ETL lambda from $LAMBDA_DIR to $OUT_ZIP"
pushd "$LAMBDA_DIR" > /dev/null
rm -f etl_package.zip
zip -r "$OUT_ZIP" lambda_handler.py >/dev/null
popd > /dev/null
echo "Packaged $OUT_ZIP"
