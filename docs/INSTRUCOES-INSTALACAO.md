# 📦 Instruções de Instalação - Domanaro Briefing

## 🚀 Instalação em 3 Passos

### **Passo 1: Upload dos Arquivos**

#### Opção A: Via SCP (Recomendado)
```bash
# Conectar no servidor
ssh usuario@SEU_IP

# Criar diretório
sudo mkdir -p /var/www/domanaro-briefing
sudo chown $USER:$USER /var/www/domanaro-briefing

# Upload (do seu computador)
scp domanaro-briefing-producao.zip usuario@SEU_IP:/var/www/domanaro-briefing/
```

#### Opção B: Via Git
```bash
# No servidor
cd /var/www
git clone https://github.com/seu-repo/domanaro-briefing.git
cd domanaro-briefing
```

### **Passo 2: Extrair e Preparar**
```bash
# No servidor
cd /var/www/domanaro-briefing
unzip domanaro-briefing-producao.zip
chmod +x install-producao.sh
```

### **Passo 3: Instalação Automática**
```bash
# Executar instalador
./install-producao.sh
```

**✅ Pronto!** O sistema estará rodando em:
- **Frontend**: http://SEU_IP
- **API**: http://SEU_IP/api

---

## 🔧 Configuração Pós-Instalação

### **1. Configurar Domínio (Opcional)**
```bash
# Editar configuração do Nginx
sudo nano /etc/nginx/sites-available/domanaro-briefing

# Alterar linha:
server_name SEU_DOMINIO.com;

# Recarregar Nginx
sudo nginx -t
sudo systemctl reload nginx
```

### **2. Configurar SSL/HTTPS (Opcional)**
```bash
# Instalar Certbot
sudo apt install certbot python3-certbot-nginx

# Obter certificado SSL
sudo certbot --nginx -d SEU_DOMINIO.com
```

### **3. Verificar Funcionamento**
```bash
# Testar API
curl http://localhost:3000/api/health

# Testar Frontend
curl http://localhost/

# Ver status PM2
pm2 status
```

---

## 📊 Comandos de Manutenção

### **Gerenciar Aplicação**
```bash
# Ver status
pm2 status

# Ver logs
pm2 logs domanaro-briefing

# Reiniciar
pm2 restart domanaro-briefing

# Parar
pm2 stop domanaro-briefing
```

### **Backup e Atualização**
```bash
# Fazer backup manual
./scripts/backup.sh

# Atualizar sistema
./scripts/update.sh
```

### **Verificar Logs**
```bash
# Aplicação
pm2 logs domanaro-briefing

# Nginx
sudo tail -f /var/log/nginx/domanaro-briefing_access.log
sudo tail -f /var/log/nginx/domanaro-briefing_error.log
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

# Ver logs de erro
sudo tail -f /var/log/nginx/error.log

# Reiniciar
sudo systemctl restart nginx
```

### **Problema: Permissões**
```bash
# Ajustar permissões
sudo chown -R www-data:www-data /var/www/domanaro-briefing
sudo chmod -R 755 /var/www/domanaro-briefing
```

---

## 📋 Checklist de Instalação

- [ ] Servidor Linux preparado (Ubuntu 20.04+)
- [ ] Arquivos enviados para servidor
- [ ] Arquivos extraídos corretamente
- [ ] Instalação executada com sucesso
- [ ] Aplicação rodando com PM2
- [ ] Nginx configurado e funcionando
- [ ] Teste de funcionamento realizado
- [ ] Domínio configurado (se necessário)
- [ ] SSL configurado (se necessário)
- [ ] Backup automático ativo

---

## 🌐 Exemplo Completo

### **Servidor: DigitalOcean/AWS/Linode**
### **Domínio: briefing.domanaro.com**

```bash
# 1. Conectar no servidor
ssh root@SEU_IP

# 2. Preparar diretório
mkdir -p /var/www/domanaro-briefing
cd /var/www/domanaro-briefing

# 3. Upload arquivos (do seu computador)
scp domanaro-briefing-producao.zip root@SEU_IP:/var/www/domanaro-briefing/

# 4. No servidor, extrair e instalar
unzip domanaro-briefing-producao.zip
chmod +x install-producao.sh
./install-producao.sh

# 5. Configurar domínio
sudo nano /etc/nginx/sites-available/domanaro-briefing
# Alterar: server_name briefing.domanaro.com;
sudo nginx -t && sudo systemctl reload nginx

# 6. Configurar SSL
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d briefing.domanaro.com
```

**✅ Resultado Final**: https://briefing.domanaro.com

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

# Verificar status geral
pm2 status
sudo systemctl status nginx
curl http://localhost:3000/api/health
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

## 🎯 Próximos Passos

1. **Testar sistema completo**
2. **Configurar domínio (se necessário)**
3. **Configurar SSL/HTTPS**
4. **Configurar backup automático**
5. **Monitorar logs e performance**
6. **Treinar usuários**

---

**🎉 Sistema pronto para uso em produção!**

Para mais detalhes, consulte o arquivo `README-PRODUCAO.md` no pacote.
