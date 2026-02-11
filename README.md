# 🎄 COOMOTOR - Sistema de Regalos Navideños

Sistema web para la gestión de regalos navideños para empleados y conductores de COOMOTOR, empresa de transporte colombiana con más de 60 años de experiencia.

## 🚀 Características Principales

- **Sistema de Autenticación**: Login y registro para empleados/conductores
- **Panel de Empleados**: Registro de hijos y postulación para regalos
- **Panel de Administrador**: Gestión completa del sistema y aprobación de postulaciones
- **Sistema de Contacto**: Formulario para quejas, sugerencias y consultas
- **Base de Datos**: Azure SQL Database en la nube
- **Diseño Responsive**: Funciona en móviles, tablets y desktop
- **Tema Navideño**: Diseño festivo con branding de COOMOTOR

## 🛠️ Tecnologías Utilizadas

- **Backend**: Node.js + Express.js
- **Base de Datos**: Azure SQL Database
- **Frontend**: HTML5, CSS3, JavaScript (Vanilla)
- **Autenticación**: JWT + bcrypt
- **Correos**: Nodemailer (opcional)
- **Seguridad**: Helmet, CORS, Rate Limiting

## 📁 Estructura del Proyecto

```
mi_aplicativo_web/
├── sistema-regalos/           # Aplicación principal
│   ├── index.html            # Página principal
│   ├── auth/                 # Autenticación
│   │   ├── login.html
│   │   └── registro.html
│   ├── dashboards/           # Paneles de usuario
│   │   ├── empleado.html
│   │   └── admin.html
│   ├── contacto.html         # Formulario de contacto
│   ├── css/                  # Estilos
│   └── js/                   # Scripts JavaScript
├── server.js                 # Servidor API
├── email-service.js          # Servicio de correos
├── .env                      # Variables de entorno
├── package.json              # Dependencias
└── README.md                 # Este archivo
```

## 🚀 Instalación y Configuración

### 1. Clonar el Repositorio
```bash
git clone [url-del-repositorio]
cd mi_aplicativo_web
```

### 2. Instalar Dependencias
```bash
npm install
```

### 3. Configurar Variables de Entorno
Crear archivo `.env` con:
```env
# Base de datos Azure SQL
DB_SERVER=tu_servidor.database.windows.net
DB_DATABASE=tu_base_de_datos
DB_USER=tu_usuario
DB_PASSWORD=tu_contraseña

# JWT Secret
JWT_SECRET=tu_jwt_secret_super_seguro

# Puerto del servidor
PORT=3001

# Configuración de correo (opcional)
SMTP_HOST=smtp-mail.outlook.com
SMTP_PORT=587
SMTP_USER=tu_email@hotmail.com
SMTP_PASS=tu_contraseña_de_aplicacion
```

### 4. Iniciar el Servidor
```bash
npm start
# o
node server.js
```

## 🌐 URLs del Sistema

- **Página Principal**: http://localhost:3001/sistema-regalos/
- **Login**: http://localhost:3001/sistema-regalos/auth/login.html
- **Registro**: http://localhost:3001/sistema-regalos/auth/registro.html
- **Panel Empleado**: http://localhost:3001/sistema-regalos/dashboards/empleado.html
- **Panel Admin**: http://localhost:3001/sistema-regalos/dashboards/admin.html
- **Contacto**: http://localhost:3001/sistema-regalos/contacto.html
- **API Health**: http://localhost:3001/api/health

## 👥 Usuarios de Prueba

### Administrador
- **Email**: admin@coomotor.com
- **Contraseña**: admin123

### Empleado
- **Email**: empleado@coomotor.com
- **Contraseña**: empleado123

## 🎯 Funcionalidades por Rol

### 👨‍💼 Empleados/Conductores
- Registro en el sistema con datos laborales
- Registro de hijos menores de 12 años
- Postulación para regalos navideños
- Seguimiento del estado de postulaciones
- Envío de mensajes de contacto

### 🛡️ Administradores
- Gestión completa de usuarios
- Aprobación/rechazo de postulaciones
- Gestión de estados de regalos
- Visualización de estadísticas
- Gestión de mensajes de contacto
- Panel de control completo

## 📊 Base de Datos

El sistema utiliza Azure SQL Database con las siguientes tablas principales:
- `usuarios` - Información de empleados y administradores
- `hijos` - Registro de hijos de empleados
- `postulaciones_hijos` - Postulaciones para regalos
- `contactos` - Mensajes de contacto y quejas

## 🔒 Seguridad

- Autenticación JWT con tokens seguros
- Contraseñas hasheadas con bcrypt
- Validación de datos en frontend y backend
- Rate limiting para prevenir ataques
- Headers de seguridad con Helmet
- CORS configurado correctamente

## 📧 Sistema de Correos

El sistema incluye notificaciones por correo electrónico (opcional):
- Confirmación de registro
- Notificaciones de estado de postulaciones
- Respuestas automáticas a contactos

## 🎨 Diseño

- **Tema**: Navideño con colores rojo, verde y dorado
- **Branding**: COOMOTOR con más de 60 años de experiencia
- **Responsive**: Adaptable a todos los dispositivos
- **Accesibilidad**: Cumple estándares web
- **UX**: Interfaz intuitiva y fácil de usar

## 🚌 Tipos de Conductores

El sistema maneja diferentes tipos de conductores:
- **Carretera**: Con subtipos (nómina, servicio básico, seguridad social)
- **Distancia Corta**: Rutas urbanas cortas
- **Urbanos**: Transporte urbano regular
- **Furgones**: Con subtipos (nómina, seguridad social)

## 📞 Soporte

Para soporte técnico o consultas sobre el sistema:
- **Formulario de contacto**: Disponible en la aplicación
- **Panel de administrador**: Para gestión interna

## 📝 Licencia

Este proyecto es propiedad de COOMOTOR y está destinado para uso interno de la empresa.

---

**🎄 ¡Feliz Navidad y próspero año nuevo desde COOMOTOR!**