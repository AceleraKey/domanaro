#!/bin/bash

echo "🚀 Instalando dependências do backend Domanaro Briefing API..."

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js não encontrado. Por favor, instale o Node.js primeiro:"
    echo "   https://nodejs.org/"
    exit 1
fi

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "❌ npm não encontrado. Por favor, instale o npm primeiro."
    exit 1
fi

echo "✅ Node.js e npm encontrados"

# Install dependencies
echo "📦 Instalando dependências..."
npm install

if [ $? -eq 0 ]; then
    echo "✅ Dependências instaladas com sucesso!"
    echo ""
    echo "🎯 Para iniciar o servidor:"
    echo "   npm start"
    echo ""
    echo "🔧 Para desenvolvimento (com auto-reload):"
    echo "   npm run dev"
    echo ""
    echo "📊 API estará disponível em: http://localhost:3000/api"
else
    echo "❌ Erro ao instalar dependências"
    exit 1
fi
