# 🚀 Despliegue GRATIS en Render.com

## ✅ Por qué Render es la mejor opción GRATIS:
- ✅ 100% GRATIS (no necesitas tarjeta de crédito)
- ✅ HTTPS automático
- ✅ Dominio gratis: `tu-app.onrender.com`
- ✅ Deploy automático desde GitHub
- ✅ Compatible con Azure SQL Database
- ✅ Fácil de configurar (10 minutos)

---

## 📋 PASO 1: Preparar el Código

### 1.1 Crear archivo render.yaml
Este archivo le dice a Render cómo ejecutar tu app.

### 1.2 Actualizar package.json
Ya está listo, solo verificar.

---

## 🌐 PASO 2: Subir a GitHub (GRATIS)

### Opción A: Desde VS Code (Recomendado)
1. Instalar extensión "GitHub Pull Requests and Issues"
2. Ctrl+Shift+P → "Git: Initialize Repository"
3. Hacer commit de todos los archivos
4. Ctrl+Shift+P → "Publish to GitHub"
5. Seleccionar "Public repository" (gratis)

### Opción B: Desde línea de comandos
```bash
# Inicializar Git
git init

# Agregar archivos
git add .

# Hacer commit
git commit -m "Initial commit - Sistema Regalos Coomotor"

# Crear repositorio en GitHub y conectar
# (Ir a github.com y crear nuevo repositorio)
git remote add origin https://github.com/TU_USUARIO/coomotor-regalos.git
git branch -M main
git push -u origin main
```

---

## 🚀 PASO 3: Desplegar en Render

### 3.1 Crear cuenta en Render (GRATIS)
1. Ir a https://render.com
2. Click en "Get Started for Free"
3. Registrarse con GitHub (más fácil)

### 3.2 Crear Web Service
1. Dashboard → "New +" → "Web Service"
2. Conectar tu repositorio de GitHub
3. Configurar:
   - **Name:** coomotor-regalos
   - **Region:** Oregon (US West) - más cercano
   - **Branch:** main
   - **Runtime:** Node
   - **Build Command:** `npm install`
   - **Start Command:** `npm start`
   - **Plan:** Free (0 USD/mes)

### 3.3 Configurar Variables de Entorno
En la sección "Environment Variables", agregar:

```
DB_SERVER = coomotorneiva.database.windows.net
DB_DATABASE = coomotor_regalos
DB_USER = admincoomotor
DB_PASSWORD = [tu_password_real]
DB_PORT = 1433

SMTP_HOST = smtp.gmail.com
SMTP_PORT = 587
SMTP_USER = coomotorneivasistemaderegalos@gmail.com
SMTP_PASS = btgk ihhs miqg vhdv

JWT_SECRET = [generar_uno_nuevo_seguro]

NODE_ENV = production
PORT = 10000

FRONTEND_URL = https://coomotor-regalos.onrender.com
```

### 3.4 Deploy
1. Click en "Create Web Service"
2. Esperar 3-5 minutos mientras se despliega
3. ¡Listo! Tu URL será: `https://coomotor-regalos.onrender.com`

---

## 🔧 PASO 4: Configurar Azure SQL Firewall

**MUY IMPORTANTE:** Azure SQL debe permitir conexiones desde Render

1. Ir a Azure Portal: https://portal.azure.com
2. Tu SQL Database → "Firewalls and virtual networks"
3. Activar: "Allow Azure services and resources to access this server" = ON
4. Agregar regla:
   - **Name:** Render
   - **Start IP:** 0.0.0.0
   - **End IP:** 255.255.255.255
   
   ⚠️ Nota: Esto permite cualquier IP. Para más seguridad, usar IPs específicas de Render.

5. Guardar

---

## 📱 PASO 5: Actualizar URLs del Frontend

Todas las URLs deben apuntar a Render, no a localhost.

El archivo `config.js` ya está configurado para detectar automáticamente.

