# Rift Studios — Base de Landing Pages

Estrutura reutilizável para criar landing pages profissionais para pequenos negócios.

---

## Estrutura

```
landingpgcp/
├── rift-lp-base/          ← sistema de design compartilhado
│   ├── _base/             ← CSS base (reset, tokens, tipografia, utilities)
│   │   └── components/    ← botões, nav, formulário, WhatsApp float
│   ├── _sections/         ← seções HTML reutilizáveis com placeholders
│   ├── _js/               ← scripts (nav, FAQ, formulário, scroll)
│   └── _docs/             ← briefing, entrega, DNS, contrato de escopo
│
└── projects/
    └── [cliente-nome]/    ← um diretório por projeto de cliente
        ├── index.html
        ├── style.css      ← importa _base + tokens do cliente
        └── assets/
```

---

## Como criar um novo projeto

1. Copie a estrutura base:
   ```
   cp -r projects/rift-studios-portfolio projects/[nome-cliente]
   ```

2. Edite `style.css` — defina apenas as 5 variáveis de cor e 2 de fonte

3. Abra `index.html` — monte as seções copiando de `rift-lp-base/_sections/`

4. Substitua todos os `[PLACEHOLDERS]` pelo conteúdo do briefing

5. Deploy via Cloudflare Pages (veja `_docs/instrucoes-dns.md`)

---

## Seções disponíveis

| Arquivo | Uso |
|---|---|
| `hero-split.html` | Texto + imagem lado a lado |
| `hero-centered.html` | Com vídeo ou imagem + lista de checks |
| `hero-form.html` | Formulário embutido no hero |
| `social-proof.html` | Logos + estatísticas + depoimento |
| `features.html` | Grid de benefícios/funcionalidades |
| `how-it-works.html` | Passo a passo numerado |
| `testimonials.html` | Cards de depoimentos |
| `faq.html` | Accordion de perguntas |
| `cta-final.html` | Fechamento + footer |

---

## Personalização rápida (3 variáveis mudam tudo)

```css
:root {
  --color-primary: #6366f1;   /* cor principal */
  --color-accent:  #10b981;   /* cor de destaque (botão, checks) */
  --font-heading:  'Sora', sans-serif;
}
```

---

## Projetos

| Projeto | Status | URL |
|---|---|---|
| rift-studios-portfolio | ✅ Concluído | — |

---

## Documentação

- `_docs/checklist-briefing.md` — perguntas para enviar ao cliente
- `_docs/checklist-entrega.md` — verificações antes de publicar
- `_docs/instrucoes-dns.md` — publicação no Cloudflare Pages / Vercel
- `_docs/contrato-escopo.md` — definição de escopo para enviar ao cliente
