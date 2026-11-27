#!/usr/bin/env bash
# =============================================================
#  RIFT STUDIOS — APLICAR CONFIGURAÇÃO
#
#  Uso:
#    ./aplicar.sh           → aplica config.sh e abre no browser
#    ./aplicar.sh publicar  → aplica + publica no GitHub Pages
#    ./aplicar.sh preview   → só abre no browser sem publicar
#
#  Edite config.sh antes de rodar este script.
# =============================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG="$SCRIPT_DIR/config.sh"
THEMES_DIR="$SCRIPT_DIR/themes"
OUT="$SCRIPT_DIR/index.html"

# --- Carrega configuração ---
source "$CONFIG"

echo ""
echo "⬡  RIFT STUDIOS — Aplicando configuração"
echo "============================================"
echo "  Estilo:   $ESTILO"
echo "  Empresa:  $NOME_EMPRESA"
echo "  WhatsApp: $WHATSAPP"
echo "  Cores:    $COR_PRIMARIA / $COR_DESTAQUE"
echo "  Fonte:    $FONTE_TITULO"
echo ""

# --- Seleciona template ---
case "$ESTILO" in
  premium)  TEMPLATE="$SCRIPT_DIR/index.premium.html" ;;
  classico) TEMPLATE="$THEMES_DIR/classico.html" ;;
  bold)     TEMPLATE="$THEMES_DIR/bold.html" ;;
  *)
    echo "❌  Estilo '$ESTILO' inválido. Use: premium | classico | bold"
    exit 1
    ;;
esac

if [ ! -f "$TEMPLATE" ]; then
  echo "❌  Template não encontrado: $TEMPLATE"
  exit 1
fi

