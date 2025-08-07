# Guia de Configuração da API do Pinterest

Este guia explica como configurar a integração com a API do Pinterest para o PsicoPins.

## 📋 Pré-requisitos

- Conta no Pinterest
- Para produção: Conta no Pinterest Developer Portal
- Conhecimento básico de OAuth 2.0

## 🏖️ Ambiente de Sandbox vs Produção

### Sandbox (Ambiente de Teste)

**O que é:**
- Ambiente de teste fornecido pelo Pinterest
- Usa credenciais fixas e pré-configuradas
- Ideal para desenvolvimento e testes iniciais

**Credenciais Fixas do Sandbox:**
- **App ID**: `1439928`
- **App Secret**: `d715e0a5c7114b5aa4e3b7ad3a9b8967`
- **Redirect URI**: `http://localhost:3000/api/auth/pinterest/callback`

**Vantagens:**
- ✅ Não requer registro de aplicação
- ✅ Funciona imediatamente
- ✅ Ideal para testes e desenvolvimento
- ✅ Sem necessidade de aprovação

**Limitações:**
- ⚠️ Apenas 10 quadros e 50 pins
- ⚠️ Dados de teste limitados
- ⚠️ Não pode publicar pins públicos reais
- ⚠️ Dados resetados periodicamente

### Produção (Ambiente Real)

**O que é:**
- Ambiente real com suas próprias credenciais
- Requer registro e aprovação no Pinterest Developer Portal
- Para uso em produção com acesso total

**Requisitos:**
- ✅ Aplicação registrada no Pinterest Developer Portal
- ✅ Aplicação aprovada pelo Pinterest
- ✅ Termos de uso e política de privacidade
- ✅ Configuração de redirect URIs

**Vantagens:**
- ✅ Acesso total à API do Pinterest
- ✅ Sem limites de teste
- ✅ Pode publicar pins públicos
- ✅ Dados reais e persistentes

## 🔧 Configuração

### Opção 1: Usar Sandbox (Recomendado para começar)

1. **Nenhuma configuração necessária!**
   - O sandbox usa credenciais fixas pré-configuradas
   - Basta ativar o modo sandbox na interface

2. **Testar a conexão:**
   - Vá para a página de configurações
   - Ative "Usar Sandbox (Ambiente de Teste)"
   - Clique em "Conectar com Pinterest"
   - Autorize o aplicativo

### Opção 2: Configurar Produção

#### 1. Criar Aplicação no Pinterest Developer Portal

