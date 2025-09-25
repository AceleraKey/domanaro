# 🚀 Como Deployar em Produção - Guia Prático

## ⚡ Deploy Rápido (3 Opções)

### **Opção 1: Deploy Local com PM2** ⭐ (Recomendado para começar)

```bash
# 1. Instalar PM2 (se não tiver)
npm install -g pm2

# 2. Parar servidor atual
pkill -f "node.*server"

# 3. Iniciar com PM2
pm2 start ecosystem.config.js --env production

# 4. Verificar status
pm2 status

# 5. Ver logs
pm2 logs domanaro-briefing
```

**✅ Resultado**: Sistema rodando com PM2, auto-restart, logs organizados

---

### **Opção 2: Deploy em Servidor VPS**

**Requisitos:**
- Servidor Linux (Ubuntu 20.04+)
- 1GB RAM, 10GB disco
- Acesso SSH

**Passos:**
```bash
# 1. Conectar no servidor
ssh usuario@SEU_IP

# 2. Instalar dependências
sudo apt update
sudo apt install -y nodejs npm nginx

# 3. Instalar PM2
sudo npm install -g pm2

# 4. Upload dos arquivos (do seu computador)
scp -r . usuario@SEU_IP:/var/www/domanaro-briefing/

# 5. No servidor, instalar dependências
cd /var/www/domanaro-briefing/backend
npm install

# 6. Configurar Nginx
sudo nano /etc/nginx/sites-available/domanaro-briefing
```

**Configuração Nginx:**
```nginx
server {
    listen 80;
    server_name SEU_IP_OU_DOMINIO;
    
    location / {
        root /var/www/domanaro-briefing/BRIEFING\ -\ Domanaro;
        index domanaronew.html;
        try_files $uri $uri/ =404;
    }
    
    location /api/ {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

```bash
# 7. Ativar site
sudo ln -s /etc/nginx/sites-available/domanaro-briefing /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx

# 8. Iniciar aplicação
cd /var/www/domanaro-briefing
pm2 start ecosystem.config.js --env production
pm2 save
pm2 startup
```

**✅ Resultado**: Sistema rodando em http://SEU_IP

---

### **Opção 3: Deploy com Docker**

```bash
# 1. Criar Dockerfile
cat > Dockerfile << 'EOF'
FROM node:18-alpine
WORKDIR /app
COPY backend/package*.json ./
RUN npm install
COPY backend/ ./
COPY "BRIEFING - Domanaro/" ./frontend/
EXPOSE 3000
CMD ["node", "test-server.js"]
EOF

# 2. Criar docker-compose.yml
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

# 3. Construir e executar
docker build -t domanaro-briefing .
docker-compose up -d
```

**✅ Resultado**: Sistema rodando em container Docker

---

## 🔧 Configuração para Produção

### **1. Atualizar Frontend para Produção**

Edite o arquivo `BRIEFING - Domanaro/domanaronew.html`:

```javascript
// Linha ~596, alterar de:
this.apiBaseUrl = 'http://localhost:3001/api';

// Para:
this.apiBaseUrl = 'https://SEU_DOMINIO.com/api';
```

### **2. Configurar Variáveis de Ambiente**

Crie arquivo `.env`:
```bash
NODE_ENV=production
PORT=3000
API_BASE_URL=https://SEU_DOMINIO.com/api
```

### **3. Configurar SSL/HTTPS**

```bash
# Instalar Certbot
sudo apt install certbot python3-certbot-nginx

# Obter certificado SSL
sudo certbot --nginx -d SEU_DOMINIO.com

# Renovação automática
sudo crontab -e
# Adicionar: 0 12 * * * /usr/bin/certbot renew --quiet
```

---

## 📊 Monitoramento e Manutenção

### **Comandos Úteis**

```bash
# Ver status da aplicação
pm2 status

# Ver logs em tempo real
pm2 logs domanaro-briefing

# Reiniciar aplicação
pm2 restart domanaro-briefing

