#!/usr/bin/env bash
# ==============================================
# Rift Studios — Script de novo projeto
# Uso: ./novo-projeto.sh
# ==============================================

set -e

echo ""
echo "⬡  RIFT STUDIOS — Novo projeto"
echo "================================"
echo ""

# --- Inputs ---
read -p "Slug do cliente (ex: joao-barbeiro-2024): " SLUG
read -p "Nome do negócio (ex: João Barbeiro): "       NOME
read -p "Cor primária hex (ex: #1a1a2e): "            COR_PRIMARY
read -p "Cor de destaque hex (ex: #c9a84c): "         COR_ACCENT
read -p "Fonte do título (ex: Sora ou Montserrat): "  FONTE_HEADING
read -p "Número WhatsApp (somente dígitos, ex: 5511999999999): " WA_NUM
echo ""

# --- Destino ---
DEST="projects/${SLUG}"

if [ -d "$DEST" ]; then
  echo "❌  Pasta '$DEST' já existe. Escolha outro slug."
  exit 1
fi

# --- Copia template ---
cp -r "projects/rift-studios-portfolio" "$DEST"

# --- Substitui tokens no style.css ---
cat > "${DEST}/style.css" <<EOF
/* =============================================
   ESTILO DO PROJETO — ${NOME}
   Gerado em: $(date +%Y-%m-%d)
   ============================================= */

:root {
  --color-primary:        ${COR_PRIMARY};
  --color-primary-dark:   ${COR_PRIMARY}cc;
  --color-primary-light:  ${COR_PRIMARY}22;

  --color-accent:         ${COR_ACCENT};
  --color-accent-dark:    ${COR_ACCENT}cc;

  --color-bg:             #ffffff;
  --color-surface:        #f8fafc;
  --color-surface-dark:   #0f172a;

  --color-text:           #0f172a;
  --color-text-muted:     #64748b;
  --color-text-on-dark:   #f1f5f9;

  --color-border:         #e2e8f0;

  --font-heading: '${FONTE_HEADING}', sans-serif;
  --font-body:    'Inter', sans-serif;
}
EOF

# --- Atualiza número de WhatsApp no index.html ---
sed -i "s|5500000000000|${WA_NUM}|g" "${DEST}/index.html"

# --- Atualiza ano no footer ---
ANO=$(date +%Y)
sed -i "s|© 2024 Rift Studios|© ${ANO} ${NOME}|g" "${DEST}/index.html"

# --- Gera bundles CSS e JS (necessário para deploy isolado) ---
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

echo "   ✅ bundle.css e bundle.js gerados"

# --- Cria README do projeto ---
cat > "${DEST}/README.md" <<EOF
# ${NOME} — Landing Page

Projeto criado em: $(date +%Y-%m-%d)

## Personalização

- Edite \`style.css\` para ajustar cores e fontes
- Edite \`index.html\` para trocar textos, imagens e seções
- Assets em \`assets/\` (logo, imagens, favicon)

## WhatsApp

Número configurado: \`${WA_NUM}\`
Link: https://wa.me/${WA_NUM}

## Deploy

Veja: \`../../rift-lp-base/_docs/instrucoes-dns.md\`

## Checklist

- \`../../rift-lp-base/_docs/checklist-entrega.md\`
EOF

echo "✅  Projeto criado em: ${DEST}"
echo ""
echo "Próximos passos:"
echo "  1. Abra ${DEST}/index.html no browser para ver o resultado"
echo "  2. Substitua os textos e imagens pelo conteúdo do briefing"
echo "  3. Adicione a logo em ${DEST}/assets/"
echo "  4. Teste em mobile antes de entregar"
echo "  5. Siga ${DEST}/../../rift-lp-base/_docs/instrucoes-dns.md para publicar"
echo ""
