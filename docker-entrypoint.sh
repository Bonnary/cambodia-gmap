#!/usr/bin/env bash
set -euo pipefail

PBF_URL="${PBF_URL}"
PBF_FILE="${PBF_FILE}"
IMPORT_MARKER="/data/planet-import-complete"

mkdir -p /data

if [ ! -f "$PBF_FILE" ]; then
  echo "Downloading PBF from $PBF_URL..."
  curl -L "$PBF_URL" -o "$PBF_FILE"
fi

if [ ! -f "$IMPORT_MARKER" ]; then
  echo "Importing PBF..."
  /run.sh import
  touch "$IMPORT_MARKER"
fi

exec /run.sh run
