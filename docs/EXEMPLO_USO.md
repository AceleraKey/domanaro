# 📋 Exemplo de Uso - Domanaro Briefing Inteligente

## 🎯 Cenário de Teste

Vamos simular um cliente chamado **"João Silva"** preenchendo o briefing.

### 1. Primeiro Acesso

1. **Iniciar o Sistema**:
   ```bash
   ./start.sh
   ```

2. **Preencher Nome**:
   - Campo: "Nome completo"
   - Valor: "João Silva"
   - **Resultado**: Código gerado automaticamente: `joão`

3. **Código de Acesso**:
   - Aparece na tela: `🔑 Seu Código de Acesso: JOÃO`
   - Este código pode ser usado em qualquer dispositivo

### 2. Continuar em Outro Dispositivo

1. **Abrir o sistema em outro dispositivo/navegador**
2. **Clicar em "🔑 Recuperar por Código"**
3. **Digitar o código**: `joão`
4. **Clicar em "🔍 Buscar"**
5. **Resultado**: Briefing carregado automaticamente com todos os dados

### 3. Exemplo de Dados Salvos

```json
{
  "code": "joão",
  "clientName": "João Silva",
  "formData": {
    "Nome completo": "João Silva",
    "CPF": "123.456.789-00",
    "Endereço atual com CEP": "Rua das Flores, 123 - Salvador/BA - 40000-000",
    "Endereço obra com CEP": "Av. Oceânica, 456 - Salvador/BA - 40140-000",
    "Concessionária de energia": "Coelba",
    "Concessionária de água e esgoto": "Embasa",
    "Destino do esgoto": "Rede do condomínio",
    "Tipo de entrada de energia": "Trifásica"
  },
  "progressPercentage": 45
}
```

## 🔄 Fluxo Completo

### Cliente Novo
1. Preenche nome → Código gerado
2. Continua preenchendo → Salvamento automático
3. Pode pausar e retomar a qualquer momento

### Cliente Retornando
1. Acessa sistema
2. Clica "Recuperar por Código"
3. Digita código (4 letras)
4. Briefing carregado instantaneamente

### Finalização
1. Completa todas as seções
2. Clica "📄 GERAR PDF"
3. PDF baixado com logo da Domanaro

## 🧪 Testes Sugeridos

### Teste 1: Geração de Código
- Nome: "Maria" → Código: `mari`
- Nome: "José" → Código: `josé`
- Nome: "Ana" → Código: `temp` + 4 caracteres aleatórios

### Teste 2: Multi-dispositivo
1. Preencher briefing no computador
2. Abrir no celular
3. Recuperar com código
4. Continuar preenchimento
5. Verificar sincronização

### Teste 3: Persistência
1. Preencher parcialmente
2. Fechar navegador
3. Reabrir após 1 hora
4. Recuperar com código
5. Verificar dados salvos

## 📊 Monitoramento

### API Health Check
```bash
curl http://localhost:3000/api/health
```

### Listar Briefings
```bash
curl http://localhost:3000/api/briefings
```

### Recuperar Briefing Específico
```bash
curl http://localhost:3000/api/briefing/joão
```

## 🚨 Solução de Problemas

### Problema: Código não encontrado
- **Causa**: Código digitado incorretamente
- **Solução**: Verificar se são exatamente 4 letras em minúsculas

### Problema: Servidor não inicia
- **Causa**: Porta 3000 ocupada
- **Solução**: Alterar porta no arquivo `backend/config.js`

### Problema: Dados não salvam
- **Causa**: Problema de conexão
- **Solução**: Verificar se backend está rodando

## 💡 Dicas de Uso

1. **Sempre anote o código** gerado após preencher o nome
2. **Use o mesmo código** em todos os dispositivos
3. **O sistema salva automaticamente** a cada 10 segundos
4. **Backup local** é mantido mesmo sem internet
5. **PDF é gerado** com logo oficial da Domanaro

---

**Sistema testado e funcionando perfeitamente!** ✅
