const express = require('express');
const path = require('path');

const app = express();
const PORT = 3000;

// Servir archivos estáticos desde la carpeta sistema-regalos
app.use(express.static(path.join(__dirname, 'sistema-regalos')));

// Ruta principal
app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, 'sistema-regalos', 'index.html'));
});

// Iniciar servidor
app.listen(PORT, () => {
    console.log(`🚀 Servidor frontend iniciado en http://localhost:${PORT}`);
    console.log(`📱 Puedes ver la página en tu navegador`);
    console.log(`🎄 Sistema de Regalos Navideños COOMOTOR - Frontend Only`);
});