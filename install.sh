#!/bin/bash

echo "🚀 INSTALAÇÃO - Domanaro Briefing"
echo "=================================="

# Cores
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log() { echo -e "${BLUE}[$(date +'%H:%M:%S')]${NC} $1"; }
success() { echo -e "${GREEN}✅ $1${NC}"; }
warning() { echo -e "${YELLOW}⚠️  $1${NC}"; }

# Verificar Node.js
if ! command -v node &> /dev/null; then
    warning "Node.js não encontrado. Instalando..."
    curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
    sudo apt-get install -y nodejs
fi

success "Node.js $(node --version) encontrado"

# Verificar npm
if ! command -v npm &> /dev/null; then
    error "npm não encontrado"
    exit 1
fi

success "npm $(npm --version) encontrado"

# Instalar dependências do backend
log "Instalando dependências do backend..."
cd src/backend
npm install
cd ../..

success "Dependências instaladas"

# Criar diretórios necessários
log "Criando estrutura de diretórios..."
mkdir -p logs backup data

# Tornar scripts executáveis
chmod +x scripts/*.sh 2>/dev/null || true

success "Estrutura criada"

# Testar instalação
log "Testando instalação..."
if [ -f "src/backend/test-server.js" ]; then
    success "Arquivos encontrados"
else
    warning "Arquivo test-server.js não encontrado"
fi

echo ""
echo "🎯 INSTALAÇÃO CONCLUÍDA!"
echo "========================"
echo ""
echo "📋 Comandos disponíveis:"
echo "  npm start          - Iniciar servidor"
echo "  npm run dev        - Modo desenvolvimento"
echo "  npm run pm2:start  - Iniciar com PM2"
echo "  npm test           - Testar API"
echo ""
echo "🌐 Para iniciar:"
echo "  npm start"
echo ""
echo "📊 Acesse:"
echo "  Frontend: http://localhost:3000"
echo "  API: http://localhost:3000/api"
echo ""
success "Sistema pronto para uso!"
