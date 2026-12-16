#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

export PATH="$HOME/.local/bin:$HOME/miniconda3/envs/r_env/bin:$PATH"

BUILD_PDF=false
BUILD_DOCX=false
DO_PUBLISH=false
for arg in "$@"; do
  case "$arg" in
    --pdf)     BUILD_PDF=true ;;
    --docx)    BUILD_DOCX=true ;;
    --all)     BUILD_PDF=true; BUILD_DOCX=true ;;
    --publish) DO_PUBLISH=true ;;
  esac
done

echo "📘 Building Quarto Book (HTML Master): WTP Technical & Operational Handbook..."
quarto render --to html

if [[ "$BUILD_PDF" == true ]]; then
  echo "📄 Rendering PDF (Typst)..."
  quarto render --to typst
fi

if [[ "$BUILD_DOCX" == true ]]; then
  echo "📝 Rendering DOCX..."
  quarto render --to docx
fi

MIRROR_DIR="/mnt/d/agent-output/books/wtp-handbook"
mkdir -p "$MIRROR_DIR"
cp -r _book/* "$MIRROR_DIR/"

if [[ "$DO_PUBLISH" == true ]]; then
  echo "🚀 Publishing to GitHub Pages (gh-pages)..."
  TMP_GH=$(mktemp -d)
  cp -r _book/* "$TMP_GH/"
  touch "$TMP_GH/.nojekyll"
  (
    cd "$TMP_GH"
    git init -q -b gh-pages
    git add .
    git commit -q -m "Publish WTP Handbook ($(date '+%Y-%m-%d %H:%M'))"
    git remote add origin https://github.com/TigisNawaytes/wtp-handbook.git
    git push -f origin gh-pages
  )
  rm -rf "$TMP_GH"
  echo "🌐 Live URL: https://tigisnawaytes.github.io/wtp-handbook/"
fi

echo ""
echo "✅ Build selesai!"
echo "   HTML : $PROJECT_DIR/_book/index.html"
echo "   D:   : $MIRROR_DIR"
if [[ "$BUILD_PDF" == true ]] || [[ "$BUILD_DOCX" == true ]]; then
  ls -lh _book/*.pdf _book/*.docx 2>/dev/null || true
fi
