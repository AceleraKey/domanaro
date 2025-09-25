# 🚀 Deploy para Produção - Domanaro Briefing

## 📋 Checklist de Deploy

### 1. Preparação do Servidor

- [ ] Servidor com Node.js 14+ instalado
- [ ] Domínio configurado (ex: briefing.domanaro.com)
- [ ] Certificado SSL (HTTPS)
- [ ] Firewall configurado (porta 80, 443, 3000)

### 2. Configuração de Produção

#### Arquivo `backend/config.js`
```javascript
module.exports = {
    server: {
        port: process.env.PORT || 3000,
        host: '0.0.0.0' // Para aceitar conexões externas
    },
    
    api: {
        baseUrl: 'https://briefing.domanaro.com/api', // URL de produção
        cors: {
            origin: ['https://briefing.domanaro.com', 'https://domanaro.com'],
            methods: ['GET', 'POST', 'PUT', 'DELETE'],
            allowedHeaders: ['Content-Type', 'Authorization']
        }
    },
    
    environment: 'production'
};
```

#### Variáveis de Ambiente
```bash
# .env
NODE_ENV=production
PORT=3000
API_BASE_URL=https://briefing.domanaro.com/api
LOG_LEVEL=warn
```

### 3. Deploy com PM2 (Recomendado)

#### Instalar PM2
```bash
npm install -g pm2
```

#### Arquivo `ecosystem.config.js`
```javascript
module.exports = {
  apps: [{
    name: 'domanaro-briefing',
    script: './backend/server.js',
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
    time: true
  }]
};
```

#### Comandos PM2
```bash
# Iniciar aplicação
pm2 start ecosystem.config.js --env production

# Monitorar
pm2 monit

# Reiniciar
pm2 restart domanaro-briefing

# Parar
pm2 stop domanaro-briefing

# Salvar configuração
pm2 save
pm2 startup
```

### 4. Nginx (Proxy Reverso)

#### Configuração `/etc/nginx/sites-available/briefing.domanaro.com`
```nginx
server {
    listen 80;
    server_name briefing.domanaro.com;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name briefing.domanaro.com;

    ssl_certificate /path/to/certificate.crt;
    ssl_certificate_key /path/to/private.key;

    # Frontend (arquivos estáticos)
    location / {
        root /var/www/briefing;
        index domanaronew.html;
        try_files $uri $uri/ =404;
    }

    # API Backend
    location /api/ {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
    }

    # Logs
    access_log /var/log/nginx/briefing_access.log;
    error_log /var/log/nginx/briefing_error.log;
}
```

### 5. Backup e Monitoramento

#### Backup Automático do Banco
```bash
#!/bin/bash
# backup.sh
DATE=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="/backups/briefing"
DB_PATH="/var/www/briefing/backend/briefings.db"

mkdir -p $BACKUP_DIR
cp $DB_PATH $BACKUP_DIR/briefings_$DATE.db

# Manter apenas últimos 30 backups
find $BACKUP_DIR -name "briefings_*.db" -mtime +30 -delete
```

#### Cron Job
```bash
# Adicionar ao crontab
0 2 * * * /path/to/backup.sh
```

### 6. Atualização do Frontend

#### Alterar URL da API no HTML
```javascript
// No arquivo domanaronew.html, linha ~596
this.apiBaseUrl = 'https://briefing.domanaro.com/api';
```

### 7. Testes Pós-Deploy

- [ ] Acessar https://briefing.domanaro.com
- [ ] Testar criação de briefing
- [ ] Testar recuperação por código
- [ ] Testar geração de PDF
- [ ] Verificar logs de erro
- [ ] Testar em diferentes dispositivos

### 8. Monitoramento

#### Health Check
```bash
curl https://briefing.domanaro.com/api/health
```

#### Logs
```bash
# PM2 logs
pm2 logs domanaro-briefing

# Nginx logs
tail -f /var/log/nginx/briefing_access.log
tail -f /var/log/nginx/briefing_error.log
```

### 9. Manutenção

#### Atualizações
```bash
# Parar aplicação
pm2 stop domanaro-briefing

# Fazer backup
./backup.sh

# Atualizar código
git pull origin main

# Instalar dependências
cd backend && npm install

# Reiniciar
pm2 restart domanaro-briefing
```

#### Limpeza de Dados
```sql
-- Remover briefings antigos (opcional)
DELETE FROM briefings WHERE updated_at < datetime('now', '-1 year');
DELETE FROM sessions WHERE last_activity < datetime('now', '-30 days');
```

## 🔒 Segurança

### Firewall
```bash
# UFW (Ubuntu)
ufw allow 22    # SSH
ufw allow 80    # HTTP
ufw allow 443   # HTTPS
ufw enable
```

### SSL/TLS
- Use Let's Encrypt para certificados gratuitos
- Configure HSTS headers
- Force HTTPS redirect

### Backup
- Backup diário do banco de dados
- Backup semanal dos arquivos
- Teste de restauração mensal

## 📊 Métricas

### Monitoramento Básico
- CPU e memória do servidor
- Uso de disco
- Logs de erro
- Tempo de resposta da API

### Métricas de Negócio
- Número de briefings criados
- Taxa de conclusão
- Dispositivos mais utilizados
- Horários de pico

---

**Sistema pronto para produção!** 🚀
