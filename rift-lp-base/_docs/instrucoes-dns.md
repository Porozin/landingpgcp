# Publicação e DNS — Rift Studios

Instruções para publicar a landing page e apontar o domínio do cliente.

---

## Opção A: GitHub Pages (padrão)

O `aplicar.sh publicar` já executa o fluxo abaixo automaticamente.

### 1. Publicar

1. O projeto fica em `projects/[slug]/` dentro do repositório.
2. Rode:
   ```
   cd projects/[slug]
   ./aplicar.sh publicar
   ```
3. O script commita, faz push para `main` e mostra a URL:
   `https://[usuario].github.io/[repo]/projects/[slug]/`

### 2. Ativar o GitHub Pages (só na primeira vez)

1. GitHub → repositório → **Settings** → **Pages**
2. **Source:** Deploy from a branch
3. **Branch:** `main` / folder `/ (root)`
4. **Save**
5. Aguarde cerca de 1 minuto.

### 3. Domínio próprio no GitHub Pages

1. **Settings** → **Pages** → **Custom domain**
2. Digite o domínio e salve.
3. No provedor do domínio, crie:
   - `CNAME` para `www` apontando para `[usuario].github.io`, ou
   - os registros `A` indicados pelo GitHub para o domínio raiz.
4. Marque **Enforce HTTPS**.

---

## Opção B: Cloudflare Pages

### 1. Criar conta e repositório

1. Crie uma conta em [cloudflare.com](https://cloudflare.com) (gratuito)
2. No GitHub, crie um repositório para o projeto do cliente (pode ser privado)
3. Suba o `index.html` gerado (o tema já é autocontido: CSS e JS inline)

### 2. Conectar ao Cloudflare Pages

1. No painel do Cloudflare → **Workers & Pages** → **Create application** → **Pages**
2. Selecione **Connect to Git** → autorize o GitHub
3. Escolha o repositório do projeto
4. Configurações de build:
   - **Framework preset:** None
   - **Build command:** (deixar vazio)
   - **Build output directory:** `/` (ou a pasta raiz)
5. Clique em **Save and Deploy**
6. Aguarde ~30 segundos. O site estará em `nome-projeto.pages.dev`

### 3. Apontar domínio customizado

1. No projeto Pages → **Custom domains** → **Set up a custom domain**
2. Digite o domínio do cliente (ex: `meusite.com.br`)
3. O Cloudflare vai mostrar os registros DNS necessários
4. Acesse o painel do provedor do domínio do cliente e adicione:
   - Tipo: `CNAME`
   - Nome: `@` (ou `www`)
   - Valor: `nome-projeto.pages.dev`
5. Propagação leva de 5 minutos a 24 horas

**Para Registro.br (domínios .com.br):**
1. Acesse registro.br → faça login → clique no domínio
2. Vá em **DNS** → **Editar zona DNS**
3. Adicione o registro CNAME conforme indicado pelo Cloudflare

---

## Opção C: Vercel

1. Crie conta em [vercel.com](https://vercel.com) com GitHub
2. **New Project** → importe o repositório
3. Framework: **Other** | Root directory: `/`
4. Deploy → URL gerada: `nome-projeto.vercel.app`
5. Para domínio: **Settings** → **Domains** → adicione e siga as instruções

---

## Checklist de publicação (antes de entregar ao cliente)

- [ ] Página abre corretamente no Chrome (desktop)
- [ ] Página abre corretamente no Chrome (mobile, 375px)
- [ ] Todas as imagens carregam (sem broken images)
- [ ] Botão WhatsApp abre o contato certo
- [ ] Formulário envia e mostra mensagem de sucesso
- [ ] Formulário chega no e-mail cadastrado
- [ ] Menu mobile abre e fecha
- [ ] Scroll suave funciona nos links de âncora
- [ ] Título da aba do navegador está correto
- [ ] Favicon aparece na aba
- [ ] Meta description está preenchida
- [ ] `SITE_URL` no `config.sh` aponta para a URL publicada
- [ ] HTTPS ativo (cadeado verde)
- [ ] URL do domínio customizado funciona
