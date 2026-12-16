#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

export PATH="$HOME/.local/bin:$HOME/miniconda3/envs/r_env/bin:$PATH"

BUILD_PDF=false
BUILD_DOCX=false
for arg in "$@"; do
  case "$arg" in
    --pdf)  BUILD_PDF=true ;;
    --docx) BUILD_DOCX=true ;;
    --all)  BUILD_PDF=true; BUILD_DOCX=true ;;
  esac
done

STAGE_DIR="$(mktemp -d)"
trap 'rm -rf "$STAGE_DIR"' EXIT

if [[ "$BUILD_PDF" == true ]]; then
  echo "📄 Rendering PDF (Typst)..."
  quarto render --to typst
  cp -f _book/*.pdf "$STAGE_DIR/"
fi

if [[ "$BUILD_DOCX" == true ]]; then
  echo "📝 Rendering DOCX..."
  quarto render --to docx
  cp -f _book/*.docx "$STAGE_DIR/"
fi

echo "📘 Building Quarto Book (HTML Master): WTP Technical & Operational Handbook..."
quarto render --to html

if compgen -G "$STAGE_DIR/*" > /dev/null; then
  cp -f "$STAGE_DIR"/* _book/
fi

MIRROR_DIR="/mnt/d/agent-output/books/wtp-handbook"
mkdir -p "$MIRROR_DIR"
rm -rf "$MIRROR_DIR/chapters" "$MIRROR_DIR/appendices"
cp -rf _book/* "$MIRROR_DIR/"

echo ""
echo "✅ Build selesai!"
echo "   HTML : $PROJECT_DIR/_book/index.html"
echo "   D:   : $MIRROR_DIR/index.html"
if [[ "$BUILD_PDF" == true ]] || [[ "$BUILD_DOCX" == true ]]; then
  ls -lh _book/*.pdf _book/*.docx 2>/dev/null || true
fi
