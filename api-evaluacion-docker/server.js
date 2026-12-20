const express = require('express');

const app = express();
const PORT = process.env.PORT || 3000;
const ENTORNO = process.env.ENTORNO || 'no definido';

app.get('/', (req, res) => {
  res.json({
    nombre: 'Inventario Express',
    descripcion: 'API de evaluación Docker',
    entorno: ENTORNO,
  });
});

app.get('/estado', (req, res) => {
  res.json({
    activo: true,
    servicio: 'inventario',
  });
});

app.listen(PORT, '0.0.0.0', () => {
  console.log(`API Inventario Express ejecutándose en el puerto ${PORT} (entorno: ${ENTORNO})`);
});
