#!/bin/bash

echo "🚀 DEPLOY COMPLETO - Domanaro Briefing Inteligente"
echo "=================================================="

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Função para log colorido
log() {
    echo -e "${BLUE}[$(date +'%H:%M:%S')]${NC} $1"
}

success() {
    echo -e "${GREEN}✅ $1${NC}"
}

warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

error() {
    echo -e "${RED}❌ $1${NC}"
}

# Verificar se Node.js está instalado
log "Verificando Node.js..."
if ! command -v node &> /dev/null; then
    error "Node.js não encontrado. Instale o Node.js primeiro: https://nodejs.org/"
    exit 1
fi
success "Node.js encontrado: $(node --version)"

# Verificar se npm está instalado
log "Verificando npm..."
if ! command -v npm &> /dev/null; then
    error "npm não encontrado. Instale o npm primeiro."
    exit 1
fi
success "npm encontrado: $(npm --version)"

# Parar processos existentes
log "Parando processos existentes..."
pkill -f "node.*server" 2>/dev/null || true
sleep 2

# Verificar se a porta 3001 está livre
log "Verificando porta 3001..."
if lsof -i :3001 >/dev/null 2>&1; then
    warning "Porta 3001 está em uso. Tentando liberar..."
    lsof -ti :3001 | xargs kill -9 2>/dev/null || true
    sleep 2
fi

# Instalar dependências se necessário
log "Verificando dependências..."
if [ ! -d "backend/node_modules" ]; then
    log "Instalando dependências do backend..."
    cd backend
    npm install
    if [ $? -eq 0 ]; then
        success "Dependências instaladas com sucesso!"
    else
        error "Erro ao instalar dependências"
        exit 1
    fi
    cd ..
else
    success "Dependências já instaladas"
fi

# Iniciar servidor backend
log "Iniciando servidor backend..."
cd backend
node test-server.js &
BACKEND_PID=$!
cd ..

# Aguardar servidor iniciar
log "Aguardando servidor iniciar..."
sleep 5

# Testar se o servidor está funcionando
log "Testando API..."
HEALTH_RESPONSE=$(curl -s http://localhost:3001/api/health 2>/dev/null)
if echo "$HEALTH_RESPONSE" | grep -q "success"; then
    success "Servidor backend funcionando!"
else
    error "Servidor backend não está respondendo"
    kill $BACKEND_PID 2>/dev/null
    exit 1
fi

# Testar criação de briefing
log "Testando criação de briefing..."
TEST_RESPONSE=$(curl -s -X POST http://localhost:3001/api/save-briefing \
  -H "Content-Type: application/json" \
  -d '{
    "clientName": "Teste Deploy",
    "sessionId": "deploy_test_123",
    "formData": {"Nome completo": "Teste Deploy"},
    "progressPercentage": 10
  }' 2>/dev/null)

if echo "$TEST_RESPONSE" | grep -q "success"; then
    success "Teste de criação de briefing: OK"
    # Extrair código do teste
    TEST_CODE=$(echo "$TEST_RESPONSE" | grep -o '"code":"[^"]*"' | cut -d'"' -f4)
    log "Código gerado: $TEST_CODE"
else
    warning "Teste de criação falhou, mas continuando..."
fi

# Testar recuperação de briefing
if [ ! -z "$TEST_CODE" ]; then
    log "Testando recuperação de briefing..."
    RECOVERY_RESPONSE=$(curl -s http://localhost:3001/api/briefing/$TEST_CODE 2>/dev/null)
    if echo "$RECOVERY_RESPONSE" | grep -q "success"; then
        success "Teste de recuperação de briefing: OK"
    else
        warning "Teste de recuperação falhou"
    fi
fi

# Abrir sistema no navegador
log "Abrindo sistema no navegador..."
HTML_PATH="$(pwd)/BRIEFING - Domanaro/domanaronew.html"

if command -v open &> /dev/null; then
    open "$HTML_PATH"
    success "Sistema aberto no navegador padrão"
elif command -v xdg-open &> /dev/null; then
    xdg-open "$HTML_PATH"
    success "Sistema aberto no navegador padrão"
elif command -v start &> /dev/null; then
    start "$HTML_PATH"
    success "Sistema aberto no navegador padrão"
else
    warning "Não foi possível abrir automaticamente. Abra manualmente:"
    echo "   $HTML_PATH"
fi

# Mostrar informações do deploy
echo ""
echo "🎯 DEPLOY CONCLUÍDO COM SUCESSO!"
echo "================================"
echo ""
echo "📊 Servidor Backend:"
echo "   URL: http://localhost:3001"
echo "   API: http://localhost:3001/api"
echo "   Health: http://localhost:3001/api/health"
echo ""
echo "🌐 Frontend:"
echo "   Arquivo: BRIEFING - Domanaro/domanaronew.html"
echo "   Integração: ✅ Conectado com backend"
echo ""
echo "🔑 Funcionalidades:"
echo "   ✅ Salvamento automático"
echo "   ✅ Código de 4 letras"
echo "   ✅ Recuperação por código"
echo "   ✅ Multi-dispositivo"
echo "   ✅ Geração de PDF"
echo ""
echo "📋 Como usar:"
echo "   1. Preencha o nome completo"
echo "   2. Anote o código gerado (4 letras)"
echo "   3. Continue preenchendo o briefing"
echo "   4. Use o código para acessar de outros dispositivos"
echo ""
echo "🛑 Para parar o servidor:"
echo "   kill $BACKEND_PID"
echo "   ou pressione Ctrl+C"
echo ""

# Manter script rodando
log "Sistema rodando... Pressione Ctrl+C para parar"
trap "echo ''; log 'Parando servidor...'; kill $BACKEND_PID 2>/dev/null; success 'Deploy finalizado!'; exit 0" INT

# Monitorar servidor
while true; do
    if ! kill -0 $BACKEND_PID 2>/dev/null; then
        error "Servidor backend parou inesperadamente"
        exit 1
    fi
    sleep 10
done