---

## ✅ PASO 6: Verificar que Todo Funciona

### 6.1 Probar API
Abrir en navegador:
```
https://coomotor-regalos.onrender.com/api/health
```

Debe responder:
```json
{
  "status": "OK",
  "database": "connected",
  "timestamp": "..."
}
```

### 6.2 Probar Frontend
```
https://coomotor-regalos.onrender.com/sistema-regalos/index.html
```

### 6.3 Probar Login
```
https://coomotor-regalos.onrender.com/sistema-regalos/auth/login.html
```

Credenciales admin:
- Email: admin@coomotor.com
- Password: admin123

---

## 📱 ACCEDER DESDE CELULAR

### URL para compartir:
```
https://coomotor-regalos.onrender.com/sistema-regalos/index.html
```

### Crear QR Code (opcional):
1. Ir a https://www.qr-code-generator.com/
2. Pegar tu URL
3. Descargar QR
4. Escanear desde celular

---

## ⚠️ LIMITACIONES DEL PLAN GRATIS

### Render Free Tier:
- ✅ 750 horas/mes (suficiente para pruebas)
- ⚠️ Se "duerme" después de 15 minutos sin uso
- ⚠️ Primera carga después de dormir toma 30-60 segundos
- ✅ HTTPS incluido
- ✅ Sin límite de requests

### Solución al "sleep":
- Usar servicio como UptimeRobot (gratis) para hacer ping cada 5 minutos
- O simplemente esperar 30 segundos en la primera carga

---

## 🔄 ACTUALIZAR LA APLICACIÓN

Cada vez que hagas cambios:

```bash
git add .
git commit -m "Descripción del cambio"
git push
```

Render detectará el cambio y desplegará automáticamente (2-3 minutos).

---

## 🆓 ALTERNATIVAS 100% GRATIS

### Si Render no funciona, probar:

1. **Railway.app**
   - 500 horas gratis/mes
   - Similar a Render
   - https://railway.app

2. **Fly.io**
   - 3 VMs gratis
   - Más técnico
   - https://fly.io

3. **Vercel** (solo para frontend estático)
   - Ilimitado gratis
   - Necesitarías separar backend
   - https://vercel.com

---

## 🎉 RESULTADO FINAL

Tu aplicación estará disponible en:

**URL Principal:**
```
https://coomotor-regalos.onrender.com
```

**Páginas importantes:**
- Inicio: `/sistema-regalos/index.html`
- Login: `/sistema-regalos/auth/login.html`
- Registro: `/sistema-regalos/auth/registro.html`
- Dashboard Admin: `/sistema-regalos/dashboards/admin.html`
- Dashboard Empleado: `/sistema-regalos/dashboards/empleado.html`

**Compartir en WhatsApp:**
```
¡Mira el sistema de regalos de Coomotor!
https://coomotor-regalos.onrender.com/sistema-regalos/index.html
```

---

## 🐛 Solución de Problemas

### Error: "Cannot connect to database"
- Verificar firewall de Azure SQL
- Verificar variables de entorno en Render
- Ver logs en Render Dashboard

### Error: "Application failed to respond"
- Ver logs en Render
- Verificar que PORT sea 10000
- Verificar que npm start funcione localmente

### La app se demora en cargar
- Normal en plan gratis (se duerme después de 15 min)
- Esperar 30-60 segundos en primera carga
- Luego será rápida

---

## 💰 COSTO TOTAL: $0 USD/mes

- ✅ Render: GRATIS
- ✅ GitHub: GRATIS
- ✅ Dominio .onrender.com: GRATIS
- ✅ HTTPS: GRATIS
- ⚠️ Azure SQL: $5 USD/mes (ya lo tienes)

---

## 📞 Siguiente Paso

Ejecutar el script de preparación:
```bash
node preparar-render.js
```

Esto creará todos los archivos necesarios automáticamente.