1. Acesse [Pinterest Developers](https://developers.pinterest.com/)
2. Faça login com sua conta do Pinterest
3. Clique em "Create App"
4. Preencha as informações:
   - **App Name**: PsicoPins Dashboard
   - **App Description**: Dashboard para automação de pins de afiliados
   - **Website URL**: https://seusite.com (para produção)
   - **Privacy Policy URL**: https://seusite.com/privacy
   - **Terms of Service URL**: https://seusite.com/terms

#### 2. Configurar OAuth 2.0

1. Na seção "Authentication", configure:
   - **Redirect URIs**: 
     - Desenvolvimento: `http://localhost:3000/api/auth/pinterest/callback`
     - Produção: `https://seusite.com/api/auth/pinterest/callback`
   
2. Selecione os **Scopes** necessários:
   - `boards:read` - Ler quadros
   - `boards:write` - Criar/editar quadros
   - `pins:read` - Ler pins
   - `pins:write` - Criar/editar pins
   - `user_accounts:read` - Ler informações do usuário

#### 3. Configurar Variáveis de Ambiente

Copie o arquivo `.env.example` para `.env` e configure:

```bash
cp .env.example .env
```

Edite o arquivo `.env` para produção:

```env
# Configurações do Pinterest API (Produção)
PINTEREST_APP_ID=seu_app_id_aqui
PINTEREST_APP_SECRET=seu_app_secret_aqui
PINTEREST_REDIRECT_URI=https://seusite.com/api/auth/pinterest/callback

# Outras configurações...
NEXTAUTH_URL=https://seusite.com
NEXTAUTH_SECRET=sua_chave_secreta_aqui
DATABASE_URL="file:./dev.db"
NEXT_PUBLIC_APP_URL=https://seusite.com
NODE_ENV=production
```

## 🚀 Como Usar

### Para Sandbox (Teste)

1. **Ative o modo sandbox:**
   - Na página de configurações, ative "Usar Sandbox (Ambiente de Teste)"
   - As credenciais fixas serão usadas automaticamente

2. **Conecte:**
   - Clique em "Conectar com Pinterest"
   - Autorize o aplicativo
   - Pronto! Você está conectado ao sandbox

### Para Produção

1. **Configure suas credenciais:**
   - Adicione suas credenciais reais no `.env`
   - Desative o modo sandbox

2. **Conecte:**
   - Clique em "Conectar com Pinterest"
   - Autorize o aplicativo
   - Pronto! Você está conectado à produção

## 🔗 Fluxo de Autenticação OAuth 2.0

O sistema implementa o fluxo completo de OAuth 2.0:

1. **Início**: Usuário clica em "Conectar com Pinterest"
2. **Redirecionamento**: Sistema redireciona para o Pinterest
3. **Autorização**: Usuário autoriza o aplicativo
4. **Callback**: Pinterest redireciona de volta com código de autorização
5. **Troca de Token**: Sistema troca código por access token
6. **Armazenamento**: Token é armazenado no banco de dados
7. **Uso**: Token é usado para chamadas à API

## 📚 Endpoints da API

### Autenticação
- `GET /api/auth/pinterest/connect` - Inicia fluxo OAuth
- `GET /api/auth/pinterest/callback` - Callback OAuth

### Operações com Pinterest
- `POST /api/pinterest` - Operações gerais (criar pins, etc.)
- `GET /api/boards` - Listar quadros
- `POST /api/pins` - Criar pins
- `GET /api/analytics` - Obter analytics

## 🛠️ Exemplos de Uso

### Conectar com Pinterest (Sandbox)
```javascript
// Redirecionar para URL de autorização
window.location.href = '/api/auth/pinterest/connect?sandbox=true';
```

### Conectar com Pinterest (Produção)
```javascript
// Redirecionar para URL de autorização
window.location.href = '/api/auth/pinterest/connect?sandbox=false';
```

### Criar um Pin
```javascript
const response = await fetch('/api/pinterest', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    action: 'createPin',
    title: 'Meu Pin',
    description: 'Descrição do pin',
    imageUrl: 'https://exemplo.com/imagem.jpg',
    link: 'https://exemplo.com/produto',
    boardId: 'board_id_aqui'
  })
});
```

### Listar Quadros
```javascript
const response = await fetch('/api/boards');
const data = await response.json();
console.log(data.boards);
```

## 🔍 Testes

### Testar Conexão
```javascript
const response = await fetch('/api/pinterest', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({ action: 'testConnection' })
});
const data = await response.json();
console.log('Conectado:', data.connected);
```

### Testar com Sandbox
Use o parâmetro `sandbox=true` para testar com o ambiente de sandbox:

```javascript
window.location.href = '/api/auth/pinterest/connect?sandbox=true';
```

## 🚨 Solução de Problemas

### Erros Comuns

1. **"400 Opa! Não foi possível encontrar esse aplicativo"**
   - **Causa**: Você está tentando usar credenciais personalizadas no modo sandbox
   - **Solução**: Use o modo sandbox sem configurar credenciais, ou use o modo de produção com credenciais reais

2. **"App not found"**
   - **Causa**: App ID incorreto ou aplicativo não encontrado
   - **Solução**: Verifique se o App ID está correto (para produção)

3. **"Redirect URI mismatch"**
   - **Causa**: Redirect URI não configurada corretamente
   - **Solução**: Verifique se a Redirect URI está exatamente igual no Pinterest e no .env

4. **"Invalid scope"**
   - **Causa**: Scopes não disponíveis ou não aprovados
   - **Solução**: Verifique os scopes solicitados

5. **"Token expired"**
   - **Causa**: Token expirou
   - **Solução**: O sistema deve renovar tokens automaticamente

### Debug

1. Verifique os logs do console do navegador
2. Use as ferramentas de desenvolvedores para inspecionar requisições
3. Verifique o status da conexão na página de configurações
4. Teste com o ambiente de sandbox primeiro

## 📝 Recomendações

### Para Desenvolvimento
- ✅ Comece sempre com o sandbox
- ✅ Teste todas as funcionalidades no sandbox
- ✅ Use as credenciais fixas do sandbox
- ✅ Não configure credenciais personalizadas para sandbox

### Para Produção
- ✅ Registre seu aplicação no Pinterest Developer Portal
- ✅ Siga todas as políticas do Pinterest
- ✅ Configure todos os redirects URIs corretamente
- ✅ Tenha termos de uso e política de privacidade

## 🔄 Atualização da API

O Pinterest atualiza sua API periodicamente. Fique atento:

1. [Pinterest API Documentation](https://developers.pinterest.com/docs/)
2. [Pinterest API Changelog](https://developers.pinterest.com/docs/changelog/)
3. [Pinterest Developer Blog](https://developers.pinterest.com/blog/)

## 🆘 Suporte

Se encontrar problemas:

1. Verifique este guia
2. Consulte a documentação oficial do Pinterest
3. Verifique os logs do sistema
4. Teste com o ambiente de sandbox primeiro
5. Para sandbox: verifique se está usando as credenciais fixas corretamente

---

**Nota Importante**: O sandbox do Pinterest usa credenciais fixas que não podem ser alteradas. 
Para testes, use sempre o modo sandbox sem configurar credenciais personalizadas. 
Para produção, registre seu próprio aplicativo no Pinterest Developer Portal.