# Parar aplicação
pm2 stop domanaro-briefing

# Monitorar recursos
pm2 monit

# Verificar Nginx
sudo systemctl status nginx
sudo nginx -t
```

### **Backup Automático**

Crie script `backup.sh`:
```bash
#!/bin/bash
DATE=$(date +%Y%m%d_%H%M%S)
cp /var/www/domanaro-briefing/backend/briefings.db /backup/briefings_$DATE.db
find /backup -name "*.db" -mtime +30 -delete
```

```bash
# Tornar executável
chmod +x backup.sh

# Agendar backup diário
crontab -e
# Adicionar: 0 2 * * * /caminho/para/backup.sh
```

---

## 🚨 Solução de Problemas

### **Problema: Aplicação não inicia**
```bash
# Verificar logs
pm2 logs domanaro-briefing

# Verificar porta
sudo netstat -tlnp | grep :3000

# Verificar dependências
cd backend && npm install
```

### **Problema: Nginx não funciona**
```bash
# Testar configuração
sudo nginx -t

# Ver logs de erro
sudo tail -f /var/log/nginx/error.log

# Reiniciar
sudo systemctl restart nginx
```

### **Problema: Banco de dados**
```bash
# Verificar arquivo
ls -la /var/www/domanaro-briefing/backend/briefings.db

# Verificar permissões
sudo chown -R www-data:www-data /var/www/domanaro-briefing/
```

---

## 🎯 Checklist de Deploy

### **Antes do Deploy**
- [ ] Código testado localmente
- [ ] Backup do banco atual (se houver)
- [ ] Servidor preparado
- [ ] Domínio configurado (se necessário)

### **Durante o Deploy**
- [ ] Dependências instaladas
- [ ] Aplicação iniciada com PM2
- [ ] Nginx configurado
- [ ] Teste de funcionamento

### **Após o Deploy**
- [ ] SSL/HTTPS configurado
- [ ] Backup automático configurado
- [ ] Monitoramento ativo
- [ ] Teste completo realizado

---

## 📞 Comandos de Emergência

```bash
# Parar tudo
pm2 stop all
sudo systemctl stop nginx

# Iniciar tudo
pm2 start all
sudo systemctl start nginx

# Verificar status geral
pm2 status
sudo systemctl status nginx
curl http://localhost:3000/api/health
```

---

## 🌐 Exemplo Completo de Deploy

### **Servidor: DigitalOcean/AWS/Linode**
### **Domínio: briefing.domanaro.com**

```bash
# 1. Conectar no servidor
ssh root@SEU_IP

# 2. Preparar servidor
apt update && apt upgrade -y
apt install -y nodejs npm nginx

# 3. Instalar PM2
npm install -g pm2

# 4. Criar usuário
useradd -m domanaro
usermod -aG sudo domanaro

# 5. Upload arquivos (do seu computador)
scp -r . domanaro@SEU_IP:/home/domanaro/briefing/

# 6. No servidor
cd /home/domanaro/briefing/backend
npm install

# 7. Configurar Nginx
sudo nano /etc/nginx/sites-available/briefing.domanaro.com
# (usar configuração acima)

# 8. Ativar site
sudo ln -s /etc/nginx/sites-available/briefing.domanaro.com /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx

# 9. Iniciar aplicação
cd /home/domanaro/briefing
pm2 start ecosystem.config.js --env production
pm2 save
pm2 startup

# 10. Configurar SSL
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d briefing.domanaro.com
```

**✅ Resultado Final**: https://briefing.domanaro.com

---

## 🎉 Pronto!

Seu sistema estará rodando em produção com:
- ✅ Auto-restart em caso de falha
- ✅ Logs organizados
- ✅ SSL/HTTPS
- ✅ Backup automático
- ✅ Monitoramento

**Para mais detalhes, consulte `DEPLOY.md` e `GUIA_DEPLOY_RAPIDO.md`**
