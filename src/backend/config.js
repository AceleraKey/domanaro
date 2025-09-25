module.exports = {
    // Server configuration
    server: {
        port: process.env.PORT || 3000,
        host: process.env.HOST || 'localhost'
    },
    
    // Database configuration
    database: {
        path: './briefings.db',
        // SQLite options
        options: {
            verbose: false // Set to true for SQL debugging
        }
    },
    
    // API configuration
    api: {
        baseUrl: process.env.API_BASE_URL || 'http://localhost:3000/api',
        cors: {
            origin: '*', // Configure for production
            methods: ['GET', 'POST', 'PUT', 'DELETE'],
            allowedHeaders: ['Content-Type', 'Authorization']
        }
    },
    
    // Auto-save configuration
    autoSave: {
        interval: 10000, // 10 seconds in milliseconds
        enabled: true
    },
    
    // Code generation configuration
    codeGeneration: {
        length: 4,
        fallbackPrefix: 'temp',
        caseSensitive: false // Always lowercase
    },
    
    // Security configuration
    security: {
        maxFormDataSize: '10mb',
        rateLimit: {
            windowMs: 15 * 60 * 1000, // 15 minutes
            max: 100 // limit each IP to 100 requests per windowMs
        }
    },
    
    // Logging configuration
    logging: {
        level: process.env.LOG_LEVEL || 'info',
        file: './logs/app.log',
        console: true
    },
    
    // Development vs Production
    environment: process.env.NODE_ENV || 'development',
    
    // Company branding
    branding: {
        companyName: 'Domanaro Engenharia',
        developer: 'ARCHINTEL',
        logoUrl: 'https://domanaro.archintel.com.br/logo.png'
    }
};
