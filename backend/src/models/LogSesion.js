// src/models/LogSesion.js
// Modelo NoSQL para registrar actividad de usuarios (MongoDB)
const mongoose = require('mongoose');

const logSesionSchema = new mongoose.Schema({
  usuario: {
    type: String,
    required: true,
  },
  numero_identificacion: {
    type: String,
    required: true,
  },
  tipo_usuario: {
    type: String,
    enum: ['admin', 'madresustituta', 'parentesco', 'redapoyo'],
    required: true,
  },
  accion: {
    type: String,  // 'LOGIN', 'LOGOUT', 'VER_NINIO', 'REGISTRAR_CITA', etc.
    required: true,
  },
  detalle: {
    type: mongoose.Schema.Types.Mixed,  // JSON libre para cualquier detalle
  },
  ip: String,
  fecha: {
    type: Date,
    default: Date.now,
  },
});

module.exports = mongoose.model('LogSesion', logSesionSchema);
