# Guia de Configuração da API do Pinterest

Este guia explica como configurar a integração com a API do Pinterest para o PsicoPins.

## 📋 Pré-requisitos

- Conta no Pinterest Developer Portal
- Aplicação registrada no Pinterest
- Conhecimento básico de OAuth 2.0

## 🔧 Configuração

### 1. Criar Aplicação no Pinterest Developer Portal

1. Acesse [Pinterest Developers](https://developers.pinterest.com/)
2. Faça login com sua conta do Pinterest
3. Clique em "Create App"
4. Preencha as informações:
   - **App Name**: PsicoPins Dashboard
   - **App Description**: Dashboard para automação de pins de afiliados
   - **Website URL**: http://localhost:3000 (para desenvolvimento)
   - **Privacy Policy URL**: https://seusite.com/privacy
   - **Terms of Service URL**: https://seusite.com/terms

### 2. Configurar OAuth 2.0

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

### 3. Configurar Variáveis de Ambiente

Copie o arquivo `.env.example` para `.env` e configure:

```bash
cp .env.example .env
```

Edite o arquivo `.env`:

```env
# Configurações do Pinterest API
PINTEREST_APP_ID=seu_app_id_aqui
PINTEREST_APP_SECRET=seu_app_secret_aqui
PINTEREST_REDIRECT_URI=http://localhost:3000/api/auth/pinterest/callback

# Outras configurações...
NEXTAUTH_URL=http://localhost:3000
NEXTAUTH_SECRET=sua_chave_secreta_aqui
DATABASE_URL="file:./dev.db"
NEXT_PUBLIC_APP_URL=http://localhost:3000
NODE_ENV=development
```

## 🚀 Ambiente de Sandbox vs Produção

### Sandbox (Ambiente de Teste)

**Vantagens:**
- Não requer aprovação do Pinterest
- Ideal para desenvolvimento e testes
- Dados de teste limitados
- Sem impacto em contas reais

**Limitações:**
- Apenas 10 quadros e 50 pins
- Não pode publicar pins públicos
- Dados resetados periodicamente

### Produção (Ambiente Real)

**Requisitos:**
- Aplicação precisa ser aprovada pelo Pinterest
- Deve seguir todas as políticas do Pinterest
- Precisa de termos de uso e política de privacidade

**Vantagens:**
- Acesso total à API
- Pode publicar pins públicos
- Sem limites de teste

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

1. **"App not found"**
   - Verifique se o App ID está correto
   - Confirme se o aplicativo está ativo no Pinterest

2. **"Redirect URI mismatch"**
   - Verifique se a Redirect URI está exatamente igual no Pinterest e no .env
   - Inclua http/https e a barra final se necessário

3. **"Invalid scope"**
   - Verifique se os scopes solicitados estão disponíveis
   - Alguns scopes requerem aprovação especial

4. **"Token expired"**
   - O sistema deve renovar tokens automaticamente
   - Verifique se o refresh token está configurado

### Debug

1. Verifique os logs do console do navegador
2. Use as ferramentas de desenvolvedor para inspecionar requisições
3. Verifique o status da conexão na página de configurações
4. Teste com o ambiente de sandbox primeiro

## 📝 Notas Importantes

- **Segurança**: Nunca exponha seu App Secret no código do cliente
- **Rate Limits**: Respeite os limites da API do Pinterest
- **Políticas**: Siga todas as políticas de uso da API do Pinterest
- **Tokens**: Armazene tokens de forma segura e renovar quando necessário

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
4. Teste com o ambiente de sandbox

---

**Nota**: Esta implementação suporta tanto ambiente de Sandbox quanto de Produção. Recomendamos começar com Sandbox para desenvolvimento e testes.