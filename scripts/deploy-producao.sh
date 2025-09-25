#!/bin/bash

echo "🚀 DEPLOY PARA PRODUÇÃO - Domanaro Briefing"
echo "============================================="

# Cores
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

log() { echo -e "${BLUE}[$(date +'%H:%M:%S')]${NC} $1"; }
success() { echo -e "${GREEN}✅ $1${NC}"; }
warning() { echo -e "${YELLOW}⚠️  $1${NC}"; }
error() { echo -e "${RED}❌ $1${NC}"; }

# Verificar se estamos no diretório correto
if [ ! -f "BRIEFING - Domanaro/domanaronew.html" ]; then
    error "Execute este script na pasta raiz do projeto"
    exit 1
fi

echo ""
echo "📋 OPÇÕES DE DEPLOY:"
echo "1. Deploy Local (para testes)"
echo "2. Deploy em Servidor VPS/Cloud"
echo "3. Deploy com Docker"
echo "4. Deploy com PM2 (Recomendado)"
echo ""

read -p "Escolha uma opção (1-4): " opcao

case $opcao in
    1)
        log "Iniciando deploy local..."
        ./deploy-completo.sh
        ;;
    2)
        deploy_servidor
        ;;
    3)
        deploy_docker
        ;;
    4)
        deploy_pm2
        ;;
    *)
        error "Opção inválida"
        exit 1
        ;;
esac

deploy_servidor() {
    echo ""
    log "🌐 DEPLOY EM SERVIDOR VPS/CLOUD"
    echo "================================"
    
    read -p "Digite o IP ou domínio do servidor: " SERVER_HOST
    read -p "Digite o usuário SSH (ex: root, ubuntu): " SSH_USER
    read -p "Digite a porta SSH (padrão 22): " SSH_PORT
    SSH_PORT=${SSH_PORT:-22}
    
    echo ""
    log "📦 Preparando arquivos para upload..."
    
    # Criar arquivo de configuração para produção
    cat > backend/config-prod.js << EOF
module.exports = {
    server: {
        port: process.env.PORT || 3000,
        host: '0.0.0.0'
    },
    
    api: {
        baseUrl: 'https://${SERVER_HOST}/api',
        cors: {
            origin: ['https://${SERVER_HOST}', 'https://domanaro.com'],
            methods: ['GET', 'POST', 'PUT', 'DELETE'],
            allowedHeaders: ['Content-Type', 'Authorization']
        }
    },
    
    environment: 'production'
};
EOF

    # Atualizar frontend para usar URL de produção
    sed -i.bak "s|http://localhost:3001/api|https://${SERVER_HOST}/api|g" "BRIEFING - Domanaro/domanaronew.html"
    
    echo ""
    log "📤 Fazendo upload para o servidor..."
    
    # Criar script de instalação no servidor
    cat > install-server.sh << EOF
#!/bin/bash
echo "🚀 Instalando Domanaro Briefing no servidor..."

# Atualizar sistema
apt update && apt upgrade -y

# Instalar Node.js
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
apt-get install -y nodejs

# Instalar PM2
npm install -g pm2

# Instalar Nginx
apt install -y nginx

# Criar usuário para a aplicação
useradd -m -s /bin/bash domanaro
usermod -aG sudo domanaro

# Criar diretório da aplicação
mkdir -p /var/www/domanaro-briefing
chown domanaro:domanaro /var/www/domanaro-briefing

echo "✅ Servidor preparado!"
EOF

    # Upload dos arquivos
    scp -P $SSH_PORT -r . $SSH_USER@$SERVER_HOST:/tmp/domanaro-briefing/
    scp -P $SSH_PORT install-server.sh $SSH_USER@$SERVER_HOST:/tmp/
    
    echo ""
    log "🔧 Configurando servidor..."
    
    # Executar instalação no servidor
    ssh -p $SSH_PORT $SSH_USER@$SERVER_HOST "chmod +x /tmp/install-server.sh && /tmp/install-server.sh"
    
    # Mover arquivos para local final
    ssh -p $SSH_PORT $SSH_USER@$SERVER_HOST "mv /tmp/domanaro-briefing/* /var/www/domanaro-briefing/ && chown -R domanaro:domanaro /var/www/domanaro-briefing"
    
    # Instalar dependências
    ssh -p $SSH_PORT $SSH_USER@$SERVER_HOST "cd /var/www/domanaro-briefing/backend && npm install"
    
    # Configurar Nginx
    ssh -p $SSH_PORT $SSH_USER@$SERVER_HOST "cat > /etc/nginx/sites-available/domanaro-briefing << 'NGINX_EOF'
server {
    listen 80;
    server_name ${SERVER_HOST};
    
    location / {
        root /var/www/domanaro-briefing/BRIEFING\ -\ Domanaro;
        index domanaronew.html;
        try_files \$uri \$uri/ =404;
    }
    
    location /api/ {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
        proxy_cache_bypass \$http_upgrade;
    }
}
NGINX_EOF"

    # Ativar site
    ssh -p $SSH_PORT $SSH_USER@$SERVER_HOST "ln -sf /etc/nginx/sites-available/domanaro-briefing /etc/nginx/sites-enabled/ && nginx -t && systemctl reload nginx"
    
    # Configurar PM2
    ssh -p $SSH_PORT $SSH_USER@$SERVER_HOST "cd /var/www/domanaro-briefing/backend && pm2 start test-server.js --name domanaro-briefing && pm2 save && pm2 startup"
    
    success "Deploy concluído! Acesse: http://${SERVER_HOST}"
    
    # Restaurar arquivo original
    mv "BRIEFING - Domanaro/domanaronew.html.bak" "BRIEFING - Domanaro/domanaronew.html" 2>/dev/null || true
}

