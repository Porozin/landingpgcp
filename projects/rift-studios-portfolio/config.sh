#!/usr/bin/env bash
# =============================================================
#  RIFT STUDIOS — CONFIGURAÇÃO DO PROJETO
#  Edite apenas este arquivo. Depois rode: ./aplicar.sh
# =============================================================

# ----------------------------------------------------
# ESTILO DA PÁGINA (escolha um dos três):
#   premium   → design moderno azul/índigo com gradientes
#   classico  → layout limpo em duas colunas, profissional
#   bold      → hero full-screen tipo agência, impacto visual
# ----------------------------------------------------
ESTILO="premium"

# ----------------------------------------------------
# INFORMAÇÕES DO NEGÓCIO
# ----------------------------------------------------
NOME_EMPRESA="Rift Studios"
SLOGAN="Sua empresa com um site que realmente vende"
DESCRICAO="Landing pages premium entregues em 5 dias úteis. Design profissional, identidade própria e conversão real — a partir de R$ 197."

# ----------------------------------------------------
# CONTATO
# ----------------------------------------------------
WHATSAPP="5500000000000"           # somente números (DDI+DDD+número)
EMAIL="contato@riftstudios.com.br"

# ----------------------------------------------------
# CORES (formato hexadecimal, ex: #2563EB)
# ----------------------------------------------------
COR_PRIMARIA="#2563EB"             # cor principal (botões, gradientes, destaques)
COR_DESTAQUE="#6366F1"             # cor secundária (accents, badges)
COR_FUNDO="#F0F4FF"                # fundo da página
COR_TEXTO="#0A0F2E"                # cor do texto principal

# ----------------------------------------------------
# TIPOGRAFIA
# Fontes disponíveis do Google Fonts:
#   Plus+Jakarta+Sans  |  Sora  |  Manrope  |  Inter
#   Montserrat  |  Poppins  |  DM+Sans  |  Outfit
# ----------------------------------------------------
FONTE_TITULO="Plus+Jakarta+Sans"
FONTE_CORPO="Inter"

# ----------------------------------------------------
# CONTEÚDO DO HERO
# ----------------------------------------------------
HERO_BADGE="Novo — Lançando a Rift Studios"
HERO_TITULO_1="Sua empresa com um site"
HERO_TITULO_2="que realmente vende"  # segunda linha, exibida com destaque
CTA_PRINCIPAL="Pedir orçamento no WhatsApp"
CTA_SECUNDARIO="Ver serviços"

# ----------------------------------------------------
# TRUST STATS (números abaixo do hero)
# ----------------------------------------------------
STAT_1_VAL="5 dias"
STAT_1_LBL="Entrega"
STAT_2_VAL="R\$ 197"
STAT_2_LBL="a partir de"
STAT_3_VAL="100%"
STAT_3_LBL="Responsivo"
STAT_4_VAL="R\$ 0"
STAT_4_LBL="Hospedagem"

# ----------------------------------------------------
# SEÇÃO DE FEATURES
# Título e subtítulo
# ----------------------------------------------------
FEAT_TITULO="Tudo que seu negócio precisa para aparecer de verdade"
FEAT_SUBTITULO="Cada detalhe pensado para converter visitantes em clientes."

# ----------------------------------------------------
# DEPOIMENTOS
# ----------------------------------------------------
DEP_1_NOME="Carlos Mendonça"
DEP_1_CARGO="Proprietário — Restaurante Sabor da Terra"
DEP_1_EMOJI="🧑‍🍳"
DEP_1_TEXTO="Antes eu só tinha um perfil no Instagram. Com a landing page, meu telefone começou a tocar mais — as pessoas chegam já sabendo o que oferecemos."

DEP_2_NOME="Ana Souza"
DEP_2_CARGO="Nutricionista — Clínica Nutre"
DEP_2_EMOJI="👩‍⚕️"
DEP_2_TEXTO="Precisava de uma página que transmitisse credibilidade. O resultado ficou muito acima do esperado para o investimento."

DEP_3_NOME="Rafael Lima"
DEP_3_CARGO="Coach — Método Avança"
DEP_3_EMOJI="👨‍🏫"
DEP_3_TEXTO="Entrega rápida, comunicação clara e resultado profissional. Em 5 dias tinha minha página no ar."

# ----------------------------------------------------
# CTA FINAL
# ----------------------------------------------------
CTA_FINAL_TITULO="Pronto para ter sua página no ar?"
CTA_FINAL_SUB="Manda uma mensagem agora. Em 5 dias úteis, sua presença online está pronta."
CTA_FINAL_MICRO="Sem compromisso · Resposta rápida · Entrega em 5 dias"

# ----------------------------------------------------
# SEO
# ----------------------------------------------------
META_TITULO="$NOME_EMPRESA — $SLOGAN"
META_DESC="$DESCRICAO"

# URL pública final (usada em canonical, Open Graph e Twitter Card)
SITE_URL="https://porozin.github.io/landingpgcp/projects/rift-studios-portfolio/"

# ----------------------------------------------------
# GITHUB PAGES
# Se o repositório é github.com/SEU_USER/SEU_REPO,
# preencha abaixo para publicar com um comando:
# ----------------------------------------------------
GITHUB_USER="Porozin"
GITHUB_REPO="landingpgcp"
