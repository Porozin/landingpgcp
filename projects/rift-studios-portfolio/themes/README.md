# Templates de estilo

| Arquivo | Estilo | Descrição |
|---|---|---|
| `../index.premium.html` | `premium` | Moderno, gradientes azul/índigo, containers arredondados, floating cards |
| `classico.html` | `classico` | Layout split profissional, duas colunas, fundo claro, bento grid |
| `bold.html` | `bold` | Dark mode, tipografia uppercase em destaque, bento preto, minimalista agressivo |

Para usar um estilo, edite `../config.sh` e mude a linha:
```
ESTILO="premium"   # ou: classico | bold
```
Depois rode `../aplicar.sh`.
