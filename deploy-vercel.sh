#!/bin/bash

echo "🚀 DEPLOY NO VERCEL - Domanaro Briefing"
echo "========================================"

# Cores
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log() { echo -e "${BLUE}[$(date +'%H:%M:%S')]${NC} $1"; }
success() { echo -e "${GREEN}✅ $1${NC}"; }
warning() { echo -e "${YELLOW}⚠️  $1${NC}"; }

# Verificar se Vercel CLI está instalado
if ! command -v vercel &> /dev/null; then
    log "Instalando Vercel CLI..."
    npm install -g vercel
fi

success "Vercel CLI encontrado"

# Verificar se estamos no diretório correto
if [ ! -f "vercel.json" ]; then
    error "Execute este script na pasta raiz do projeto"
    exit 1
fi

# Fazer commit das mudanças
log "Fazendo commit das mudanças..."
git add .
git commit -m "🚀 Deploy para Vercel

- Configuração vercel.json
- Frontend atualizado para rota relativa
- Pronto para deploy automático" || true

# Push para GitHub
log "Enviando para GitHub..."
git push origin main

success "Código enviado para GitHub"

echo ""
echo "🎯 PRÓXIMOS PASSOS:"
echo "==================="
echo ""
echo "1. Acesse: https://vercel.com"
echo "2. Faça login com sua conta GitHub"
echo "3. Clique em 'New Project'"
echo "4. Selecione o repositório 'AceleraKey/domanaro'"
echo "5. Clique em 'Deploy'"
echo ""
echo "✅ O Vercel detectará automaticamente:"
echo "   - vercel.json (configuração)"
echo "   - Rotas da API (/api/*)"
echo "   - Frontend estático"
echo ""
echo "🌐 Após o deploy, você terá:"
echo "   - URL pública automática"
echo "   - SSL gratuito"
echo "   - Deploy automático a cada push"
echo ""
echo "📊 URLs do sistema:"
echo "   - Frontend: https://domanaro-xxx.vercel.app"
echo "   - API: https://domanaro-xxx.vercel.app/api"
echo "   - Health: https://domanaro-xxx.vercel.app/api/health"
echo ""
success "Pronto para deploy no Vercel!"
