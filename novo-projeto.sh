#!/usr/bin/env bash
# =============================================================
#  RIFT STUDIOS — Criar novo projeto de cliente
#
#  Uso: ./novo-projeto.sh
#
#  O script vai perguntar as informações necessárias e
#  criar um projeto pronto para editar e publicar.
# =============================================================

set -e

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="$ROOT/projects/rift-studios-portfolio"

echo ""
echo "⬡  RIFT STUDIOS — Novo projeto de cliente"
echo "============================================"
echo ""

# ─── Inputs ───────────────────────────────────────────────
read -rp "  Slug do projeto (ex: joao-barbeiro): " SLUG
SLUG=$(echo "$SLUG" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g' | sed 's/[^a-z0-9-]//g')

DEST="$ROOT/projects/$SLUG"

if [ -d "$DEST" ]; then
  echo ""
  echo "❌  Projeto '$SLUG' já existe em projects/"
  exit 1
fi

echo ""
echo "  Estilo do site:"
echo "    1) premium  — gradientes, floating cards, moderno"
echo "    2) classico — split layout, fundo claro, profissional"
echo "    3) bold     — dark mode, tipografia forte, impacto"
echo ""
read -rp "  Escolha (1/2/3) [1]: " ESTILO_NUM
case "$ESTILO_NUM" in
  2) ESTILO="classico" ;;
  3) ESTILO="bold"     ;;
  *) ESTILO="premium"  ;;
esac

echo ""
read -rp "  Nome da empresa/negócio: "          NOME_EMPRESA
read -rp "  Slogan em uma frase: "              SLOGAN
read -rp "  Descrição curta (para o hero): "    DESCRICAO
read -rp "  WhatsApp (somente números, ex: 5511999999999): " WHATSAPP
read -rp "  E-mail de contato: "                EMAIL
echo ""
read -rp "  Cor principal hex (ex: #2563EB): "  COR_PRIMARIA
read -rp "  Cor de destaque hex (ex: #6366F1): " COR_DESTAQUE
echo ""
echo "  Fontes disponíveis: Plus+Jakarta+Sans | Sora | Manrope | Montserrat | Poppins | DM+Sans"
read -rp "  Fonte do título [Plus+Jakarta+Sans]: " FONTE_TITULO
FONTE_TITULO="${FONTE_TITULO:-Plus+Jakarta+Sans}"

echo ""

# ─── Copia template base ──────────────────────────────────
cp -r "$TEMPLATE_DIR" "$DEST"

# Remove arquivos que não são necessários no cliente
rm -f "$DEST/bundle.css" "$DEST/bundle.js" "$DEST/index.html"

# ─── Gera config.sh do cliente ────────────────────────────
FONTE_CORPO="Inter"
NOME_LOWER=$(echo "$NOME_EMPRESA" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g' | sed 's/[^a-z0-9-]//g')

cat > "$DEST/config.sh" << CONFIGEOF
#!/usr/bin/env bash
# =============================================================
#  CONFIGURAÇÃO DO PROJETO — ${NOME_EMPRESA}
#  Criado em: $(date +%Y-%m-%d)
#
#  Edite aqui e rode: ./aplicar.sh  para ver as mudanças
#                     ./aplicar.sh publicar  para publicar
# =============================================================

ESTILO="${ESTILO}"

NOME_EMPRESA="${NOME_EMPRESA}"
SLOGAN="${SLOGAN}"
DESCRICAO="${DESCRICAO}"

WHATSAPP="${WHATSAPP}"
EMAIL="${EMAIL}"

COR_PRIMARIA="${COR_PRIMARIA}"
COR_DESTAQUE="${COR_DESTAQUE}"
COR_FUNDO="#F0F4FF"
COR_TEXTO="#0A0F2E"

FONTE_TITULO="${FONTE_TITULO}"
FONTE_CORPO="Inter"

HERO_BADGE="Bem-vindo a ${NOME_EMPRESA}"
HERO_TITULO_1="${SLOGAN}"
HERO_TITULO_2="com qualidade"
HERO_DESTAQUE="qualidade"
CTA_PRINCIPAL="Falar pelo WhatsApp"
CTA_SECUNDARIO="Ver serviços"

STAT_1_VAL="5 dias"
STAT_1_LBL="Entrega"
STAT_2_VAL="R\$ 197"
STAT_2_LBL="a partir de"
STAT_3_VAL="100%"
STAT_3_LBL="Responsivo"
STAT_4_VAL="R\$ 0"
STAT_4_LBL="Hospedagem"

FEAT_TITULO="O que você recebe"
FEAT_SUBTITULO="Cada detalhe pensado para converter visitantes em clientes."

DEP_1_NOME="[Nome do Cliente 1]"
DEP_1_CARGO="[Cargo / Empresa]"
DEP_1_EMOJI="😊"
DEP_1_TEXTO="[Depoimento real do cliente. Use linguagem natural, específica e com resultado concreto.]"

DEP_2_NOME="[Nome do Cliente 2]"
DEP_2_CARGO="[Cargo / Empresa]"
DEP_2_EMOJI="🙌"
DEP_2_TEXTO="[Depoimento real do cliente 2.]"

DEP_3_NOME="[Nome do Cliente 3]"
DEP_3_CARGO="[Cargo / Empresa]"
DEP_3_EMOJI="⭐"
DEP_3_TEXTO="[Depoimento real do cliente 3.]"

CTA_FINAL_TITULO="Pronto para começar?"
CTA_FINAL_SUB="Entre em contato agora. Resposta rápida."
CTA_FINAL_MICRO="Sem compromisso · Resposta rápida"

META_TITULO="${NOME_EMPRESA} — ${SLOGAN}"
META_DESC="${DESCRICAO}"

GITHUB_USER="Porozin"
GITHUB_REPO="landingpgcp"
CONFIGEOF

chmod +x "$DEST/config.sh"

# ─── Gera os bundles CSS/JS ───────────────────────────────
cat \
  "$ROOT/rift-lp-base/_base/reset.css" \
  "$ROOT/rift-lp-base/_base/tokens.css" \
  "$ROOT/rift-lp-base/_base/typography.css" \
  "$ROOT/rift-lp-base/_base/utilities.css" \
  "$ROOT/rift-lp-base/_base/components/btn.css" \
  "$ROOT/rift-lp-base/_base/components/nav.css" \
  "$ROOT/rift-lp-base/_base/components/form.css" \
  "$ROOT/rift-lp-base/_base/components/whatsapp-float.css" \
  "$DEST/style.css" \
  > "$DEST/bundle.css"

cat \
  "$ROOT/rift-lp-base/_js/nav.js" \
  "$ROOT/rift-lp-base/_js/faq-accordion.js" \
  "$ROOT/rift-lp-base/_js/smooth-scroll.js" \
  > "$DEST/bundle.js"

# ─── Aplica o tema inicial ────────────────────────────────
cd "$DEST"
bash aplicar.sh 2>/dev/null | grep -E "✅|❌|⚠️" || true

echo ""
echo "✅  Projeto criado em: projects/$SLUG"
echo ""
echo "  Próximos passos:"
echo "    1. Edite  projects/$SLUG/config.sh  com o conteúdo do cliente"
echo "    2. Rode   cd projects/$SLUG && ./aplicar.sh  para ver o resultado"
echo "    3. Publique com  ./aplicar.sh publicar"
echo ""
echo "  URL após publicar:"
echo "    https://Porozin.github.io/landingpgcp/projects/$SLUG/"
echo ""
