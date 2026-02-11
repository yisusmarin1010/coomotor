# 🔐 Sistema de Recuperación de Contraseña - COOMOTOR

## ✅ Implementación Completada

Se ha implementado un sistema completo de recuperación de contraseña con código de verificación enviado por correo electrónico.

---

## 🎯 Características

### ✅ Proceso en 3 Pasos:
1. **Solicitar Código** - El usuario ingresa su correo
2. **Verificar Código** - Ingresa el código de 6 dígitos recibido por correo
3. **Nueva Contraseña** - Establece una nueva contraseña segura

### 🔒 Seguridad:
- Código de 6 dígitos aleatorio
- Expiración de 15 minutos
- Máximo 3 intentos de verificación
- Validación de fortaleza de contraseña
- Token JWT temporal para cambio de contraseña
- Confirmación por correo después del cambio

---

## 📧 Correos Enviados

### 1. Código de Recuperación
**Asunto:** 🔐 Código de Recuperación de Contraseña - COOMOTOR

**Contenido:**
- Código de 6 dígitos en grande
- Tiempo de expiración (15 minutos)
- Advertencias de seguridad
- Diseño profesional con colores COOMOTOR

### 2. Confirmación de Cambio
**Asunto:** ✅ Contraseña Cambiada Exitosamente - COOMOTOR

**Contenido:**
- Confirmación del cambio
- Advertencia si no fue el usuario
- Botón para iniciar sesión
- Información de contacto

---

## 🚀 Cómo Usar

### Para Usuarios:

1. **Ir a la página de login:**
   ```
   http://localhost:3001/sistema-regalos/auth/login.html
   ```

2. **Hacer clic en "¿Olvidaste tu contraseña?"**

3. **Paso 1 - Ingresar Email:**
   - Escribe tu correo electrónico registrado
   - Haz clic en "Enviar Código"
   - Recibirás un correo con el código de 6 dígitos

4. **Paso 2 - Verificar Código:**
   - Ingresa el código de 6 dígitos
   - Tienes 3 intentos
   - El código expira en 15 minutos
   - Puedes solicitar un nuevo código si es necesario

5. **Paso 3 - Nueva Contraseña:**
   - Ingresa tu nueva contraseña
   - Confirma la contraseña
   - Haz clic en "Cambiar Contraseña"
   - Serás redirigido al login

---

## 🔧 Endpoints API

### 1. Solicitar Código
```
POST /api/auth/recuperar-password/solicitar

Body:
{
  "email": "usuario@gmail.com"
}

Respuesta Exitosa:
{
  "success": true,
  "message": "Código enviado a tu correo electrónico"
}
```

### 2. Verificar Código
```
POST /api/auth/recuperar-password/verificar

Body:
{
  "email": "usuario@gmail.com",
  "codigo": "123456"
}

Respuesta Exitosa:
{
  "success": true,
  "message": "Código verificado correctamente",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

### 3. Cambiar Contraseña
```
POST /api/auth/recuperar-password/cambiar

Body:
{
  "email": "usuario@gmail.com",
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "nuevaPassword": "NuevaPass123!"
}

Respuesta Exitosa:
{
  "success": true,
  "message": "Contraseña cambiada exitosamente"
}
```

---

## 🔒 Validaciones

### Email:
- Formato válido
- Dominios permitidos: gmail.com, hotmail.com, outlook.com, yahoo.com, coomotor.com
- Debe existir en la base de datos
- Cuenta debe estar activa

### Código:
- 6 dígitos numéricos
- Válido por 15 minutos
- Máximo 3 intentos
- Se elimina después de usarse

### Contraseña:
- Mínimo 8 caracteres
- Al menos una mayúscula
- Al menos una minúscula
- Al menos un número
- Al menos un carácter especial (@$!%*?&)

---

## 📊 Flujo del Sistema

```
Usuario olvida contraseña
    ↓
Ingresa email en formulario
    ↓
Sistema verifica que email existe
    ↓
Genera código de 6 dígitos
    ↓
Guarda código en memoria (15 min)
    ↓
Envía código por correo
    ↓
Usuario ingresa código
    ↓
