# 🚀 Deploy no Vercel - Domanaro Briefing

## ⚡ Deploy Gratuito e Automático

O **Vercel** é a melhor opção para deploy gratuito do nosso sistema!

### ✅ **Vantagens do Vercel**
- 🆓 **Gratuito** para projetos pessoais
- 🔄 **Deploy automático** do GitHub
- ⚡ **Suporte Node.js** completo
- 🔒 **SSL automático**
- 🌍 **CDN global**
- 📊 **Analytics incluído**

---

## 🚀 **Deploy em 3 Passos**

### **Passo 1: Conectar GitHub**
1. Acesse: https://vercel.com
2. Faça login com sua conta GitHub
3. Clique em "New Project"
4. Selecione o repositório `AceleraKey/domanaro`

### **Passo 2: Configurar Deploy**
```bash
# Configurações automáticas:
Framework Preset: Other
Root Directory: ./
Build Command: npm run build
Output Directory: ./
Install Command: npm install
```

### **Passo 3: Deploy Automático**
- ✅ Vercel detecta automaticamente o `vercel.json`
- ✅ Configura rotas para API e frontend
- ✅ Deploy em ~2 minutos
- ✅ URL automática: `https://domanaro-xxx.vercel.app`

---

## 🔧 **Configuração do Projeto**

### **Arquivo `vercel.json` (já criado)**
```json
{
  "version": 2,
  "builds": [
    {
      "src": "src/backend/test-server.js",
      "use": "@vercel/node"
    }
  ],
  "routes": [
    {
      "src": "/api/(.*)",
      "dest": "src/backend/test-server.js"
    },
    {
      "src": "/(.*)",
      "dest": "src/frontend/BRIEFING - Domanaro/$1"
    }
  ]
}
```

### **Atualizar Frontend para Vercel**
```javascript
// Em domanaronew.html, alterar:
this.apiBaseUrl = '/api';  // Usar rota relativa
```

---

## 📊 **URLs do Sistema**

Após o deploy, você terá:
- **Frontend**: `https://domanaro-xxx.vercel.app`
- **API**: `https://domanaro-xxx.vercel.app/api`
- **Health Check**: `https://domanaro-xxx.vercel.app/api/health`

---

## 🔄 **Deploy Automático**

### **A cada push no GitHub:**
1. Vercel detecta mudanças
2. Faz build automático
3. Deploy em produção
4. URL atualizada

### **Comandos para atualizar:**
```bash
# Fazer mudanças
git add .
git commit -m "Atualização"
git push origin main

# Vercel faz deploy automático!
```

---

## 🎯 **Alternativas Gratuitas**

### **1. Railway** (Recomendado)
```bash
# Conectar GitHub
# Deploy automático
# Banco de dados incluído
```

### **2. Render**
```bash
# Conectar GitHub
# Deploy automático
# SSL incluído
```

### **3. Heroku** (Limitado)
```bash
# 550 horas/mês grátis
# Sleep após inatividade
```

---

## 💰 **Comparação de Custos**

| Serviço | Gratuito | Pago | Banco de Dados |
|---------|----------|------|----------------|
| **Vercel** | ✅ Ilimitado | $20/mês | ❌ Externo |
| **Railway** | ✅ $5 crédito | $5/mês | ✅ Incluído |
| **Render** | ✅ 750h/mês | $7/mês | ✅ Incluído |
| **Heroku** | ✅ 550h/mês | $7/mês | ✅ Incluído |

---

## 🚀 **Deploy Agora**

### **Opção 1: Vercel (Recomendado)**
1. Acesse: https://vercel.com
2. Conecte o repositório GitHub
3. Deploy automático!

### **Opção 2: Railway**
1. Acesse: https://railway.app
2. Conecte o repositório GitHub
3. Deploy automático!

### **Opção 3: Render**
1. Acesse: https://render.com
2. Conecte o repositório GitHub
3. Deploy automático!

---

## 📞 **Suporte**

### **Problemas comuns:**
- **Build falha**: Verificar dependências
- **API não funciona**: Verificar rotas
- **Frontend não carrega**: Verificar paths

### **Logs do Vercel:**
- Acesse dashboard do Vercel
- Vá em "Functions" → "View Function Logs"

---

## 🎉 **Pronto!**

Com o Vercel, você terá:
- ✅ Sistema funcionando online
- ✅ URL pública
- ✅ Deploy automático
- ✅ SSL gratuito
- ✅ CDN global

**Recomendação**: Use o **Vercel** para começar. É gratuito, fácil e funciona perfeitamente!
