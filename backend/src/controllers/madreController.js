// src/controllers/madreController.js
// CRUD de madres sustitutas
const pool = require('../config/postgres');

// GET /api/madres - Lista todas las madres (usa la vista)
const getMadres = async (req, res) => {
  try {
    const resultado = await pool.query(
      `SELECT * FROM informacionbasicamadre`
    );
    res.json(resultado.rows);
  } catch (error) {
    console.error('Error obteniendo madres:', error);
    res.status(500).json({ mensaje: 'Error al obtener las madres sustitutas.' });
  }
};

// GET /api/madres/:id/ninios - Niños de una madre específica
const getNiniosDeMadre = async (req, res) => {
  const { id } = req.params;
  try {
    const resultado = await pool.query(
      `SELECT * FROM informacionbasicaninios WHERE id_madresustituta = $1`,
      [id]
    );
    res.json(resultado.rows);
  } catch (error) {
    console.error('Error obteniendo niños de madre:', error);
    res.status(500).json({ mensaje: 'Error al obtener los niños.' });
  }
};

// GET /api/madres/:id/vinculos - Historial de vínculos
const getVinculos = async (req, res) => {
  const { id } = req.params;
  try {
    const resultado = await pool.query(
      `SELECT * FROM informacionbasicavinculo WHERE id_madresustituta = $1`,
      [id]
    );
    res.json(resultado.rows);
  } catch (error) {
    console.error('Error obteniendo vínculos:', error);
    res.status(500).json({ mensaje: 'Error al obtener los vínculos.' });
  }
};

// GET /api/madres/:id/redapoyo - Red de apoyo de una madre
const getRedApoyo = async (req, res) => {
  const { id } = req.params;
  try {
    const resultado = await pool.query(
      `SELECT * FROM vista_red_apoyo_basica WHERE fk_madresustituta = $1`,
      [id]
    );
    res.json(resultado.rows);
  } catch (error) {
    console.error('Error obteniendo red de apoyo:', error);
    res.status(500).json({ mensaje: 'Error al obtener la red de apoyo.' });
  }
};

module.exports = { getMadres, getNiniosDeMadre, getVinculos, getRedApoyo };
