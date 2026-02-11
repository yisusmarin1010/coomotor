// Script de prueba de conexión a Azure SQL
require('dotenv').config();
const sql = require('mssql');

const dbConfig = {
    user: process.env.DB_USER,
    password: process.env.DB_PASSWORD,
    server: process.env.DB_SERVER,
    database: process.env.DB_DATABASE,
    options: {
        encrypt: true,
        trustServerCertificate: false,
        enableArithAbort: true,
        requestTimeout: 30000,
        connectionTimeout: 30000
    }
};

console.log('🔵 Probando conexión a Azure SQL Database...');
console.log(`📡 Servidor: ${dbConfig.server}`);
console.log(`📊 Base de datos: ${dbConfig.database}`);
console.log(`👤 Usuario: ${dbConfig.user}`);
console.log('');

async function testConnection() {
    try {
        console.log('⏳ Conectando...');
        const pool = await sql.connect(dbConfig);
        console.log('✅ ¡Conexión exitosa!');
        
        console.log('');
        console.log('🔍 Probando consulta...');
        const result = await pool.request().query('SELECT GETDATE() as fecha, @@VERSION as version');
        console.log('✅ Consulta exitosa!');
        console.log('📅 Fecha del servidor:', result.recordset[0].fecha);
        console.log('');
        
        // Verificar tablas
        console.log('📋 Verificando tablas...');
        const tables = await pool.request().query(`
            SELECT TABLE_NAME 
            FROM INFORMATION_SCHEMA.TABLES 
            WHERE TABLE_TYPE = 'BASE TABLE'
            ORDER BY TABLE_NAME
        `);
        
        if (tables.recordset.length > 0) {
            console.log('✅ Tablas encontradas:');
            tables.recordset.forEach(table => {
                console.log(`   - ${table.TABLE_NAME}`);
            });
        } else {
            console.log('⚠️  No se encontraron tablas. Necesitas crear las tablas.');
        }
        
        await pool.close();
        console.log('');
        console.log('🎉 ¡TODO FUNCIONA CORRECTAMENTE!');
        process.exit(0);
        
    } catch (error) {
        console.error('');
        console.error('❌ ERROR DE CONEXIÓN:');
        console.error('');
        
        if (error.code === 'ETIMEOUT') {
            console.error('🔥 PROBLEMA: Timeout de conexión');
            console.error('');
            console.error('📋 SOLUCIÓN:');
            console.error('   1. Ve al Portal de Azure');
            console.error('   2. Abre tu servidor SQL: coomotor-server');
            console.error('   3. Ve a "Redes" o "Firewalls and virtual networks"');
            console.error('   4. Click en "Agregar IP de cliente"');
            console.error('   5. Guarda los cambios');
            console.error('   6. Espera 1-2 minutos');
            console.error('   7. Vuelve a ejecutar este script');
        } else if (error.code === 'ELOGIN') {
            console.error('🔑 PROBLEMA: Credenciales incorrectas');
            console.error('');
            console.error('📋 VERIFICA:');
            console.error(`   Usuario: ${dbConfig.user}`);
            console.error('   Contraseña: [oculta]');
        } else {
            console.error('Detalles del error:');
            console.error(error.message);
        }
        
        console.error('');
        process.exit(1);
    }
}

testConnection();
