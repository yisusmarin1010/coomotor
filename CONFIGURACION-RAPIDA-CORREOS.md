# ⚡ Configuración Rápida de Correos - COOMOTOR

## 🎯 Objetivo
Configurar el servicio de correo para que las notificaciones se envíen automáticamente a los usuarios.

---

## 📋 Paso 1: Obtener Contraseña de Aplicación

### Si usas Outlook/Hotmail:

1. Ve a: https://account.microsoft.com/security
2. Haz clic en "Opciones de seguridad avanzadas"
3. Busca "Contraseñas de aplicación"
4. Haz clic en "Crear una nueva contraseña de aplicación"
5. Copia la contraseña generada (ejemplo: `abcd efgh ijkl mnop`)
6. Guárdala, la necesitarás en el siguiente paso

### Si usas Gmail:

1. Ve a: https://myaccount.google.com/security
2. Activa "Verificación en 2 pasos" (si no está activada)
3. Ve a "Contraseñas de aplicaciones"
4. Selecciona "Correo" y "Otro (nombre personalizado)"
5. Escribe "COOMOTOR"
6. Copia la contraseña generada
7. Guárdala para el siguiente paso
gkch xpnf gouw muzn

---

## 📝 Paso 2: Configurar el Archivo .env

Abre el archivo `.env` en la raíz del proyecto y agrega/actualiza estas líneas:

### Para Outlook/Hotmail:
```env
# Configuración de correo
SMTP_HOST=smtp-mail.outlook.com
SMTP_PORT=587
SMTP_USER=tu_correo@hotmail.com
SMTP_PASS=abcd efgh ijkl mnop

# Opcional: Correos de destino
EMAIL_SOPORTE_GENERAL=soporte@coomotor.com
EMAIL_ADMIN=admin@coomotor.com
```

### Para Gmail:
```env
# Configuración de correo
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=tu_correo@gmail.com
SMTP_PASS=abcdefghijklmnop

# Opcional: Correos de destino
EMAIL_SOPORTE_GENERAL=soporte@coomotor.com
EMAIL_ADMIN=admin@coomotor.com
```

**⚠️ IMPORTANTE:**
- Reemplaza `tu_correo@hotmail.com` con tu correo real
- Reemplaza `abcd efgh ijkl mnop` con la contraseña de aplicación que copiaste
- NO uses tu contraseña normal, usa la contraseña de aplicación

---

## 🔄 Paso 3: Reiniciar el Servidor

Después de configurar el `.env`:

1. Detén el servidor (Ctrl + C en la terminal donde corre)
2. Inicia nuevamente: `npm start`
3. Verifica en la consola que aparezca:
   ```
   ✅ Conexión SMTP verificada exitosamente
   📧 Correo: Disponible
   ```

Si ves esto, ¡está funcionando! ✅

Si ves error de autenticación:
```
❌ Error en conexión SMTP: Authentication unsuccessful
⚠️ Servicio de correo no disponible
```
Revisa que:
- La contraseña de aplicación sea correcta
- El correo sea correcto
- La verificación en 2 pasos esté activa (Gmail)

---

## 🧪 Paso 4: Probar el Sistema

### Prueba 1: Aprobar una Postulación

1. Inicia sesión como admin: `admin@coomotor.com` / `admin123`
2. Ve a "Revisar Postulaciones"
3. Aprueba una postulación
4. Verifica en la consola del servidor:
   ```
   ✅ Notificación de aprobación enviada a usuario@gmail.com
   ```
5. Revisa el correo del usuario

### Prueba 2: Responder un Mensaje

1. Ve a "Mensajes de Contacto"
2. Haz clic en "Responder" en un mensaje
3. Escribe una respuesta
4. Cambia el estado a "Resuelto"
5. Guarda
6. Verifica en la consola:
   ```
   ✅ Notificación de respuesta enviada a usuario@gmail.com
   ```

### Prueba 3: Enviar Alertas de Plazo

Ejecuta el script:
```bash
node cron-alertas-plazo.js
```

Deberías ver:
```
🔔 Iniciando envío de alertas de plazo...
📅 Fecha límite: 15 de diciembre de 2024
⏰ Días restantes: X
👥 Usuarios a notificar: X
✅ [1/X] Alerta enviada a: usuario@gmail.com
```

---

## 🎯 Resumen de Notificaciones Activas

Una vez configurado, el sistema enviará correos automáticamente en estos casos:

| Evento | Cuándo | A quién |
|--------|--------|---------|
| 🎉 Postulación Aprobada | Admin aprueba | Usuario que postuló |
| 📋 Postulación Rechazada | Admin rechaza | Usuario que postuló |
| 💬 Respuesta a Contacto | Admin responde | Usuario que escribió |
| ⏰ Alerta de Plazo | 7, 3, 1 días antes | Usuarios sin postular |
| 🎁 Cambio de Estado Regalo | Estado cambia | Usuario del regalo |

---

## 🔧 Solución de Problemas Comunes

### Error: "Authentication unsuccessful"
**Causa:** Contraseña incorrecta o verificación en 2 pasos no activada
**Solución:** 
1. Genera una nueva contraseña de aplicación
2. Verifica que la verificación en 2 pasos esté activa
3. Copia la contraseña SIN espacios en el .env

### Error: "Connection timeout"
**Causa:** Firewall o antivirus bloqueando
**Solución:**
1. Verifica tu conexión a internet
2. Desactiva temporalmente el antivirus
3. Verifica que el puerto 587 no esté bloqueado

### Los correos llegan a spam
**Solución:**
1. Pide a los usuarios agregar el correo a contactos
2. Usa un correo corporativo verificado
3. Evita palabras como "gratis", "urgente" en exceso

---

## ✅ Checklist de Configuración

- [ ] Contraseña de aplicación generada
- [ ] Archivo .env configurado con SMTP_USER y SMTP_PASS
- [ ] Servidor reiniciado
- [ ] Mensaje "✅ Conexión SMTP verificada" en consola
- [ ] Prueba de aprobación de postulación exitosa
- [ ] Prueba de respuesta a contacto exitosa
- [ ] Script de alertas probado

---

## 📞 ¿Necesitas Ayuda?

Si después de seguir estos pasos sigues teniendo problemas:

1. Revisa los logs del servidor en la consola
2. Verifica que el archivo .env esté en la raíz del proyecto
3. Asegúrate de que no haya espacios extra en las credenciales
4. Prueba con otro correo electrónico

---

## 🎉 ¡Listo!

Una vez configurado, el sistema funcionará automáticamente. Los usuarios recibirán notificaciones por correo en cada etapa importante del proceso de regalos navideños.

**Recuerda:** El servicio de correo es opcional. Si no está configurado, el sistema seguirá funcionando normalmente, solo que sin enviar notificaciones por email.