deploy_docker() {
    echo ""
    log "🐳 DEPLOY COM DOCKER"
    echo "===================="
    
    # Criar Dockerfile
    cat > Dockerfile << 'EOF'
FROM node:18-alpine

WORKDIR /app

# Copiar package.json e instalar dependências
COPY backend/package*.json ./
RUN npm install

# Copiar código da aplicação
COPY backend/ ./
COPY "BRIEFING - Domanaro/" ./frontend/

# Expor porta
EXPOSE 3000

# Comando para iniciar
CMD ["node", "test-server.js"]
EOF

    # Criar docker-compose.yml
    cat > docker-compose.yml << 'EOF'
version: '3.8'

services:
  domanaro-briefing:
    build: .
    ports:
      - "3000:3000"
    volumes:
      - ./data:/app/data
    environment:
      - NODE_ENV=production
    restart: unless-stopped
EOF

    # Criar nginx.conf para Docker
    cat > nginx.conf << 'EOF'
events {
    worker_connections 1024;
}

http {
    upstream backend {
        server domanaro-briefing:3000;
    }

    server {
        listen 80;
        server_name localhost;

        location / {
            root /usr/share/nginx/html;
            index domanaronew.html;
            try_files $uri $uri/ =404;
        }

        location /api/ {
            proxy_pass http://backend;
            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            proxy_set_header X-Forwarded-Proto $scheme;
        }
    }
}
EOF

    log "🐳 Construindo imagem Docker..."
    docker build -t domanaro-briefing .
    
    log "🚀 Iniciando container..."
    docker-compose up -d
    
    success "Deploy Docker concluído! Acesse: http://localhost:3000"
}

deploy_pm2() {
    echo ""
    log "⚡ DEPLOY COM PM2"
    echo "================="
    
    # Instalar PM2 se não estiver instalado
    if ! command -v pm2 &> /dev/null; then
        log "Instalando PM2..."
        npm install -g pm2
    fi
    
    # Criar arquivo de configuração PM2
    cat > ecosystem.config.js << 'EOF'
module.exports = {
  apps: [{
    name: 'domanaro-briefing',
    script: './backend/test-server.js',
    instances: 'max',
    exec_mode: 'cluster',
    env: {
      NODE_ENV: 'development',
      PORT: 3000
    },
    env_production: {
      NODE_ENV: 'production',
      PORT: 3000
    },
    error_file: './logs/err.log',
    out_file: './logs/out.log',
    log_file: './logs/combined.log',
    time: true,
    autorestart: true,
    watch: false,
    max_memory_restart: '1G'
  }]
};
EOF

    # Criar diretório de logs
    mkdir -p logs
    
    # Parar processos existentes
    pm2 stop domanaro-briefing 2>/dev/null || true
    pm2 delete domanaro-briefing 2>/dev/null || true
    
    # Iniciar com PM2
    log "🚀 Iniciando aplicação com PM2..."
    pm2 start ecosystem.config.js --env production
    
    # Salvar configuração
    pm2 save
    
    # Configurar startup
    pm2 startup
    
    success "Deploy PM2 concluído!"
    echo ""
    echo "📊 Comandos úteis:"
    echo "  pm2 status          - Ver status"
    echo "  pm2 logs            - Ver logs"
    echo "  pm2 restart all     - Reiniciar"
    echo "  pm2 stop all        - Parar"
    echo "  pm2 monit           - Monitor"
}

echo ""
success "Deploy concluído com sucesso!"
echo ""
echo "📋 Próximos passos:"
echo "1. Configurar domínio (se necessário)"
echo "2. Configurar SSL/HTTPS"
echo "3. Configurar backup automático"
echo "4. Monitorar logs e performance"
echo ""
echo "📚 Documentação completa em: DEPLOY.md"
