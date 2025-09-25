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

## 🚀 Instalação e Configuração

### Pré-requisitos

- Node.js (versão 14 ou superior)
- npm (geralmente vem com o Node.js)

### 1. Instalar Backend

```bash
# Navegar para a pasta do backend
cd backend

# Executar script de instalação
./install.sh

# Ou instalar manualmente
npm install
```

### 2. Iniciar o Servidor

```bash
# Iniciar servidor de produção
npm start

# Ou iniciar em modo desenvolvimento (com auto-reload)
npm run dev
```

O servidor estará disponível em: `http://localhost:3000`

### 3. Acessar o Sistema

Abra o arquivo `BRIEFING - Domanaro/domanaronew.html` em seu navegador.

## 🔧 Como Usar

### Para Clientes

1. **Preencher o Briefing**:
   - Preencha o nome completo no primeiro campo
   - Continue preenchendo as demais seções
   - O progresso é salvo automaticamente

2. **Código de Acesso**:
   - Após preencher o nome, um código de 4 letras será gerado
   - Este código é baseado nas 4 primeiras letras do seu nome (em minúsculas)
   - Exemplo: "João Silva" → código "joão"

3. **Recuperar Briefing**:
   - Use o botão "🔑 Recuperar por Código" no topo da página
   - Digite seu código de 4 letras
   - Seu briefing será carregado automaticamente

4. **Gerar PDF**:
   - Após preencher o briefing, clique em "📄 GERAR PDF"
   - O arquivo será baixado automaticamente

### Para Administradores

- **Visualizar Briefings**: Acesse `http://localhost:3000/api/briefings`
- **Banco de Dados**: Arquivo `backend/briefings.db` (SQLite)

## 🗄️ Estrutura do Banco de Dados

### Tabela `briefings`
- `id`: ID único do briefing
- `code`: Código de 4 letras (único)
- `client_name`: Nome do cliente
- `session_id`: ID da sessão
- `form_data`: Dados do formulário (JSON)
- `progress_percentage`: Percentual de conclusão
- `created_at`: Data de criação
- `updated_at`: Data da última atualização

### Tabela `sessions`
- `id`: ID único da sessão
- `session_id`: ID da sessão
- `code`: Código do briefing relacionado
- `last_activity`: Última atividade

## 🔌 API Endpoints

### POST `/api/save-briefing`
Salva ou atualiza um briefing.

**Body:**
```json
{
  "clientName": "João Silva",
  "sessionId": "session_1234567890_abc123",
  "formData": { ... },
  "progressPercentage": 75
}
```

### GET `/api/briefing/:code`
Recupera um briefing pelo código.

**Response:**
```json
{
  "success": true,
  "briefing": {
    "code": "joão",
    "clientName": "João Silva",
    "sessionId": "session_1234567890_abc123",
    "formData": { ... },
    "progressPercentage": 75,
    "createdAt": "2025-01-27T10:00:00.000Z",
    "updatedAt": "2025-01-27T10:30:00.000Z"
  }
}
```

### GET `/api/briefings`
Lista todos os briefings (admin).

### DELETE `/api/briefing/:code`
Remove um briefing.

### GET `/api/health`
Verifica status da API.

## 🛠️ Desenvolvimento

### Estrutura de Arquivos

```
unike_landing_page/
├── backend/
│   ├── server.js          # Servidor principal
│   ├── package.json       # Dependências
│   ├── install.sh         # Script de instalação
│   └── briefings.db       # Banco de dados (criado automaticamente)
├── BRIEFING - Domanaro/
│   └── domanaronew.html   # Interface principal
└── README.md              # Este arquivo
```

### Tecnologias Utilizadas

- **Backend**: Node.js, Express, SQLite3
- **Frontend**: HTML5, CSS3, JavaScript (Vanilla)
- **Estilização**: Tailwind CSS
- **PDF**: jsPDF
- **Banco de Dados**: SQLite

## 🔒 Segurança

- Códigos são gerados automaticamente baseados no nome
- Dados são salvos localmente como backup
- Validação de entrada em todos os endpoints
- CORS configurado para desenvolvimento

## 📞 Suporte

Para suporte técnico, entre em contato com a ARCHINTEL.

---

**Desenvolvido por ARCHINTEL para Domanaro Engenharia** 🏗️
