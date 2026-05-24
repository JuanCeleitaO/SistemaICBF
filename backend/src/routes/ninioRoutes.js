// src/routes/ninioRoutes.js
const express = require('express');
const router = express.Router();
const { verificarToken } = require('../middleware/auth');
const {
  getNinios,
  getNinioPorId,
  getCitasNinio,
  getMedicamentosNinio,
  getActividadesNinio,
  getComportamientoNinio,
  registrarCita,
  registrarMedicamento,
  registrarComportamiento,
  registrarActividad,
} = require('../controllers/ninioController');

// Todas las rutas requieren token
router.use(verificarToken);

router.get('/', getNinios);
router.get('/:id', getNinioPorId);
router.get('/:id/citas', getCitasNinio);
router.get('/:id/medicamentos', getMedicamentosNinio);
router.get('/:id/actividades', getActividadesNinio);
router.get('/:id/comportamiento', getComportamientoNinio);

router.post('/:id/citas', registrarCita);
router.post('/:id/medicamentos', registrarMedicamento);
router.post('/:id/comportamiento', registrarComportamiento);
router.post('/:id/actividades', registrarActividad);

module.exports = router;
