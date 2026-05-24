// src/controllers/logController.js
// Consulta de logs guardados en MongoDB
const LogSesion = require('../models/LogSesion');

// GET /api/logs - Ver todos los logs (solo admin)
const getLogs = async (req, res) => {
  try {
    const logs = await LogSesion.find()
      .sort({ fecha: -1 })
      .limit(100);
    res.json(logs);
  } catch (error) {
    res.status(500).json({ mensaje: 'Error al obtener los logs. MongoDB puede no estar disponible.' });
  }
};

// GET /api/logs/usuario/:identificacion - Logs de un usuario específico
const getLogsPorUsuario = async (req, res) => {
  try {
    const logs = await LogSesion.find({
      numero_identificacion: req.params.identificacion
    }).sort({ fecha: -1 });
    res.json(logs);
  } catch (error) {
    res.status(500).json({ mensaje: 'Error al obtener los logs.' });
  }
};

module.exports = { getLogs, getLogsPorUsuario };
