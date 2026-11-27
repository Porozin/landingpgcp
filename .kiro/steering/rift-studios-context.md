---
inclusion: always
---

# Contexto do Projeto — Rift Studios (estúdio de landing pages)

## O que é este projeto

Base técnica e template de landing pages da **Rift Studios**, estúdio solo de **Wally**.
Operação híbrida: freelancing de landing pages + produtos digitais reutilizáveis.
Mercado brasileiro e internacional. Disponibilidade inicial: 2–3 horas por dia.

O produto não é "uma página bonita": é uma **ferramenta de conversão**. O diferencial
é o copywriting orientado à conversão, apoiado por design, responsividade, animações,
SEO básico, WhatsApp/formulário e publicação.

Este repositório é a **base/template**. O site `projects/rift-studios-portfolio/` é
**demonstrativo**: depoimentos, números e WhatsApp são fictícios de propósito, para
mostrar como o cliente pode expor seus próprios feedbacks. Em projetos reais, todo
conteúdo ilustrativo deve ser substituído pelos dados verdadeiros do cliente.

## Pacotes

| Pacote | Preço | Escopo |
|---|---|---|
| Essencial | R$ 197 | Landing page de até 6 seções |
| Profissional | R$ 297 | Mais personalização e recursos |
| Premium | R$ 497 | Projeto mais elaborado |

O piloto de R$ 197 inclui: uma página responsiva, até 6 seções, WhatsApp ou
formulário, identidade visual, publicação, 2 rodadas de ajustes e 7 dias de suporte.
Domínio, hospedagem e manutenção ficam separados.

Meta da operação: R$ 3.000/mês em ~6 meses. 25% do lucro vai para o desenvolvimento
do jogo (Riftbound), que é um projeto separado do caixa do estúdio.

## Fase atual

Validação comercial. Prioridades:

1. Finalizar uma landing page demonstrativa de alto nível.
2. Organizar portfólio e apresentação comercial.
3. Definir pacotes e limites.
4. Prospectar clientes.
5. Fechar os dois primeiros projetos e conseguir depoimentos reais.

## Estrutura do workspace

```
landingpgcp/
├── rift-lp-base/        ← biblioteca opcional de componentes (NÃO editar diretamente)
│   ├── _base/           ← CSS: reset, tokens, tipografia, utilities, componentes
│   ├── _sections/       ← seções HTML para montagem manual (placeholders [CAMPO])
│   ├── _js/             ← scripts: nav, FAQ accordion, form submit, smooth scroll
│   └── _docs/           ← briefing, checklist de entrega, DNS, contrato de escopo
├── projects/
│   └── [slug-cliente]/  ← config.sh + aplicar.sh + index.premium.html + themes/
├── novo-projeto.sh      ← script para criar novo projeto rapidamente
└── README.md
```

## Regras de desenvolvimento

- **Stack:** HTML5 semântico + CSS3 com variáveis customizadas + Vanilla JS. Sem frameworks, sem bundlers, sem dependências npm.
- **Personalização por cliente:** somente via `config.sh` do projeto. O `aplicar.sh` substitui os placeholders `%%VAR%%` e gera o `index.html`. Nunca editar o `index.html` à mão nem alterar `rift-lp-base/`.
- **Formulários:** Web3Forms (gratuito, 250 envios/mês). Chave vai em `input[name="access_key"]`.
- **Deploy:** GitHub Pages (padrão, automatizado por `./aplicar.sh publicar`). Cloudflare Pages/Vercel são opcionais para domínio próprio — ver `_docs/instrucoes-dns.md`.
- **Novo projeto:** rodar `./novo-projeto.sh` na raiz — não copiar manualmente.
- **Placeholders:** seções em `_sections/` usam `[PLACEHOLDER]` em maiúsculas. Sempre substituir todos antes de entregar.
- **Copy:** headline, subheadline, prova social, objeções e CTAs são parte da entrega, não detalhe posterior.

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
- Publicar depoimentos, números ou WhatsApp fictícios em projeto de cliente real
- Adicionar bibliotecas externas (jQuery, Bootstrap, etc.) sem justificativa
- Usar `position: absolute` para layout (usar Grid/Flex)
- Deixar `console.log` ou código de debug em produção
- Publicar sem passar pelo `checklist-entrega.md`
- Começar desenvolvimento sem briefing completo
