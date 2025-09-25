# 🏗️ Domanaro Briefing Inteligente

Sistema inteligente de briefing para projetos de instalações da Domanaro Engenharia, desenvolvido pela ARCHINTEL.

## ✨ Funcionalidades

- 📝 **Formulário Inteligente**: Briefing completo com validação em tempo real
- 🔄 **Salvamento Automático**: Progresso salvo automaticamente a cada 10 segundos
- 🔑 **Código de Acesso**: Sistema de código de 4 letras baseado no nome do cliente
- 📱 **Multi-dispositivo**: Acesse seu briefing de qualquer dispositivo usando o código
- 📊 **Progresso Visual**: Barra de progresso e estatísticas em tempo real
- 📄 **Geração de PDF**: Exportação automática do briefing em PDF
- 💾 **Backup Local**: Salvamento local como backup em caso de problemas de conexão

## 🚀 Instalação Rápida

### Desenvolvimento Local
```bash
# Clonar repositório
git clone https://github.com/AceleraKey/domanaro.git
cd domanaro

# Instalar dependências
cd src/backend
npm install

# Iniciar servidor
npm start
```

### Deploy em Produção
```bash
# Usar script de deploy
./scripts/deploy-producao.sh
```

## 📁 Estrutura do Projeto

```
domanaro/
├── src/
│   ├── backend/           # Servidor Node.js
│   │   ├── test-server.js # Servidor principal
│   │   ├── package.json   # Dependências
│   │   └── config.js      # Configurações
│   └── frontend/          # Interface web
│       └── BRIEFING - Domanaro/
│           └── domanaronew.html
├── scripts/               # Scripts de deploy e manutenção
├── docs/                  # Documentação
├── deploy/                # Arquivos de deploy
└── README.md             # Este arquivo
```

## 🔧 Como Usar

### Para Clientes
1. **Preencher o Briefing**: Preencha o nome completo no primeiro campo
2. **Anotar Código**: Após preencher o nome, um código de 4 letras será gerado
3. **Continuar**: Continue preenchendo as demais seções
4. **Recuperar**: Use o código para acessar de outros dispositivos

### Para Desenvolvedores
- **API Base**: `http://localhost:3000/api`
- **Health Check**: `http://localhost:3000/api/health`
- **Documentação**: Consulte a pasta `docs/`

## 🌐 Deploy em Produção

### Opção 1: Deploy Automático
```bash
./scripts/deploy-producao.sh
```

### Opção 2: Deploy Manual
```bash
# Instalar dependências
cd src/backend && npm install

# Configurar PM2
pm2 start ecosystem.config.js --env production

# Configurar Nginx
sudo cp nginx.conf /etc/nginx/sites-available/domanaro
sudo ln -s /etc/nginx/sites-available/domanaro /etc/nginx/sites-enabled/
sudo systemctl reload nginx
```

## 📊 API Endpoints

- `GET /api/health` - Health check
- `POST /api/save-briefing` - Salvar briefing
- `GET /api/briefing/:code` - Recuperar briefing por código
- `GET /api/briefings` - Listar todos os briefings

## 🔒 Segurança

- Códigos são gerados automaticamente baseados no nome
- Dados são salvos localmente como backup
- Validação de entrada em todos os endpoints
- CORS configurado para desenvolvimento

## 📞 Suporte

Para suporte técnico, entre em contato com a ARCHINTEL.

## 📄 Licença

MIT License - veja o arquivo [LICENSE](LICENSE) para detalhes.

---

**Desenvolvido por ARCHINTEL para Domanaro Engenharia** 🏗️
