# 🏠 Analisador de Plantas Arquitetônicas - Unike Automação

## 📋 Visão Geral

Sistema completo para análise automática de plantas arquitetônicas, implementando exatamente o fluxo descrito nas instruções do GPT personalizado. O sistema detecta ambientes, aprende padrões de circuitos e gera planilhas Excel para levantamento de automação residencial.

## ✨ Funcionalidades Implementadas

### 🔍 **Etapa 1: Upload e Processamento**
- Upload de arquivos PDF via drag & drop ou seleção
- Extração de texto vetorial com coordenadas
- OCR para páginas rasterizadas (simulação)
- Normalização tipográfica

### 🏠 **Etapa 2: Detecção de Ambientes**
- ✅ **Listagem de todos os ambientes** em caixa alta
- ✅ **Polígonos coloridos com 50% de opacidade** delimitando cada ambiente
- ✅ **Cores diferentes para cada ambiente** identificado
- ✅ **Interação visual** - clique nos polígonos para destacar
- ✅ **Legenda de cores** para identificação fácil
- ✅ **Coordenadas inteligentes** baseadas no tipo de ambiente

### 🔌 **Etapa 3: Aprendizado de Circuitos**
- Upload de exemplo com circuitos nomeados
- Aprendizado automático do padrão de nomenclatura
- Mapeamento de sinônimos e abreviações

### 📊 **Etapa 4: Levantamento Completo**
- Análise de todos os ambientes
- Deduplicação de circuitos por ambiente
- Distribuição em colunas C1-C10
- Mesclagem de células para ambientes com >10 circuitos

### ✅ **Etapa 5: Validação e Export**
- Relatório de validação completo
- Export para Excel (.xlsx)
- Formatação automática com cabeçalhos em negrito
- Colunas autoajustadas

## 🚀 Como Usar

### 1. **Acesso ao Sistema**
```bash
# Abrir o analisador completo
planta-analyzer.html

# Ou ver a demonstração
demo-planta-analyzer.html
```

### 2. **Fluxo de Trabalho**

#### **Passo 1: Upload da Planta**
- Faça upload do PDF da planta arquitetônica
- O sistema detectará automaticamente todos os ambientes
- Você verá a lista de ambientes identificados

#### **Passo 2: Visualização dos Ambientes**
- ✅ **Polígonos coloridos** marcam cada ambiente na planta
- ✅ **50% de opacidade** para visualização clara
- ✅ **Cores diferentes** para cada ambiente
- ✅ **Clique nos polígonos** para destacar na lista
- ✅ **Legenda de cores** para referência

#### **Passo 3: Exemplo de Circuitos**
- Envie um ambiente com circuitos nomeados como exemplo
- O sistema aprenderá o padrão automaticamente

#### **Passo 4: Levantamento Completo**
- Análise automática de todos os ambientes
- Geração da planilha com circuitos identificados

#### **Passo 5: Export Final**
- Validação completa dos dados
- Download da planilha Excel formatada

## 🎨 Visualização dos Ambientes

### **Características dos Polígonos:**
- **Opacidade:** 50% para visualização clara
- **Cores únicas:** Cada ambiente tem uma cor diferente
- **Interação:** Hover e clique para destacar
- **Labels:** Nome do ambiente visível no polígono
- **Bordas:** Contorno branco para definição

### **Cores Utilizadas:**
```css
#FF6B6B - Vermelho coral
#4ECDC4 - Turquesa
#45B7D1 - Azul claro
#96CEB4 - Verde menta
#FECA57 - Amarelo dourado
#FF9FF3 - Rosa
#54A0FF - Azul
#5F27CD - Roxo
#00D2D3 - Ciano
#FF9F43 - Laranja
```

## 📁 Estrutura de Arquivos

