#!/usr/bin/env bash
# ==============================================
# Rift Studios — Rebuild bundles de um projeto
# Uso: ./rebuild-bundle.sh [slug-do-projeto]
# Exemplo: ./rebuild-bundle.sh joao-barbeiro-2024
# ==============================================

set -e

SLUG="${1}"

if [ -z "$SLUG" ]; then
  echo "Uso: ./rebuild-bundle.sh [slug-do-projeto]"
  echo ""
  echo "Projetos disponíveis:"
  ls projects/
  exit 1
fi

DEST="projects/${SLUG}"

if [ ! -d "$DEST" ]; then
  echo "❌  Projeto '$SLUG' não encontrado em projects/"
  exit 1
fi

echo "🔄  Rebuilding bundles para: ${SLUG}"

cat \
  rift-lp-base/_base/reset.css \
  rift-lp-base/_base/tokens.css \
  rift-lp-base/_base/typography.css \
  rift-lp-base/_base/utilities.css \
  rift-lp-base/_base/components/btn.css \
  rift-lp-base/_base/components/nav.css \
  rift-lp-base/_base/components/form.css \
  rift-lp-base/_base/components/whatsapp-float.css \
  "${DEST}/style.css" \
  > "${DEST}/bundle.css"

cat \
  rift-lp-base/_js/nav.js \
  rift-lp-base/_js/faq-accordion.js \
  rift-lp-base/_js/smooth-scroll.js \
  > "${DEST}/bundle.js"

CSS_LINES=$(wc -l "${DEST}/bundle.css" | awk '{print $1}')
JS_LINES=$(wc -l "${DEST}/bundle.js" | awk '{print $1}')

echo "✅  Bundles atualizados em ${DEST}/"
echo "   bundle.css: ${CSS_LINES} linhas"
echo "   bundle.js:  ${JS_LINES} linhas"
