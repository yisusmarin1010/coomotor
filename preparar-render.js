/**
 * Script para preparar la aplicación para Render.com (GRATIS)
 */

const fs = require('fs');
const crypto = require('crypto');

console.log('🚀 Preparando aplicación para Render.com (GRATIS)...\n');

// 1. Generar JWT Secret
console.log('🔐 Generando JWT Secret...');
const jwtSecret = crypto.randomBytes(64).toString('hex');
console.log('✅ JWT Secret generado\n');

// 2. Crear render.yaml
console.log('📝 Creando render.yaml...');
const renderYaml = `# Configuración para Render.com
services:
  - type: web
    name: coomotor-regalos
    env: node
    region: oregon
    plan: free
    buildCommand: npm install
    startCommand: npm start
    envVars:
      - key: NODE_ENV
        value: production
      - key: PORT
        value: 10000
      - key: DB_SERVER
        sync: false
      - key: DB_DATABASE
        sync: false
      - key: DB_USER
        sync: false
      - key: DB_PASSWORD
        sync: false
      - key: DB_PORT
        value: 1433
      - key: SMTP_HOST
        value: smtp.gmail.com
      - key: SMTP_PORT
        value: 587
      - key: SMTP_USER
        sync: false
      - key: SMTP_PASS
        sync: false
      - key: JWT_SECRET
        generateValue: true
      - key: FRONTEND_URL
        value: https://coomotor-regalos.onrender.com
`;

fs.writeFileSync('render.yaml', renderYaml);
console.log('✅ render.yaml creado\n');

// 3. Crear .gitignore
console.log('📋 Actualizando .gitignore...');
const gitignoreContent = `# Dependencies
node_modules/

# Environment variables
.env
.env.*
!.env.example

# Logs
logs/
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# OS
.DS_Store
Thumbs.db
desktop.ini

# IDE
.vscode/
.idea/
*.swp
*.swo
*.sublime-*

# Build
dist/
build/

# Azure
.azure/

# Render
.render/
`;

fs.writeFileSync('.gitignore', gitignoreContent);
console.log('✅ .gitignore actualizado\n');

// 4. Crear .env.example
console.log('📝 Creando .env.example...');
const envExample = `# Ejemplo de variables de entorno
# Copiar a .env y completar con valores reales

# Base de datos Azure SQL
DB_SERVER=coomotorneiva.database.windows.net
DB_DATABASE=coomotor_regalos
DB_USER=admincoomotor
DB_PASSWORD=tu_password_aqui
DB_PORT=1433

# Configuración de correo Gmail
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=coomotorneivasistemaderegalos@gmail.com
SMTP_PASS=tu_password_aplicacion_aqui

# JWT Secret (generar uno nuevo)
JWT_SECRET=tu_jwt_secret_aqui

# Configuración del servidor
NODE_ENV=development
PORT=3001

# URL del frontend
FRONTEND_URL=http://localhost:3001
`;

fs.writeFileSync('.env.example', envExample);
console.log('✅ .env.example creado\n');

// 5. Verificar package.json
console.log('📦 Verificando package.json...');
const packageJson = JSON.parse(fs.readFileSync('./package.json', 'utf8'));

// Asegurar que tenga engines
if (!packageJson.engines) {
    packageJson.engines = {
        "node": ">=18.0.0",
        "npm": ">=9.0.0"
    };
}

// Asegurar que tenga scripts correctos
if (!packageJson.scripts) {
    packageJson.scripts = {};
}
packageJson.scripts.start = "node server.js";

fs.writeFileSync('./package.json', JSON.stringify(packageJson, null, 2));
console.log('✅ package.json actualizado\n');

