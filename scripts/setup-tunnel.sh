#!/bin/bash

# Script para configurar tunneling para desenvolvimento com Pinterest OAuth
# Este script ajuda a expor seu servidor local para internet usando ngrok

echo "🚀 Configurando tunneling para desenvolvimento com Pinterest OAuth"
echo "============================================================"

# Verificar se o ngrok está instalado
if ! command -v ngrok &> /dev/null; then
    echo "❌ ngrok não está instalado. Instale com:"
    echo "   # Para macOS: brew install ngrok/ngrok/ngrok"
    echo "   # Para Linux/Windows: https://ngrok.com/download"
    exit 1
fi

# Verificar se o servidor Next.js está rodando
echo "📋 Verificando se o servidor Next.js está rodando na porta 3000..."
if curl -s http://localhost:3000 > /dev/null 2>&1; then
    echo "✅ Servidor Next.js está rodando"
else
    echo "❌ Servidor Next.js não está rodando na porta 3000"
    echo "   Inicie o servidor com: npm run dev"
    exit 1
fi

# Iniciar ngrok
echo "🌐 Iniciando ngrok para expor a porta 3000..."
ngrok http 3000

echo "✅ Tunneling configurado!"
echo ""
echo "📝 Próximos passos:"
echo "1. Copie a URL HTTPS fornecida pelo ngrok"
echo "2. Atualize o arquivo .env com:"
echo "   PINTEREST_REDIRECT_URI_DEV=https://sua-url-ngrok/api/auth/pinterest/callback"
echo "   NEXT_PUBLIC_APP_URL=https://sua-url-ngrok"
echo "3. Reinicie o servidor Next.js"
echo "4. No Pinterest Developer Portal, adicione a URL ngrok como redirect URI"
echo ""
echo "⚠️  Importante: Use apenas para desenvolvimento. Não para produção!"