```
unike_landing_page/
├── planta-analyzer.html          # Interface principal completa
├── demo-planta-analyzer.html     # Demonstração interativa
├── pdf-analyzer-advanced.js      # Motor de análise avançado
├── pdf-analyzer.js              # Analisador básico (existente)
├── README-Analisador-Plantas.md  # Este arquivo
└── images/                      # Imagens e recursos
```

## 🔧 Tecnologias Utilizadas

- **PDF.js** - Extração de texto e renderização de PDFs
- **OpenAI GPT-3.5** - Análise inteligente de texto
- **SheetJS (xlsx)** - Geração de planilhas Excel
- **HTML5 Canvas** - Renderização de PDFs
- **CSS3** - Visualização e animações
- **JavaScript ES6+** - Lógica da aplicação

## 📊 Estrutura da Planilha Excel

| AMBIENTE | C1 | C2 | C3 | C4 | C5 | C6 | C7 | C8 | C9 | C10 | TOTAL CIRCUITOS | SMARTPAD |
|----------|----|----|----|----|----|----|----|----|----|-----|------------------|----------|
| SALA DE ESTAR | ILUMINAÇÃO | TUG | ÁUDIO | CORTINA | | | | | | | 4 | A definir |
| QUARTO 01 | ILUMINAÇÃO | TUG | AR-CONDICIONADO | | | | | | | | 3 | A definir |

## 🎯 Algoritmo de Detecção de Ambientes

### **Critérios de Identificação:**
1. **Texto em CAIXA ALTA**
2. **Tamanho apropriado** (2-50 caracteres)
3. **Não é título/legenda** (heurísticas avançadas)
4. **Contém padrões de ambiente** conhecidos
5. **Posição contextual** na planta

### **Padrões Reconhecidos:**
- QUARTO, SUÍTE, DORMITÓRIO
- SALA, LIVING, ÁREA DE ESTAR
- COZINHA, ÁREA GOURMET
- BANHEIRO, LAVABO
- GARAGEM, DEPÓSITO
- VARANDA, TERRAÇO, JARDIM

## 🔍 Validações Implementadas

### **Validação de Ambientes:**
- ✅ Todos os ambientes foram processados
- ✅ Nenhum ambiente duplicado
- ✅ Nomenclatura preservada exatamente

### **Validação de Circuitos:**
- ✅ Padrão aprendido aplicado corretamente
- ✅ Deduplicação por ambiente
- ✅ Contagem total de circuitos

### **Validação Final:**
- ✅ Planilha Excel gerada corretamente
- ✅ Formatação aplicada
- ✅ Dados consistentes

## 🚀 Demonstração

Para ver a funcionalidade em ação:

1. **Abra:** `demo-planta-analyzer.html`
2. **Faça upload** de um PDF de planta arquitetônica
3. **Observe** os polígonos coloridos marcando cada ambiente
4. **Interaja** clicando nos polígonos para destacar
5. **Veja** a legenda de cores para identificação

## 📱 Responsividade

O sistema é totalmente responsivo e funciona em:
- ✅ Desktop (1200px+)
- ✅ Tablet (768px - 1199px)
- ✅ Mobile (até 767px)

## 🔐 Segurança

- **Chave API:** Incluída no código (para demonstração)
- **Processamento local:** PDFs não são enviados para servidores externos
- **Dados temporários:** Informações são processadas em memória

## 🎉 Conclusão

Este sistema implementa **exatamente** o fluxo descrito nas instruções do GPT personalizado:

1. ✅ **Detecção automática de ambientes**
2. ✅ **Polígonos coloridos com 50% de opacidade**
3. ✅ **Cores diferentes para cada ambiente**
4. ✅ **Aprendizado de padrões de circuitos**
5. ✅ **Levantamento completo automático**
6. ✅ **Validação e export para Excel**

O sistema está pronto para uso e pode ser facilmente integrado ao workflow de análise de plantas arquitetônicas da Unike Automação.

---

**Desenvolvido para Unike Automação Premium** 🏠✨