# --- Derivados ---
NOME_EMPRESA_LOWER=$(echo "$NOME_EMPRESA" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g' | sed 's/[^a-z0-9-]//g')
FONTE_TITULO_CLEAN=$(echo "$FONTE_TITULO" | sed 's/+/ /g')
FONTE_CORPO_CLEAN=$(echo "$FONTE_CORPO"  | sed 's/+/ /g')
COR_PRIMARIA_ENC=$(printf '%s' "$COR_PRIMARIA" | sed 's/#/%23/g')
SITE_URL="${SITE_URL:-}"
ANO=$(date +%Y)

# --- Validações (avisos, não bloqueiam o preview local) ---
if ! [[ "$WHATSAPP" =~ ^[0-9]{10,15}$ ]] || [ "$WHATSAPP" = "5500000000000" ]; then
  echo "⚠️   WHATSAPP inválido ou ainda é o placeholder: '$WHATSAPP'"
  echo "      Edite config.sh (somente números, com DDI) antes de publicar."
  echo ""
fi
if [ -z "$SITE_URL" ]; then
  echo "⚠️   SITE_URL vazio em config.sh — canonical/Open Graph ficarão incompletos."
  echo ""
fi

# --- Função de substituição ---
apply_var() {
  local file="$1"
  # Escapa caracteres especiais para sed
  local safe_val
  safe_val=$(printf '%s\n' "$3" | sed 's/[\/&]/\\&/g; s/$/\\n/' | tr -d '\n' | sed 's/\\n$//')
  sed -i "s|%%${2}%%|${safe_val}|g" "$file"
}

# --- Copia template para saída ---
cp "$TEMPLATE" "$OUT"
sed -i "1a <!-- Gerado por aplicar.sh em $(date +%Y-%m-%d) — edite config.sh, não este arquivo. -->" "$OUT"

# --- Aplica todas as variáveis ---
apply_var "$OUT" "META_TITULO"          "$META_TITULO"
apply_var "$OUT" "META_DESC"            "$META_DESC"
apply_var "$OUT" "SITE_URL"             "$SITE_URL"
apply_var "$OUT" "NOME_EMPRESA"         "$NOME_EMPRESA"
apply_var "$OUT" "NOME_EMPRESA_LOWER"   "$NOME_EMPRESA_LOWER"
apply_var "$OUT" "SLOGAN"               "$SLOGAN"
apply_var "$OUT" "DESCRICAO"            "$DESCRICAO"
apply_var "$OUT" "WHATSAPP"             "$WHATSAPP"
apply_var "$OUT" "EMAIL"                "$EMAIL"
apply_var "$OUT" "COR_PRIMARIA"         "$COR_PRIMARIA"
apply_var "$OUT" "COR_PRIMARIA_ENC"     "$COR_PRIMARIA_ENC"
apply_var "$OUT" "COR_DESTAQUE"         "$COR_DESTAQUE"
apply_var "$OUT" "COR_FUNDO"            "$COR_FUNDO"
apply_var "$OUT" "COR_TEXTO"            "$COR_TEXTO"
apply_var "$OUT" "FONTE_TITULO"         "$FONTE_TITULO"
apply_var "$OUT" "FONTE_CORPO"          "$FONTE_CORPO"
apply_var "$OUT" "FONTE_TITULO_CLEAN"   "$FONTE_TITULO_CLEAN"
apply_var "$OUT" "FONTE_CORPO_CLEAN"    "$FONTE_CORPO_CLEAN"
apply_var "$OUT" "HERO_BADGE"           "$HERO_BADGE"
apply_var "$OUT" "HERO_TITULO_1"        "$HERO_TITULO_1"
apply_var "$OUT" "HERO_TITULO_2"        "$HERO_TITULO_2"
apply_var "$OUT" "CTA_PRINCIPAL"        "$CTA_PRINCIPAL"
apply_var "$OUT" "CTA_SECUNDARIO"       "$CTA_SECUNDARIO"
apply_var "$OUT" "STAT_1_VAL"           "$STAT_1_VAL"
apply_var "$OUT" "STAT_1_LBL"           "$STAT_1_LBL"
apply_var "$OUT" "STAT_2_VAL"           "$STAT_2_VAL"
apply_var "$OUT" "STAT_2_LBL"           "$STAT_2_LBL"
apply_var "$OUT" "STAT_3_VAL"           "$STAT_3_VAL"
apply_var "$OUT" "STAT_3_LBL"           "$STAT_3_LBL"
apply_var "$OUT" "STAT_4_VAL"           "$STAT_4_VAL"
apply_var "$OUT" "STAT_4_LBL"           "$STAT_4_LBL"
apply_var "$OUT" "FEAT_TITULO"          "$FEAT_TITULO"
apply_var "$OUT" "FEAT_SUBTITULO"       "$FEAT_SUBTITULO"
apply_var "$OUT" "DEP_1_NOME"           "$DEP_1_NOME"
apply_var "$OUT" "DEP_1_CARGO"          "$DEP_1_CARGO"
apply_var "$OUT" "DEP_1_EMOJI"          "$DEP_1_EMOJI"
apply_var "$OUT" "DEP_1_TEXTO"          "$DEP_1_TEXTO"
apply_var "$OUT" "DEP_2_NOME"           "$DEP_2_NOME"
apply_var "$OUT" "DEP_2_CARGO"          "$DEP_2_CARGO"
apply_var "$OUT" "DEP_2_EMOJI"          "$DEP_2_EMOJI"
apply_var "$OUT" "DEP_2_TEXTO"          "$DEP_2_TEXTO"
apply_var "$OUT" "DEP_3_NOME"           "$DEP_3_NOME"
apply_var "$OUT" "DEP_3_CARGO"          "$DEP_3_CARGO"
apply_var "$OUT" "DEP_3_EMOJI"          "$DEP_3_EMOJI"
apply_var "$OUT" "DEP_3_TEXTO"          "$DEP_3_TEXTO"
apply_var "$OUT" "CTA_FINAL_TITULO"     "$CTA_FINAL_TITULO"
apply_var "$OUT" "CTA_FINAL_SUB"        "$CTA_FINAL_SUB"
apply_var "$OUT" "CTA_FINAL_MICRO"      "$CTA_FINAL_MICRO"
apply_var "$OUT" "ANO"                  "$ANO"

# --- Verifica se sobrou algum placeholder ---
LEFTOVERS=$(grep -o '%%[A-Z_]*%%' "$OUT" 2>/dev/null | sort -u || true)
if [ -n "$LEFTOVERS" ]; then
  echo "⚠️   Placeholders não substituídos:"
  echo "$LEFTOVERS" | sed 's/^/      /'
  echo ""
fi

echo "✅  index.html gerado ($ESTILO)"
echo ""

# --- Publicar no GitHub Pages ---
if [ "${1}" = "publicar" ]; then
  echo "🚀  Publicando no GitHub Pages..."
  REPO_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
  PROJECT_PATH="projects/$(basename "$SCRIPT_DIR")/index.html"

  cd "$REPO_DIR"

  # Adiciona tudo do projeto atual + arquivos do sistema
  git add -A
  git commit -m "site: $ESTILO — $NOME_EMPRESA — $(date +%Y-%m-%d)" 2>/dev/null || echo "   Nenhuma mudança nova."
  git push origin main 2>&1 | tail -3 || true

  PAGES_URL="https://${GITHUB_USER}.github.io/${GITHUB_REPO}/projects/$(basename "$SCRIPT_DIR")/"

  echo ""
  echo "✅  Publicado!"
  echo ""
  echo "   🌐  $PAGES_URL"
  echo ""
  echo "   ℹ️   Se for a primeira vez, ative o GitHub Pages:"
  echo "        github.com/${GITHUB_USER}/${GITHUB_REPO}/settings/pages"
  echo "        → Source: Deploy from a branch"
  echo "        → Branch: main / folder: / (root)"
  echo "        → Save"
  echo ""
fi

# --- Abre no browser (sempre, exceto se passou 'publicar' sem preview) ---
if [ "${1}" = "publicar" ]; then
  PAGES_URL="https://${GITHUB_USER}.github.io/${GITHUB_REPO}/projects/$(basename "$SCRIPT_DIR")/"
  if command -v xdg-open &>/dev/null; then
    xdg-open "$PAGES_URL" 2>/dev/null &
  fi
else
  if command -v xdg-open &>/dev/null; then
    xdg-open "$OUT" 2>/dev/null &
    echo "🌐  Abrindo no browser (local)..."
  elif command -v open &>/dev/null; then
    open "$OUT" 2>/dev/null &
  else
    echo "🌐  Abra: file://$OUT"
  fi
fi

echo ""
echo "============================================"
echo "  Mudar tema:    edite config.sh → ESTILO"
echo "  Ver resultado: ./aplicar.sh"
echo "  Publicar:      ./aplicar.sh publicar"
echo "============================================"
echo ""
