# 🧪 Guía de Prueba: Gestión de Usuarios

## ✅ Estado Actual del Sistema
- ✅ Servidor corriendo en puerto 3001
- ✅ Base de datos Azure SQL conectada
- ✅ Todos los endpoints funcionando
- ✅ Panel de gestión de usuarios implementado

---

## 📋 Pruebas a Realizar

### 1️⃣ Acceso al Panel de Gestión

**Pasos:**
1. Abre tu navegador
2. Ve a: `http://localhost:3001/sistema-regalos/dashboards/admin.html`
3. Inicia sesión:
   - Email: `admin@coomotor.com`
   - Contraseña: `admin123`

**Resultado Esperado:**
- ✅ Debes ver el panel administrativo
- ✅ Debes ver estadísticas en la parte superior
- ✅ Debes ver tarjetas de acciones rápidas

---

### 2️⃣ Abrir Gestión de Usuarios

**Pasos:**
1. En el panel principal, busca la tarjeta "Gestionar Usuarios"
2. Haz clic en ella

**Resultado Esperado:**
- ✅ Se abre una nueva sección debajo
- ✅ Ves un campo de búsqueda
- ✅ Ves un dropdown de filtro por estado
- ✅ Ves un botón "Actualizar"
- ✅ Ves una tabla con usuarios

---

### 3️⃣ Probar Filtro por Estado

**Pasos:**
1. Observa el dropdown "Todos los estados"
2. Por defecto debe estar en "Activos"
3. Cambia a "Todos los estados"
4. Cambia a "Inactivos"
5. Cambia a "Suspendidos"
6. Vuelve a "Activos"

**Resultado Esperado:**
- ✅ La tabla se actualiza automáticamente
- ✅ Solo muestra usuarios del estado seleccionado
- ✅ El contador al final muestra la cantidad correcta

**Consola del Navegador (F12):**
```
🔵 Cargando usuarios con filtros: {filtroEstado: "activo", busqueda: ""}
📥 Respuesta del servidor: 200
📊 Datos recibidos: {success: true, data: Array(X)}
✅ Total usuarios recibidos: X
```

---

### 4️⃣ Probar Búsqueda en Tiempo Real

**Pasos:**
1. En el campo de búsqueda, escribe un nombre (ej: "Juan")
2. Observa cómo se filtran los resultados
3. Borra y escribe un correo (ej: "gmail")
4. Borra y escribe una cédula (ej: "1234")

**Resultado Esperado:**
- ✅ Los resultados se filtran mientras escribes
- ✅ La búsqueda funciona en nombres, apellidos, correos y cédulas
- ✅ El contador se actualiza

**Consola del Navegador:**
```
🔍 Después de búsqueda: X usuarios
```

---

### 5️⃣ Ver Detalles de Usuario

**Pasos:**
1. Haz clic en el botón 👁️ (ojo) de cualquier usuario

**Resultado Esperado:**
- ✅ Se abre un modal con información completa
- ✅ Muestra: nombres, apellidos, correo, celular
- ✅ Muestra: tipo y número de documento
- ✅ Muestra: tipo de conductor, estado, fechas
- ✅ Muestra: estadísticas (hijos, postulaciones)

---

### 6️⃣ Editar Usuario

**Pasos:**
1. Haz clic en el botón ✏️ (lápiz) de cualquier usuario
2. Modifica algún campo (ej: teléfono)
3. Haz clic en "Guardar Cambios"

**Resultado Esperado:**
- ✅ Se abre un modal con formulario de edición
- ✅ Los campos están pre-llenados con datos actuales
- ✅ Al guardar, muestra mensaje de éxito
- ✅ El modal se cierra
- ✅ La tabla se actualiza con los nuevos datos

**Validaciones a Probar:**
- ❌ Nombres/Apellidos: Solo letras y espacios
- ❌ Celular: 10 dígitos, debe empezar con 3
- ❌ Correo: Solo dominios permitidos (gmail, hotmail, outlook, yahoo, coomotor)
- ❌ Cédula: 7-10 dígitos

---

