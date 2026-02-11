# 🚀 GUÍA SIMPLE: Subir tu App GRATIS en 15 Minutos

## ✅ TODO ESTÁ LISTO - Solo sigue estos pasos:

---

## PASO 1: Subir a GitHub (5 minutos)

### Opción A: Desde VS Code (MÁS FÁCIL) ⭐

1. **Abrir VS Code** en tu carpeta del proyecto

2. **Abrir Terminal** (Ctrl + `)

3. **Ejecutar estos comandos uno por uno:**

```bash
git init
```
```bash
git add .
```
```bash
git commit -m "Sistema Regalos Coomotor listo"
```

4. **Publicar en GitHub:**
   - Presiona `Ctrl + Shift + P`
   - Escribe: "Publish to GitHub"
   - Selecciona "Publish to GitHub public repository"
   - Nombre: `coomotor-regalos`
   - Espera que termine de subir

✅ ¡Listo! Tu código ya está en GitHub

---

## PASO 2: Crear Cuenta en Render (2 minutos)

1. Ir a: **https://render.com**

2. Click en **"Get Started for Free"**

3. Click en **"Sign up with GitHub"** (más fácil)

4. Autorizar Render para acceder a tus repositorios

✅ ¡Cuenta creada!

---

## PASO 3: Desplegar en Render (5 minutos)

1. En Render Dashboard, click **"New +"** → **"Web Service"**

2. Buscar y seleccionar tu repositorio: **coomotor-regalos**

3. Configurar (copiar exactamente):
   - **Name:** `coomotor-regalos`
   - **Region:** `Oregon (US West)`
   - **Branch:** `main`
   - **Runtime:** `Node`
   - **Build Command:** `npm install`
   - **Start Command:** `npm start`
   - **Instance Type:** `Free`

4. Click en **"Advanced"** para agregar variables de entorno

5. **Agregar estas variables** (click "Add Environment Variable" para cada una):

```
DB_SERVER
coomotorneiva.database.windows.net

DB_DATABASE
coomotor_regalos

DB_USER
admincoomotor

DB_PASSWORD
[TU_PASSWORD_DE_AZURE_SQL]

DB_PORT
1433

SMTP_HOST
smtp.gmail.com

SMTP_PORT
587

SMTP_USER
coomotorneivasistemaderegalos@gmail.com

SMTP_PASS
btgk ihhs miqg vhdv

JWT_SECRET
ca97498306afbc1c5a9ba4647783c7bfebc6d68a1245837d706c032ef4e09938dddbdc649e65638bee1fc07374706a3548a7eb2309d60daed682a7d2cfb725439

NODE_ENV
production

PORT
10000

FRONTEND_URL
https://coomotor-regalos.onrender.com
```

6. Click **"Create Web Service"**

7. **ESPERAR 3-5 MINUTOS** mientras se despliega
   - Verás logs en pantalla
   - Cuando diga "Live" está listo

✅ ¡Tu app ya está en línea!

---

## PASO 4: Configurar Azure SQL (3 minutos)

**MUY IMPORTANTE:** Permitir que Render se conecte a tu base de datos

1. Ir a: **https://portal.azure.com**

2. Buscar tu base de datos: **coomotor_regalos**

3. En el menú izquierdo: **"Networking"** o **"Firewalls and virtual networks"**

4. Activar: **"Allow Azure services and resources to access this server"** = **ON**

5. En "Firewall rules", agregar nueva regla:
   - **Rule name:** `Render`
   - **Start IP:** `0.0.0.0`
   - **End IP:** `255.255.255.255`

6. Click **"Save"** (arriba)

✅ ¡Base de datos configurada!

---

## PASO 5: ¡PROBAR! 🎉

### Tu URL es:
```
https://coomotor-regalos.onrender.com
```

### Páginas para probar:

**Inicio:**
```
https://coomotor-regalos.onrender.com/sistema-regalos/index.html
```

**Login:**
```
https://coomotor-regalos.onrender.com/sistema-regalos/auth/login.html
```

**Credenciales Admin:**
- Email: `admin@coomotor.com`
- Password: `admin123`

---

## 📱 ACCEDER DESDE CELULAR

### Simplemente abre en tu celular:
```
https://coomotor-regalos.onrender.com/sistema-regalos/index.html
```

### O crea un QR:
1. Ir a: https://www.qr-code-generator.com/
2. Pegar tu URL
3. Descargar QR
4. Escanear desde celular

---

## ⚠️ IMPORTANTE - Primera Carga

- **Primera vez:** Puede tomar 30-60 segundos (plan gratis)
- **Después:** Será rápida
- **Si no usas la app por 15 minutos:** Se "duerme" y la próxima carga toma 30 segundos
- **Esto es NORMAL en el plan gratis**

---

## 🔄 ACTUALIZAR LA APP

Cuando hagas cambios en tu código:

```bash
git add .
git commit -m "Descripción del cambio"
git push
```

Render detectará el cambio y desplegará automáticamente en 2-3 minutos.

---

## 🆘 SI ALGO NO FUNCIONA

### Ver logs en Render:
1. Ir a tu Web Service en Render
2. Click en "Logs"
3. Ver qué error aparece

### Errores comunes:

**"Cannot connect to database"**
- Verificar firewall de Azure SQL (Paso 4)
- Verificar variables de entorno en Render

**"Application failed to respond"**
- Ver logs en Render
- Verificar que todas las variables estén configuradas

**Página en blanco**
- Esperar 60 segundos (primera carga)
- Refrescar página

---

## 💰 COSTO

- ✅ Render: **$0 USD/mes** (GRATIS)
- ✅ GitHub: **$0 USD/mes** (GRATIS)
- ✅ Dominio .onrender.com: **$0 USD/mes** (GRATIS)
- ✅ HTTPS: **$0 USD/mes** (GRATIS)
- ⚠️ Azure SQL: **$5 USD/mes** (ya lo tienes)

**TOTAL: $0 USD/mes adicionales**

---

## 🎉 ¡LISTO!

Tu aplicación está en línea y puedes acceder desde cualquier dispositivo.

**URL para compartir:**
```
https://coomotor-regalos.onrender.com/sistema-regalos/index.html
```

**Comparte en WhatsApp:**
```
¡Mira el sistema de regalos de Coomotor! 🎁
https://coomotor-regalos.onrender.com/sistema-regalos/index.html
```

---

## 📞 AYUDA

Si necesitas ayuda, revisa:
1. Logs en Render Dashboard
2. Variables de entorno configuradas
3. Firewall de Azure SQL

**Documentación completa:** DESPLIEGUE-GRATIS-RENDER.md