Sistema verifica código
    ↓
Genera token JWT temporal (15 min)
    ↓
Usuario ingresa nueva contraseña
    ↓
Sistema valida fortaleza
    ↓
Actualiza contraseña en BD
    ↓
Elimina código de memoria
    ↓
Envía confirmación por correo
    ↓
Redirige a login
```

---

## 🎨 Interfaz de Usuario

### Indicador de Pasos:
- Muestra visualmente en qué paso está el usuario
- Pasos completados marcados en verde
- Paso actual destacado

### Inputs de Código:
- 6 campos individuales
- Auto-avance al siguiente campo
- Solo acepta números
- Fácil de usar en móvil

### Validación en Tiempo Real:
- Mensajes de error claros
- Alertas de éxito
- Contador de intentos restantes

---

## 🧪 Pruebas

### Prueba Completa:

1. **Solicitar Código:**
   ```
   Email: tu_correo@gmail.com
   ✅ Debe llegar correo con código de 6 dígitos
   ```

2. **Verificar Código:**
   ```
   Código: 123456 (el que recibiste)
   ✅ Debe avanzar al paso 3
   ```

3. **Cambiar Contraseña:**
   ```
   Nueva: MiPassword123!
   Confirmar: MiPassword123!
   ✅ Debe cambiar y redirigir a login
   ✅ Debe llegar correo de confirmación
   ```

4. **Iniciar Sesión:**
   ```
   Email: tu_correo@gmail.com
   Password: MiPassword123!
   ✅ Debe iniciar sesión correctamente
   ```

### Pruebas de Seguridad:

1. **Código Expirado:**
   - Espera 16 minutos
   - Intenta usar el código
   - ❌ Debe rechazar: "El código ha expirado"

2. **Código Incorrecto:**
   - Ingresa código equivocado 3 veces
   - ❌ Debe rechazar: "Demasiados intentos fallidos"

3. **Contraseña Débil:**
   - Intenta: "12345678"
   - ❌ Debe rechazar: "La contraseña debe incluir..."

---

## 📝 Archivos Creados

1. **sistema-regalos/auth/recuperar-password.html**
   - Página de recuperación con 3 pasos
   - Diseño responsive
   - Indicador visual de progreso

2. **sistema-regalos/js/recuperar-password.js**
   - Lógica del frontend
   - Validaciones
   - Manejo de formularios

3. **server.js** (endpoints agregados)
   - POST /api/auth/recuperar-password/solicitar
   - POST /api/auth/recuperar-password/verificar
   - POST /api/auth/recuperar-password/cambiar

4. **sistema-regalos/auth/login.html** (actualizado)
   - Enlace "¿Olvidaste tu contraseña?"

---

## 💾 Almacenamiento

### Códigos de Recuperación:
- Almacenados en memoria (Map)
- No persisten en base de datos
- Se eliminan automáticamente al expirar
- Se eliminan después de usarse

### Estructura:
```javascript
{
  email: {
    codigo: "123456",
    expiracion: 1234567890,
    intentos: 0
  }
}
```

---

## ⚠️ Consideraciones

### Producción:
- Los códigos se almacenan en memoria
- Si el servidor se reinicia, se pierden los códigos
- Para producción, considera usar Redis o base de datos

### Seguridad:
- Los códigos son de un solo uso
- Expiran en 15 minutos
- Máximo 3 intentos de verificación
- Token JWT temporal para cambio

### Correos:
- Requiere configuración SMTP
- Usa la cuenta: coomotorneivasistemaderegalos@gmail.com
- Los correos se envían automáticamente

---

## 🎉 Estado Actual

✅ Sistema completamente funcional
✅ Correos configurados y funcionando
✅ Validaciones implementadas
✅ Interfaz responsive
✅ Seguridad implementada
✅ Documentación completa

---

## 📞 Soporte

Si un usuario tiene problemas:
1. Verificar que el correo esté registrado
2. Revisar carpeta de spam
3. Solicitar nuevo código si expiró
4. Contactar soporte si persiste el problema

---

**¡Sistema de recuperación de contraseña listo y funcionando!** 🎉
