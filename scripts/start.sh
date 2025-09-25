#!/bin/bash

echo "🏗️ Iniciando Sistema Domanaro Briefing Inteligente"
echo "=================================================="

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js não encontrado. Por favor, instale o Node.js primeiro:"
    echo "   https://nodejs.org/"
    exit 1
fi

# Check if backend dependencies are installed
if [ ! -d "backend/node_modules" ]; then
    echo "📦 Instalando dependências do backend..."
    cd backend
    npm install
    cd ..
fi

# Start the backend server
echo "🚀 Iniciando servidor backend..."
cd backend
npm start &
BACKEND_PID=$!

# Wait a moment for the server to start
sleep 3

# Check if server is running
if curl -s http://localhost:3000/api/health > /dev/null; then
    echo "✅ Servidor backend iniciado com sucesso!"
    echo "📊 API disponível em: http://localhost:3000/api"
    echo ""
    echo "🌐 Abrindo sistema no navegador..."
    
    # Get the absolute path to the HTML file
    HTML_PATH="$(pwd)/../BRIEFING - Domanaro/domanaronew.html"
    
    # Open in default browser (works on macOS, Linux, and Windows)
    if command -v open &> /dev/null; then
        open "$HTML_PATH"
    elif command -v xdg-open &> /dev/null; then
        xdg-open "$HTML_PATH"
    elif command -v start &> /dev/null; then
        start "$HTML_PATH"
    else
        echo "📄 Abra manualmente o arquivo: $HTML_PATH"
    fi
    
    echo ""
    echo "🎯 Sistema pronto para uso!"
    echo "💡 Para parar o servidor, pressione Ctrl+C"
    echo ""
    
    # Wait for user to stop
    wait $BACKEND_PID
else
    echo "❌ Erro ao iniciar o servidor backend"
    kill $BACKEND_PID 2>/dev/null
    exit 1
fi