// 6. Crear archivo de instrucciones
console.log('📖 Creando instrucciones...');
const instrucciones = `# 🚀 INSTRUCCIONES DE DESPLIEGUE EN RENDER

## ✅ Archivos Preparados

Los siguientes archivos han sido creados/actualizados:
- ✓ render.yaml (configuración de Render)
- ✓ .gitignore (archivos a ignorar)
- ✓ .env.example (ejemplo de variables)
- ✓ package.json (actualizado)

## 📋 PASOS A SEGUIR

### 1. Subir a GitHub

\`\`\`bash
# Inicializar Git (si no lo has hecho)
git init

# Agregar archivos
git add .

# Hacer commit
git commit -m "Preparado para Render"

# Crear repositorio en GitHub:
# - Ir a https://github.com/new
# - Nombre: coomotor-regalos
# - Público
# - No agregar README, .gitignore ni licencia

# Conectar y subir
git remote add origin https://github.com/TU_USUARIO/coomotor-regalos.git
git branch -M main
git push -u origin main
\`\`\`

### 2. Desplegar en Render

1. Ir a https://render.com
2. Registrarse con GitHub (gratis)
3. New + → Web Service
4. Conectar tu repositorio
5. Configurar:
   - Name: coomotor-regalos
   - Region: Oregon
   - Branch: main
   - Runtime: Node
   - Build: npm install
   - Start: npm start
   - Plan: Free

6. Agregar variables de entorno:
   \`\`\`
   DB_SERVER = coomotorneiva.database.windows.net
   DB_DATABASE = coomotor_regalos
   DB_USER = admincoomotor
   DB_PASSWORD = [tu_password]
   DB_PORT = 1433
   
   SMTP_HOST = smtp.gmail.com
   SMTP_PORT = 587
   SMTP_USER = coomotorneivasistemaderegalos@gmail.com
   SMTP_PASS = btgk ihhs miqg vhdv
   
   JWT_SECRET = ${jwtSecret}
   
   NODE_ENV = production
   PORT = 10000
   
   FRONTEND_URL = https://coomotor-regalos.onrender.com
   \`\`\`

7. Click "Create Web Service"

### 3. Configurar Azure SQL Firewall

1. Azure Portal → Tu SQL Database
2. Firewalls and virtual networks
3. Allow Azure services: ON
4. Agregar regla:
   - Name: Render
   - Start IP: 0.0.0.0
   - End IP: 255.255.255.255
5. Guardar

### 4. Probar la Aplicación

URL: https://coomotor-regalos.onrender.com

Páginas:
- Inicio: /sistema-regalos/index.html
- Login: /sistema-regalos/auth/login.html
- Admin: admin@coomotor.com / admin123

## 📱 COMPARTIR EN CELULAR

URL para compartir:
https://coomotor-regalos.onrender.com/sistema-regalos/index.html

## ⚠️ IMPORTANTE

- Primera carga puede tomar 30-60 segundos (plan gratis)
- Después será rápida
- Se "duerme" después de 15 min sin uso
- Totalmente GRATIS

## 🔄 ACTUALIZAR

Cada cambio:
\`\`\`bash
git add .
git commit -m "Descripción"
git push
\`\`\`

Render desplegará automáticamente en 2-3 minutos.

## 🆘 AYUDA

Ver logs en Render Dashboard si hay problemas.

Documentación completa: DESPLIEGUE-GRATIS-RENDER.md
`;

fs.writeFileSync('INSTRUCCIONES-RENDER.txt', instrucciones);
console.log('✅ Instrucciones creadas\n');

// 7. Resumen
console.log('═══════════════════════════════════════════════════════');
console.log('✅ PREPARACIÓN COMPLETADA');
console.log('═══════════════════════════════════════════════════════\n');

console.log('📋 Archivos creados/actualizados:');
console.log('   ✓ render.yaml');
console.log('   ✓ .gitignore');
console.log('   ✓ .env.example');
console.log('   ✓ package.json');
console.log('   ✓ INSTRUCCIONES-RENDER.txt\n');

console.log('🔐 Tu JWT Secret (guardar en Render):');
console.log(`   ${jwtSecret}\n`);

console.log('📖 PRÓXIMOS PASOS:\n');
console.log('1️⃣  Leer: INSTRUCCIONES-RENDER.txt');
console.log('2️⃣  Subir código a GitHub');
console.log('3️⃣  Crear cuenta en Render.com (gratis)');
console.log('4️⃣  Conectar GitHub con Render');
console.log('5️⃣  Configurar variables de entorno');
console.log('6️⃣  Configurar firewall de Azure SQL');
console.log('7️⃣  ¡Acceder desde tu celular!\n');

console.log('🌐 Tu URL será:');
console.log('   https://coomotor-regalos.onrender.com\n');

console.log('📱 Para compartir:');
console.log('   https://coomotor-regalos.onrender.com/sistema-regalos/index.html\n');

console.log('💰 COSTO: $0 USD/mes (100% GRATIS)\n');

console.log('═══════════════════════════════════════════════════════\n');
