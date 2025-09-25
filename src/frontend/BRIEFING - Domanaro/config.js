// Configuração da API de Sincronização
// Para usar a sincronização na nuvem, você precisa:
// 1. Criar uma conta gratuita em https://jsonbin.io/
// 2. Obter sua API Key
// 3. Substituir a chave abaixo

window.BRIEFING_CONFIG = {
    // API Key do JSONBin.io (substitua pela sua chave)
    API_KEY: '$2a$10$8ykOLtUTf1/LIwjeyk5x8eHHkDHMOthzxNDcJoSnPq1z0A.RBTv8y',
    
    // URL da API (não precisa alterar)
    API_URL: 'https://api.jsonbin.io/v3/b',
    
    // Configurações opcionais
    AUTO_SYNC_INTERVAL: 30000, // 30 segundos
    SYNC_RETRY_ATTEMPTS: 3,
    SYNC_RETRY_DELAY: 2000 // 2 segundos
};

// Instruções para configurar:
console.log(`
=== CONFIGURAÇÃO DA SINCRONIZAÇÃO ===

Para ativar a sincronização entre dispositivos:

1. Acesse https://jsonbin.io/ e crie uma conta gratuita
2. Vá em "API Keys" e crie uma nova chave
3. Copie a chave e substitua 'YOUR_API_KEY_HERE' no arquivo config.js
4. Salve o arquivo

A sincronização permitirá:
- Continuar o briefing em qualquer dispositivo
- Dados salvos automaticamente na nuvem
- Sincronização em tempo real entre dispositivos

=== FIM DAS INSTRUÇÕES ===
`);
