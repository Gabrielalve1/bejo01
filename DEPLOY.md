Instruções rápidas para deploy no Vercel

1) Instale o Vercel CLI (se ainda não tiver):

```bash
npm i -g vercel
```

2) Faça login na sua conta Vercel:

```bash
vercel login
```

3) Deploy pela CLI (na pasta do projeto):

```bash
vercel --prod
```

Alternativa: conecte este repositório ao Vercel via Git (GitHub/GitLab/Bitbucket) e o Vercel fará deploy automático em push.

Observações:
- O arquivo `vercel.json` já está configurado para servir os arquivos estáticos (`index.html`, `admin.html`).
- Se preferir que eu tente executar o deploy local (usando o `vercel --prod`), autorize-me e confirme que está logado no Vercel nesta máquina.
