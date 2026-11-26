---
inclusion: always
---

# Contexto do Projeto — Rift Studios

## O que é este projeto

Base técnica para criação de landing pages profissionais para pequenos negócios, desenvolvida pela Rift Studios — estúdio digital solo em fase inicial.

## Estrutura do workspace

```
landingpgcp/
├── rift-lp-base/        ← sistema de design compartilhado (NÃO editar diretamente)
│   ├── _base/           ← CSS: reset, tokens, tipografia, utilities, componentes
│   ├── _sections/       ← seções HTML reutilizáveis com placeholders [CAMPO]
│   ├── _js/             ← scripts: nav, FAQ accordion, form submit, smooth scroll
│   └── _docs/           ← briefing, checklist de entrega, DNS, contrato de escopo
├── projects/
│   └── [slug-cliente]/  ← um diretório por projeto (index.html + style.css + assets/)
├── novo-projeto.sh      ← script para criar novo projeto rapidamente
└── README.md
```

## Regras de desenvolvimento

- **Stack:** HTML5 semântico + CSS3 com variáveis customizadas + Vanilla JS. Sem frameworks, sem bundlers, sem dependências npm.
- **Personalização por cliente:** somente via tokens CSS em `:root` no `style.css` do projeto. Nunca alterar `rift-lp-base/`.
- **Formulários:** Web3Forms (gratuito, 250 envios/mês). Chave vai em `input[name="access_key"]`.
- **Deploy:** Cloudflare Pages ou Vercel (gratuito). Instrução em `_docs/instrucoes-dns.md`.
- **Novo projeto:** rodar `./novo-projeto.sh` na raiz — não copiar manualmente.
- **Placeholders:** seções em `_sections/` usam `[PLACEHOLDER]` em maiúsculas. Sempre substituir todos antes de entregar.

## Tokens de personalização (3 que mudam tudo)

```css
:root {
  --color-primary:  #_____;  /* cor principal — nav, botão primário, ícones */
  --color-accent:   #_____;  /* destaque — checks, estrelas, eyebrow */
  --font-heading:   'Fonte', sans-serif;
}
```

## Seções disponíveis

| Seção | Quando usar |
|---|---|
| `hero-split` | Texto + imagem lado a lado — serviços locais, produtos físicos |
| `hero-centered` | Vídeo ou imagem vertical + checks — profissionais, cursos |
| `hero-form` | Formulário embutido — geração de leads, pré-cadastro |
| `social-proof` | Logo bar + estatísticas + depoimento destaque |
| `features` | Grid de até 6 benefícios/funcionalidades |
| `how-it-works` | Passo a passo numerado (3-4 etapas) |
| `testimonials` | 3-6 cards de depoimentos com estrelas |
| `faq` | Accordion de 5+ perguntas |
| `cta-final` | Fechamento + footer |

## O que nunca fazer

- Prometer aumento de vendas ou resultado comercial garantido ao cliente
- Adicionar bibliotecas externas (jQuery, Bootstrap, etc.) sem justificativa
- Usar `position: absolute` para layout (usar Grid/Flex)
- Deixar `console.log` ou código de debug em produção
- Publicar sem passar pelo `checklist-entrega.md`
- Começar desenvolvimento sem briefing completo

## Oferta atual

Landing page profissional a partir de R$ 197. Inclui: 1 página, até 6 seções, responsivo, identidade visual, WhatsApp/formulário, publicação, 2 rodadas de ajustes.
