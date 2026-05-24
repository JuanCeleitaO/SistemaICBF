// src/routes/madreRoutes.js
const express = require('express');
const router = express.Router();
const { verificarToken } = require('../middleware/auth');
const { getMadres, getNiniosDeMadre, getVinculos, getRedApoyo } = require('../controllers/madreController');

router.use(verificarToken);

router.get('/', getMadres);
router.get('/:id/ninios', getNiniosDeMadre);
router.get('/:id/vinculos', getVinculos);
router.get('/:id/redapoyo', getRedApoyo);

module.exports = router;
