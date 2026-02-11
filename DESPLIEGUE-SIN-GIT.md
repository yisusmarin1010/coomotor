# 🚀 DESPLIEGUE SIN GIT (Súper Fácil)

## ✅ No necesitas instalar nada - Solo tu navegador

---

## OPCIÓN 1: RENDER CON ZIP (MÁS FÁCIL) ⭐

### PASO 1: Crear archivo ZIP (2 minutos)

1. **Cerrar VS Code** (importante)

2. **Ir a la carpeta del proyecto:**
   ```
   C:\Users\gestion.humana\Pictures\mi_aplicativo_web
   ```

3. **Seleccionar TODOS los archivos y carpetas** (Ctrl + A)
   - EXCEPTO: `node_modules` (si existe, no incluirlo)

4. **Click derecho** → **Enviar a** → **Carpeta comprimida (ZIP)**

5. **Nombrar el archivo:** `coomotor-regalos.zip`

✅ ¡ZIP creado!

---

### PASO 2: Subir a GitHub sin Git (5 minutos)

1. **Ir a:** https://github.com

2. **Crear cuenta** (si no tienes) o **Iniciar sesión**

3. **Click en "New"** (botón verde arriba a la derecha)

4. **Configurar repositorio:**
   - Repository name: `coomotor-regalos`
   - Public (seleccionar)
   - NO marcar "Add a README file"
   - Click "Create repository"

5. **En la página que aparece:**
   - Click en "uploading an existing file"
   - Arrastrar tu archivo `coomotor-regalos.zip`
   - O click "choose your files" y seleccionar el ZIP
   - Esperar que suba (puede tomar 2-3 minutos)

6. **Una vez subido:**
   - Click en el archivo ZIP
   - Click en "Extract" o descargar y extraer
   - O simplemente continuar (Render puede trabajar con el ZIP)

✅ ¡Código en GitHub!

---

### PASO 3: Desplegar en Render (5 minutos)

1. **Ir a:** https://render.com

2. **Click:** "Get Started for Free"

3. **Registrarse con GitHub** (más fácil)

4. **Autorizar Render**

5. **Dashboard → "New +" → "Web Service"**

6. **Conectar repositorio:** `coomotor-regalos`

7. **Configurar:**
   - Name: `coomotor-regalos`
   - Region: `Oregon (US West)`
   - Branch: `main`
   - Runtime: `Node`
   - Build Command: `npm install`
   - Start Command: `npm start`
   - Instance Type: `Free`

8. **Click "Advanced"** para variables de entorno

9. **Agregar estas variables** (una por una):

```
DB_SERVER
coomotorneiva.database.windows.net

DB_DATABASE
coomotor_regalos

DB_USER
admincoomotor

DB_PASSWORD
[TU_PASSWORD_DE_AZURE]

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

10. **Click "Create Web Service"**

11. **Esperar 3-5 minutos** (ver logs)

✅ ¡Desplegado!

---

### PASO 4: Configurar Azure SQL (3 minutos)

1. **Ir a:** https://portal.azure.com

2. **Buscar:** `coomotor_regalos`

3. **Click:** "Networking" o "Firewalls and virtual networks"

4. **Activar:** "Allow Azure services..." = ON

5. **Agregar regla:**
   - Rule name: `Render`
   - Start IP: `0.0.0.0`
   - End IP: `255.255.255.255`

6. **Click "Save"**

✅ ¡Configurado!

---

### PASO 5: ¡Probar!

**Tu URL:**
```
https://coomotor-regalos.onrender.com/sistema-regalos/index.html
```

**Esperar 30-60 segundos** en la primera carga (plan gratis)

✅ ¡Funcionando!

---

## OPCIÓN 2: RAILWAY (Aún más fácil) ⭐⭐⭐

Railway permite desplegar sin GitHub, directamente desde tu computadora.

### PASO 1: Crear cuenta en Railway

1. **Ir a:** https://railway.app

2. **Click:** "Start a New Project"

3. **Registrarse con email** (no necesita GitHub)

4. **Verificar email**

✅ ¡Cuenta creada!

---

### PASO 2: Instalar Railway CLI (Opcional)

Si quieres usar Railway CLI:

1. **Descargar:** https://railway.app/cli

2. **Instalar** el ejecutable

3. **Abrir terminal** en tu proyecto

4. **Ejecutar:**
```bash
railway login
railway init
railway up
```

---

### PASO 3: Desplegar desde Dashboard (Sin CLI)

1. **Railway Dashboard**

2. **"New Project"** → **"Deploy from GitHub repo"**

3. **O usar "Empty Project"** y configurar manualmente

4. **Agregar variables de entorno** (igual que Render)

5. **Deploy**

✅ ¡Listo!

---

## OPCIÓN 3: VERCEL (Solo Frontend)

Si solo quieres probar el frontend sin backend:

1. **Ir a:** https://vercel.com

2. **Registrarse**

3. **Arrastrar carpeta** `sistema-regalos`

4. **Deploy**

⚠️ Nota: Esto solo despliega el frontend, el backend seguiría en localhost.

---

## 🎯 RECOMENDACIÓN

**Usa OPCIÓN 1 (Render con ZIP)** - Es la más completa y fácil sin Git.

---

## 📱 RESULTADO FINAL

**URL para compartir:**
```
https://coomotor-regalos.onrender.com/sistema-regalos/index.html
```

**Accesible desde:**
- ✅ Celular
- ✅ Tablet
- ✅ Computadora
- ✅ Cualquier dispositivo

---

## 💰 COSTO

**$0 USD/mes** (100% GRATIS)

---

## ⚠️ IMPORTANTE

- Primera carga: 30-60 segundos
- Después: Rápida
- Se "duerme" después de 15 min sin uso
- Es NORMAL en plan gratis

---

## 🆘 AYUDA

Si tienes problemas:
1. Ver logs en Render Dashboard
2. Verificar variables de entorno
3. Confirmar firewall de Azure SQL

---

¡Éxito! 🚀
