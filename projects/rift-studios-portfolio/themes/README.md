# Templates de estilo

| Arquivo | Estilo | Descrição |
|---|---|---|
| `../index.premium.html` | `premium` | Moderno, gradientes, containers arredondados, floating cards |
| `classico.html` | `classico` | Layout split profissional, duas colunas, fundo claro, bento grid |
| `bold.html` | `bold` | Dark mode, tipografia uppercase em destaque, bento preto, minimalista agressivo |

Para usar um estilo, edite `../config.sh` e mude a linha:
```
ESTILO="premium"   # ou: classico | bold
```
Depois rode `../aplicar.sh`.

## Variáveis suportadas por tema

| Variável | premium | classico | bold |
|---|:---:|:---:|:---:|
| `COR_PRIMARIA` / `COR_DESTAQUE` | ✅ | ✅ | ✅ |
| `COR_FUNDO` / `COR_TEXTO` | ✅ | ✅ | — (tema escuro fixo) |
| `FONTE_TITULO` / `FONTE_CORPO` | ✅ | ✅ | ✅ |
| `HERO_BADGE` / `HERO_TITULO_1` / `HERO_TITULO_2` | ✅ | ✅ (sem badge) | ✅ |
| `STAT_1..4` | ✅ | ✅ | ✅ |
| `FEAT_TITULO` / `FEAT_SUBTITULO` | — (copy própria) | ✅ | ✅ |
| `DEP_1..3` | ✅ | ✅ | ✅ |
| `CTA_PRINCIPAL` / `CTA_SECUNDARIO` | ✅ | ✅ | ✅ |
| `CTA_FINAL_*` | ✅ | ✅ | ✅ |
| `META_*` / `SITE_URL` | ✅ | ✅ | ✅ |

O tema `premium` deriva tons claros/escuros da cor principal com
`color-mix()`, então qualquer paleta funciona sem editar o CSS.
