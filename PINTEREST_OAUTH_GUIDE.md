# Pinterest OAuth - Guia de Configuração

Este guia explica como configurar a integração com Pinterest OAuth para desenvolvimento e produção.

## Problemas Comuns

### 1. Pinterest não aceita URLs locais
O Pinterest **não aceita** URIs de redirecionamento que usam:
- `localhost`
- `127.0.0.1`
- Qualquer IP local

Isso causa o erro: `ERR_CONNECTION_REFUSED` quando tentando conectar.

## Soluções

### 🚀 Opção 1: Modo Sandbox (Recomendado para Desenvolvimento)

O modo sandbox usa uma simulação local que não requer conexão real com o Pinterest.

**Para usar:**
1. Mantenha o toggle "Usar Sandbox (Ambiente de Teste)" ativado
2. Clique em "Conectar com Pinterest"
3. Uma janela de simulação será aberta
4. Clique em "Autorizar"

**Vantagens:**
- ✅ Funciona offline
- ✅ Não requer configuração de credenciais
- ✅ Testa todo o fluxo OAuth
- ✅ Seguro para desenvolvimento

**Limitações:**
- ❌ Usa dados mock (fictícios)
- ❌ Limitado a 10 quadros e 50 pins
- ❌ Não para uso em produção

### 🌐 Opção 2: Tunneling com ngrok (Para testes reais)

Use esta opção para testar a integração real com o Pinterest durante o desenvolvimento.

**Passo a passo:**

1. **Instale o ngrok:**
   ```bash
   # macOS
   brew install ngrok/ngrok/ngrok
   
   # Linux/Windows
   # Baixe de https://ngrok.com/download
   ```

2. **Inicie o servidor Next.js:**
   ```bash
   npm run dev
   ```

3. **Inicie o tunneling:**
   ```bash
   # Use o script fornecido
   ./scripts/setup-tunnel.sh
   
   # Ou manualmente
   ngrok http 3000
   ```

4. **Copie a URL HTTPS** fornecida pelo ngrok (ex: `https://abc123.ngrok.io`)

5. **Configure as variáveis de ambiente:**
   ```bash
   # No arquivo .env
   PINTEREST_REDIRECT_URI_DEV=https://abc123.ngrok.io/api/auth/pinterest/callback
   NEXT_PUBLIC_APP_URL=https://abc123.ngrok.io
   ```

6. **Reinicie o servidor Next.js**

7. **Configure o Pinterest Developer Portal:**
   - Adicione a URL do ngrok como redirect URI autorizado
   - Use as credenciais do seu app de produção

8. **Teste a conexão** desativando o modo sandbox

### 🚀 Opção 3: Deploy em Ambiente de Teste

Para testes mais realistas, faça deploy em um ambiente de teste.

**Plataformas recomendadas:**
- Vercel
- Netlify
- Railway
- Render

**Configuração:**
1. Faça deploy da aplicação
2. Configure as variáveis de ambiente na plataforma:
   ```env
   PINTEREST_REDIRECT_URI_PROD=https://seu-app.vercel.app/api/auth/pinterest/callback
   NEXT_PUBLIC_APP_URL=https://seu-app.vercel.app
   PINTEREST_APP_ID=sua_app_id
   PINTEREST_APP_SECRET=sua_app_secret
   ```
3. Adicione a URL do deploy como redirect URI no Pinterest Developer Portal

### 🏭 Opção 4: Produção

Para uso em produção:

1. **Configure o Pinterest Developer Portal:**
   - Crie um app de produção
   - Adicione a URL de produção como redirect URI
   - Obtenha o App ID e App Secret

2. **Configure as variáveis de ambiente:**
   ```env
   # Produção
   PINTEREST_REDIRECT_URI_PROD=https://seu-dominio.com/api/auth/pinterest/callback
   NEXT_PUBLIC_APP_URL=https://seu-dominio.com
   PINTEREST_APP_ID=seu_app_id_real
   PINTEREST_APP_SECRET=seu_app_secret_real
   NODE_ENV=production
   ```

3. **Desative o modo sandbox** na interface

## Configuração de Variáveis de Ambiente

### Desenvolvimento Local (.env)
```env
DATABASE_URL=file:/home/z/my-project/db/custom.db
PINTEREST_REDIRECT_URI_DEV=http://localhost:3000/api/auth/pinterest/callback
PINTEREST_REDIRECT_URI_PROD=https://seu-dominio.com/api/auth/pinterest/callback
NEXT_PUBLIC_APP_URL=http://localhost:3000
NODE_ENV=development
```

### Desenvolvimento com ngrok (.env)
```env
DATABASE_URL=file:/home/z/my-project/db/custom.db
PINTEREST_REDIRECT_URI_DEV=https://abc123.ngrok.io/api/auth/pinterest/callback
PINTEREST_REDIRECT_URI_PROD=https://seu-dominio.com/api/auth/pinterest/callback
NEXT_PUBLIC_APP_URL=https://abc123.ngrok.io
NODE_ENV=development
```

### Produção (.env)
```env
DATABASE_URL=file:/home/z/my-project/db/custom.db
PINTEREST_REDIRECT_URI_PROD=https://seu-dominio.com/api/auth/pinterest/callback
NEXT_PUBLIC_APP_URL=https://seu-dominio.com
PINTEREST_APP_ID=seu_app_id_real
PINTEREST_APP_SECRET=seu_app_secret_real
NODE_ENV=production
```

## Fluxo de OAuth

### Sandbox Mode
1. Usuário clica "Conectar com Pinterest"
2. Sistema abre janela com simulação local
3. Usuário clica "Autorizar" na simulação
4. Sistema gera tokens mock
5. Redireciona para página de sucesso

### Production Mode
1. Usuário clica "Conectar com Pinterest"
2. Sistema abre janela real do Pinterest OAuth
3. Usuário autoriza no Pinterest
4. Pinterest redireciona para callback
5. Sistema troca código por token real
6. Redireciona para página de sucesso

## Solução de Problemas

### Erro: "ERR_CONNECTION_REFUSED"
**Causa:** Pinterest não aceita URLs locais
**Solução:** Use modo sandbox ou configure tunneling

### Erro: "redirect_uri_mismatch"
**Causa:** URI de redirecionamento não está configurada no Pinterest Developer Portal
**Solução:** Adicione a URL exata no portal do Pinterest

### Erro: "invalid_client"
**Causa:** App ID ou App Secret incorretos
**Solução:** Verifique as credenciais no Pinterest Developer Portal

### Erro: "Este aplicativo não registrou um URI de redirecionamento"
**Causa:** Usando sandbox com URI de produção incorreta
**Solução:** Use modo sandbox ou configure URI corretamente

## Deploy

### Vercel
1. Conecte seu repositório ao Vercel
2. Configure as variáveis de ambiente
3. Adicione a URL do Vercel no Pinterest Developer Portal

### Netlify
1. Conecte seu repositório ao Netlify
2. Configure as variáveis de ambiente
3. Adicione a URL do Netlify no Pinterest Developer Portal

## Segurança

- Nunca commit credenciais reais no repositório
- Use variáveis de ambiente para configurações sensíveis
- Valide sempre os tokens recebidos
- Use HTTPS em produção
- Limpe tokens expirados

## Suporte

Se tiver problemas:
1. Verifique as variáveis de ambiente
2. Confirme as configurações no Pinterest Developer Portal
3. Use o modo sandbox para testes iniciais
4. Verifique os logs do servidor para erros detalhados