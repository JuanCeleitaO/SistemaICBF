// src/routes/logRoutes.js
const express = require('express');
const router = express.Router();
const { verificarToken, soloAdmin } = require('../middleware/auth');
const { getLogs, getLogsPorUsuario } = require('../controllers/logController');

router.use(verificarToken);
router.use(soloAdmin);

router.get('/', getLogs);
router.get('/usuario/:identificacion', getLogsPorUsuario);

module.exports = router;
