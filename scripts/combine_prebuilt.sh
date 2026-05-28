#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="$ROOT_DIR/build"
OUTPUT_PDF="$BUILD_DIR/Especializacion_DL_Completa.pdf"

if ! command -v pdfunite >/dev/null 2>&1; then
  echo "Missing required command: pdfunite" >&2
  exit 1
fi

mkdir -p "$BUILD_DIR"

pdfunite \
  "$ROOT_DIR/volumes/vol-i/Math_Deep_Learning_Vol_I.pdf" \
  "$ROOT_DIR/volumes/vol-ii/Especializacion_DL_Vol_II.pdf" \
  "$ROOT_DIR/volumes/vol-iii/Deep_RL_Vol_III.pdf" \
  "$ROOT_DIR/volumes/vol-iv/NLP_Vol_IV.pdf" \
  "$ROOT_DIR/volumes/vol-v/Graph_Theory_DL_Vol_V.pdf" \
  "$OUTPUT_PDF"

echo "Built $OUTPUT_PDF"
