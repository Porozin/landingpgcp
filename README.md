# Rift Studios — Base de Landing Pages

Estrutura reutilizável para criar landing pages profissionais para pequenos negócios.

---

## Estrutura

```
landingpgcp/
├── rift-lp-base/              ← biblioteca opcional de componentes
│   ├── _base/                 ← CSS base (reset, tokens, tipografia, utilities)
│   │   └── components/        ← botões, nav, formulário, WhatsApp float
│   ├── _sections/             ← seções HTML para montagem manual
│   ├── _js/                   ← scripts (nav, FAQ, formulário, scroll)
│   └── _docs/                 ← briefing, entrega, DNS, contrato de escopo
│
├── projects/
│   └── [cliente]/             ← um diretório por projeto
│       ├── config.sh          ← fonte da verdade (textos, cores, contato)
│       ├── aplicar.sh         ← gera o index.html a partir do config.sh
│       ├── index.premium.html ← template do tema premium
│       ├── themes/            ← classico.html e bold.html
│       └── index.html         ← saída gerada (não editar à mão)
│
├── novo-projeto.sh            ← cria um projeto novo
└── README.md
```

> Os temas `premium`, `classico` e `bold` são páginas completas e autocontidas:
> o CSS e o JS ficam inline no HTML. `rift-lp-base/` é uma biblioteca separada,
> para quem quiser montar uma página manualmente, seção por seção.

---

## Como criar um novo projeto

1. Rode o wizard na raiz:
   ```
   ./novo-projeto.sh
   ```

2. Edite `projects/[slug]/config.sh` com o conteúdo do cliente.

3. Gere e visualize:
   ```
   cd projects/[slug]
   ./aplicar.sh
   ```

4. Publique:
   ```
   ./aplicar.sh publicar
   ```

---

## Seções disponíveis (biblioteca manual)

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

Essas seções usam a convenção `[PLACEHOLDER]` e não são chamadas pelo
`aplicar.sh`. Elas servem para montagem manual, junto com `_base/` e `_js/`.

---

## Personalização

Tudo que muda por cliente fica em `config.sh`:

- `ESTILO` — `premium`, `classico` ou `bold`
- nome, slogan, descrição, WhatsApp e e-mail
- `COR_PRIMARIA`, `COR_DESTAQUE`, `COR_FUNDO`, `COR_TEXTO`
- fontes, conteúdo do hero, estatísticas, depoimentos e CTA
- `META_TITULO`, `META_DESC` e `SITE_URL` (canonical/Open Graph)

Os temas `premium` e `classico` usam as quatro cores do config. O `bold` usa
`COR_PRIMARIA`/`COR_DESTAQUE` e mantém o fundo escuro por design. O headline da
seção de features do `premium` é próprio do tema; `classico` e `bold` também
usam `FEAT_TITULO`/`FEAT_SUBTITULO`.

---

## Deploy

O caminho padrão é **GitHub Pages** — gratuito e já automatizado:

```
./aplicar.sh publicar
```

O script commita, faz push para `main` e mostra a URL
`https://[usuario].github.io/[repo]/projects/[slug]/`.

**Cloudflare Pages** e **Vercel** continuam documentados em
`_docs/instrucoes-dns.md` para quem for usar domínio próprio.

---

## Projetos

| Projeto | Status | URL |
|---|---|---|
| rift-studios-portfolio | Template demonstrativo | — |

> O portfólio é ilustrativo: depoimentos, números e WhatsApp são fictícios de
> propósito. Em projetos de clientes reais, substitua todo conteúdo ilustrativo
> pelos dados verdadeiros.

---

## Documentação

- `_docs/checklist-briefing.md` — perguntas para enviar ao cliente
- `_docs/checklist-entrega.md` — verificações antes de publicar
- `_docs/instrucoes-dns.md` — publicação no GitHub Pages / Cloudflare / Vercel
- `_docs/contrato-escopo.md` — definição de escopo para enviar ao cliente
