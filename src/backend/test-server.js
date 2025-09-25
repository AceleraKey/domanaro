const express = require('express');
const cors = require('cors');
const bodyParser = require('body-parser');
const sqlite3 = require('sqlite3').verbose();
const path = require('path');

const app = express();
const PORT = 3001;

// Middleware
app.use(cors());
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// Database setup
const dbPath = path.join(__dirname, 'briefings.db');
const db = new sqlite3.Database(dbPath);

// Initialize database
db.serialize(() => {
    db.run(`CREATE TABLE IF NOT EXISTS briefings (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        code TEXT UNIQUE NOT NULL,
        client_name TEXT NOT NULL,
        session_id TEXT NOT NULL,
        form_data TEXT NOT NULL,
        progress_percentage INTEGER DEFAULT 0,
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
        updated_at DATETIME DEFAULT CURRENT_TIMESTAMP
    )`);
});

// Helper function to generate code from name
function generateCode(name) {
    if (!name || name.length < 4) {
        return 'temp' + Math.random().toString(36).substr(2, 4);
    }
    return name.toLowerCase().substr(0, 4);
}

// Health check
app.get('/api/health', (req, res) => {
    res.json({ 
        success: true, 
        message: 'API funcionando corretamente',
        timestamp: new Date().toISOString()
    });
});

// Save briefing data
app.post('/api/save-briefing', (req, res) => {
    const { clientName, sessionId, formData, progressPercentage } = req.body;
    
    if (!clientName || !sessionId || !formData) {
        return res.status(400).json({ error: 'Dados obrigatórios não fornecidos' });
    }

    const code = generateCode(clientName);
    const formDataJson = JSON.stringify(formData);

    // Check if briefing already exists
    db.get('SELECT * FROM briefings WHERE code = ?', [code], (err, row) => {
        if (err) {
            console.error('Database error:', err);
            return res.status(500).json({ error: 'Erro interno do servidor' });
        }

        if (row) {
            // Update existing briefing
            db.run(
                'UPDATE briefings SET form_data = ?, progress_percentage = ?, updated_at = CURRENT_TIMESTAMP WHERE code = ?',
                [formDataJson, progressPercentage || 0, code],
                function(err) {
                    if (err) {
                        console.error('Update error:', err);
                        return res.status(500).json({ error: 'Erro ao atualizar briefing' });
                    }
                    
                    res.json({ 
                        success: true, 
                        code: code,
                        message: 'Briefing atualizado com sucesso',
                        updated: true
                    });
                }
            );
        } else {
            // Create new briefing
            db.run(
                'INSERT INTO briefings (code, client_name, session_id, form_data, progress_percentage) VALUES (?, ?, ?, ?, ?)',
                [code, clientName, sessionId, formDataJson, progressPercentage || 0],
                function(err) {
                    if (err) {
                        console.error('Insert error:', err);
                        return res.status(500).json({ error: 'Erro ao criar briefing' });
                    }
                    
                    res.json({ 
                        success: true, 
                        code: code,
                        message: 'Briefing criado com sucesso',
                        updated: false
                    });
                }
            );
        }
    });
});

// Get briefing by code
app.get('/api/briefing/:code', (req, res) => {
    const { code } = req.params;
    
    if (!code) {
        return res.status(400).json({ error: 'Código não fornecido' });
    }

    db.get('SELECT * FROM briefings WHERE code = ?', [code.toLowerCase()], (err, row) => {
        if (err) {
            console.error('Database error:', err);
            return res.status(500).json({ error: 'Erro interno do servidor' });
        }

        if (!row) {
            return res.status(404).json({ error: 'Briefing não encontrado' });
        }

        try {
            const formData = JSON.parse(row.form_data);
            res.json({
                success: true,
                briefing: {
                    code: row.code,
                    clientName: row.client_name,
                    sessionId: row.session_id,
                    formData: formData,
                    progressPercentage: row.progress_percentage,
                    createdAt: row.created_at,
                    updatedAt: row.updated_at
                }
            });
        } catch (parseError) {
            console.error('JSON parse error:', parseError);
            res.status(500).json({ error: 'Erro ao processar dados do briefing' });
        }
    });
});

// Get all briefings
app.get('/api/briefings', (req, res) => {
    db.all('SELECT code, client_name, progress_percentage, created_at, updated_at FROM briefings ORDER BY updated_at DESC', (err, rows) => {
        if (err) {
            console.error('Database error:', err);
            return res.status(500).json({ error: 'Erro interno do servidor' });
        }

        res.json({
            success: true,
            briefings: rows
        });
    });
});

// Export app for Vercel
module.exports = app;

// Start server only if not in Vercel environment
if (process.env.NODE_ENV !== 'production' || !process.env.VERCEL) {
    app.listen(PORT, () => {
        console.log(`🚀 Servidor rodando na porta ${PORT}`);
        console.log(`📊 API disponível em http://localhost:${PORT}/api`);
        console.log(`💾 Banco de dados: ${dbPath}`);
    });

    // Graceful shutdown
    process.on('SIGINT', () => {
        console.log('\n🛑 Encerrando servidor...');
        db.close((err) => {
            if (err) {
                console.error('Erro ao fechar banco de dados:', err);
            } else {
                console.log('✅ Banco de dados fechado com sucesso');
            }
            process.exit(0);
        });
    });
}
