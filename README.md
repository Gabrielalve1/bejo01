# Sorvetes Bêjo — Site + Cardápio Digital + Pedido WhatsApp

Projeto pronto baseado no plano do PDF: transformar o projeto da Sorvetes Bêjo em uma solução vendável, não apenas um site bonito.

## O que vem pronto

- Página inicial premium
- Splash screen animado
- Cardápio com filtros
- Cards de produtos
- Modal de produto
- Carrinho simples
- Pedido pelo WhatsApp com mensagem automática
- Galeria
- Seção de valor para a empresa
- Localização
- Painel admin demonstrativo
- Cadastro de produto usando LocalStorage
- SQL sugerido para Supabase
- Vercel pronto

## Arquivos

- index.html
- admin.html
- css/style.css
- js/products.js
- js/app.js
- js/admin.js
- supabase_schema.sql
- vercel.json

## Importante

As imagens estão usando URLs públicas da internet para demonstração.  
Na entrega final, peça fotos reais da Sorvetes Bêjo.

## WhatsApp

Troque todos os números:

```html
5516999999999
```

pelo WhatsApp oficial da empresa.

## Admin

O `admin.html` funciona como demonstração local com LocalStorage.  
Para virar sistema real, use Supabase:

- Auth
- Tabela products
- Tabela categories
- Tabela orders
- Bucket product-images
- RLS e policies

O arquivo `supabase_schema.sql` já tem uma base para isso.

## Deploy no Vercel

1. Suba esses arquivos no GitHub.
2. Importe o projeto no Vercel.
3. Framework: Other.
4. Build command: vazio.
5. Output: vazio.
6. Deploy.

## Próxima evolução

- Login admin real
- Upload de imagens no Supabase Storage
- Produtos vindo do banco
- Pedidos salvos no banco
- Área de status de pedido
- Compressão de imagens antes do upload
