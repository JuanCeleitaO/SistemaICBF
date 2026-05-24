// src/config/mongodb.js
// Conexión a MongoDB para logs y auditoría NoSQL
const mongoose = require('mongoose');
require('dotenv').config();

const connectMongoDB = async () => {
  try {
    await mongoose.connect(process.env.MONGO_URI);
    console.log('✅ MongoDB conectado correctamente');
  } catch (error) {
    console.warn('⚠️  MongoDB no disponible:', error.message);
    console.warn('   La app funciona sin MongoDB, pero los logs no se guardarán.');
    console.warn('   Instala MongoDB desde: https://www.mongodb.com/try/download/community');
  }
};

module.exports = connectMongoDB;