### 7️⃣ Cambiar Estado de Usuario

**Pasos:**
1. Encuentra un usuario activo
2. Haz clic en el botón ⏸️ (pausa) para desactivar
3. Confirma la acción
4. Observa que el botón cambia a ▶️ (play)
5. Haz clic en ▶️ para reactivar

**Resultado Esperado:**
- ✅ Aparece confirmación antes de cambiar
- ✅ El estado cambia en la tabla
- ✅ El badge cambia de color
- ✅ El botón cambia de ⏸️ a ▶️ o viceversa
- ✅ Muestra mensaje de éxito

---

### 8️⃣ Eliminar Usuario

**Pasos:**
1. Haz clic en el botón 🗑️ (basura) de cualquier usuario
2. Aparece primera confirmación → Acepta
3. Aparece segunda confirmación → Acepta

**Resultado Esperado:**
- ✅ Aparecen DOS confirmaciones (seguridad)
- ✅ El usuario se marca como "inactivo"
- ✅ Desaparece de la lista si el filtro es "Activos"
- ✅ Muestra mensaje de éxito

**Nota:** No puedes eliminar tu propia cuenta de admin.

---

### 9️⃣ Botón Actualizar

**Pasos:**
1. Haz clic en el botón "Actualizar"

**Resultado Esperado:**
- ✅ La tabla se recarga
- ✅ Se aplican los filtros actuales
- ✅ Muestra los datos más recientes

---

### 🔟 Prueba de Integración Completa

**Escenario:**
1. Filtra por "Activos"
2. Busca un usuario específico
3. Edita su información
4. Desactívalo
5. Cambia filtro a "Inactivos"
6. Verifica que aparece en la lista
7. Reactívalo
8. Cambia filtro a "Activos"
9. Verifica que aparece nuevamente

**Resultado Esperado:**
- ✅ Todos los pasos funcionan correctamente
- ✅ Los filtros se mantienen entre acciones
- ✅ Los datos se actualizan en tiempo real

---

## 🐛 Depuración

### Si no ves usuarios:
1. Abre la consola del navegador (F12)
2. Ve a la pestaña "Console"
3. Busca mensajes de error
4. Verifica que el servidor esté corriendo
5. Verifica que estés logueado como admin

### Si el filtro no funciona:
1. Abre la consola (F12)
2. Busca el mensaje: `🔵 Cargando usuarios con filtros:`
3. Verifica que el parámetro `filtroEstado` tenga el valor correcto
4. Verifica que la respuesta del servidor sea 200

### Si la búsqueda no funciona:
1. Abre la consola (F12)
2. Busca el mensaje: `🔍 Después de búsqueda:`
3. Verifica que el número de usuarios sea correcto

---

## 📊 Endpoints Utilizados

```
GET  /api/admin/empleados?estado=activo    → Listar usuarios
GET  /api/admin/usuarios/:id               → Ver detalles
PUT  /api/admin/usuarios/:id               → Editar usuario
PUT  /api/admin/usuarios/:id/estado        → Cambiar estado
DELETE /api/admin/usuarios/:id             → Eliminar usuario
```

---

## ✅ Checklist de Pruebas

- [ ] Acceso al panel administrativo
- [ ] Apertura de sección de gestión de usuarios
- [ ] Filtro por estado (Activos/Inactivos/Suspendidos/Todos)
- [ ] Búsqueda en tiempo real
- [ ] Ver detalles de usuario
- [ ] Editar usuario con validaciones
- [ ] Desactivar usuario
- [ ] Activar usuario
- [ ] Eliminar usuario (doble confirmación)
- [ ] Botón actualizar
- [ ] Prueba de integración completa

---

## 🎯 Resultado Final

Si todas las pruebas pasan:
- ✅ El sistema de gestión de usuarios está funcionando correctamente
- ✅ Los filtros funcionan
- ✅ La búsqueda funciona
- ✅ Todas las acciones CRUD funcionan
- ✅ Las validaciones funcionan
- ✅ El sistema está listo para producción

---

**¡Éxito!** 🎉
