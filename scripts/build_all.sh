#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="$ROOT_DIR/build"
VOLUME_BUILD_DIR="$BUILD_DIR/volumes"
OUTPUT_PDF="$BUILD_DIR/Especializacion_DL_Completa.pdf"

require_command() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Missing required command: $1" >&2
    exit 1
  fi
}

compile_volume() {
  local volume_dir="$1"
  local root_file="$2"
  local output_name="$3"
  local out_dir="$VOLUME_BUILD_DIR/$volume_dir"

  mkdir -p "$out_dir"
  (
    cd "$ROOT_DIR/volumes/$volume_dir"
    latexmk \
      -xelatex \
      -interaction=nonstopmode \
      -halt-on-error \
      -file-line-error \
      -outdir="$out_dir" \
      "$root_file"
  )
  cp "$out_dir/${root_file%.tex}.pdf" "$BUILD_DIR/$output_name"
}

require_command latexmk
require_command xelatex
require_command pdfunite

mkdir -p "$BUILD_DIR" "$VOLUME_BUILD_DIR"

compile_volume "vol-i" "main.tex" "01-volumen-i.pdf"
compile_volume "vol-ii" "main2.tex" "02-volumen-ii.pdf"
compile_volume "vol-iii" "main3.tex" "03-volumen-iii.pdf"
compile_volume "vol-iv" "main4.tex" "04-volumen-iv.pdf"
compile_volume "vol-v" "main5.tex" "05-volumen-v.pdf"

pdfunite \
  "$BUILD_DIR/01-volumen-i.pdf" \
  "$BUILD_DIR/02-volumen-ii.pdf" \
  "$BUILD_DIR/03-volumen-iii.pdf" \
  "$BUILD_DIR/04-volumen-iv.pdf" \
  "$BUILD_DIR/05-volumen-v.pdf" \
  "$OUTPUT_PDF"

echo "Built $OUTPUT_PDF"
