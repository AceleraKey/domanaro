# 🚀 Guia Rápido de Deploy para Produção

## ⚡ Deploy em 3 Passos

### 1. **Deploy Local (Teste)**
```bash
./deploy-completo.sh
```
✅ **Resultado**: Sistema funcionando em http://localhost:3001

---

### 2. **Deploy em Produção**
```bash
./deploy-producao.sh
```
Escolha uma opção:
- **Opção 1**: Deploy Local (para testes)
- **Opção 2**: Deploy em Servidor VPS/Cloud
- **Opção 3**: Deploy com Docker
- **Opção 4**: Deploy com PM2 (Recomendado)

---

### 3. **Configurar Domínio e SSL**
- Comprar domínio (ex: briefing.domanaro.com)
- Configurar DNS apontando para o servidor
- Instalar certificado SSL (Let's Encrypt)

---

## 🌐 Opções de Deploy

### **Opção A: Servidor VPS/Cloud (Recomendado)**

**Requisitos:**
- Servidor Linux (Ubuntu 20.04+)
- 1GB RAM mínimo
- 10GB disco
- Node.js 18+

**Passos:**
1. Execute: `./deploy-producao.sh`
2. Escolha opção 2
3. Digite IP/domínio do servidor
4. Digite usuário SSH
5. Aguarde instalação automática

**Resultado:**
- ✅ Sistema rodando em http://SEU_IP
- ✅ Nginx configurado
- ✅ PM2 gerenciando processo
- ✅ Auto-restart configurado

---

### **Opção B: Deploy com PM2 (Local)**

**Para usar em servidor próprio:**
```bash
./deploy-producao.sh
# Escolha opção 4
```

**Resultado:**
- ✅ PM2 gerenciando processo
- ✅ Auto-restart em caso de falha
- ✅ Logs organizados
- ✅ Monitoramento

---

### **Opção C: Deploy com Docker**

**Para ambientes containerizados:**
```bash
./deploy-producao.sh
# Escolha opção 3
```

**Resultado:**
- ✅ Container Docker
- ✅ Docker Compose
- ✅ Nginx integrado
- ✅ Fácil escalabilidade

---

## 🔧 Configuração Manual (Avançado)

### **1. Preparar Servidor**
```bash
# Ubuntu/Debian
sudo apt update && sudo apt upgrade -y
sudo apt install -y nodejs npm nginx

# CentOS/RHEL
sudo yum update -y
sudo yum install -y nodejs npm nginx
```

### **2. Instalar PM2**
```bash
sudo npm install -g pm2
```

### **3. Upload dos Arquivos**
```bash
# Via SCP
scp -r . usuario@servidor:/var/www/domanaro-briefing/

# Via Git
git clone https://github.com/seu-repo/domanaro-briefing.git
```

### **4. Instalar Dependências**
```bash
cd /var/www/domanaro-briefing/backend
npm install
```

### **5. Configurar Nginx**
```nginx
server {
    listen 80;
    server_name SEU_DOMINIO.com;
    
    location / {
        root /var/www/domanaro-briefing/BRIEFING\ -\ Domanaro;
        index domanaronew.html;
    }
    
    location /api/ {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

### **6. Iniciar com PM2**
```bash
cd /var/www/domanaro-briefing/backend
pm2 start test-server.js --name domanaro-briefing
pm2 save
pm2 startup
```

---

## 🔒 Configurar SSL/HTTPS

### **Com Let's Encrypt (Gratuito)**
```bash
# Instalar Certbot
sudo apt install certbot python3-certbot-nginx

# Obter certificado
sudo certbot --nginx -d SEU_DOMINIO.com

# Renovação automática
sudo crontab -e
# Adicionar: 0 12 * * * /usr/bin/certbot renew --quiet
```

---

## 📊 Monitoramento

### **Verificar Status**
```bash
# PM2
pm2 status
pm2 logs domanaro-briefing

# Nginx
sudo systemctl status nginx
sudo nginx -t

# Sistema
htop
df -h
```

### **Logs Importantes**
```bash
# Aplicação
pm2 logs domanaro-briefing

# Nginx
sudo tail -f /var/log/nginx/access.log
sudo tail -f /var/log/nginx/error.log

# Sistema
sudo journalctl -u nginx
```

---

## 🔄 Backup e Manutenção

### **Backup Automático**
```bash
#!/bin/bash
# backup.sh
DATE=$(date +%Y%m%d_%H%M%S)
cp /var/www/domanaro-briefing/backend/briefings.db /backup/briefings_$DATE.db
find /backup -name "*.db" -mtime +30 -delete
```

### **Atualização**
```bash
# Parar aplicação
pm2 stop domanaro-briefing

# Backup
./backup.sh

# Atualizar código
git pull origin main

# Instalar dependências
cd backend && npm install

# Reiniciar
pm2 restart domanaro-briefing
```

---

## 🚨 Solução de Problemas

### **Problema: Aplicação não inicia**
```bash
# Verificar logs
pm2 logs domanaro-briefing

# Verificar porta
sudo netstat -tlnp | grep :3000

# Reiniciar
pm2 restart domanaro-briefing
```

### **Problema: Nginx não funciona**
```bash
# Testar configuração
sudo nginx -t

# Verificar logs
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

## 📞 Suporte

### **Comandos de Emergência**
```bash
# Parar tudo
pm2 stop all
sudo systemctl stop nginx

# Iniciar tudo
pm2 start all
sudo systemctl start nginx

# Verificar status
pm2 status
sudo systemctl status nginx
```

### **Informações do Sistema**
```bash
# Versões
node --version
npm --version
pm2 --version
nginx -v

# Recursos
free -h
df -h
top
```

---

## 🎯 Checklist Final

- [ ] Servidor configurado
- [ ] Aplicação rodando com PM2
- [ ] Nginx configurado
- [ ] SSL/HTTPS ativo
- [ ] Backup configurado
- [ ] Monitoramento ativo
- [ ] Domínio funcionando
- [ ] Teste completo realizado

---

**🎉 Sistema pronto para produção!**

Para mais detalhes, consulte o arquivo `DEPLOY.md` completo.
