// src/controllers/authController.js
const pool = require("../config/postgres");
const bcrypt = require("bcryptjs");
const jwt = require("jsonwebtoken");
const LogSesion = require("../models/LogSesion");

const login = async (req, res) => {
  const { numero_identificacion, contrasenia, tipo_usuario } = req.body;

  console.log("=== LOGIN INTENTO ===");
  console.log("Cédula:", numero_identificacion);
  console.log("Tipo:", tipo_usuario);

  if (!numero_identificacion || !contrasenia || !tipo_usuario) {
    return res
      .status(400)
      .json({ mensaje: "Todos los campos son obligatorios." });
  }

  try {
    console.log("Ejecutando query...");
    const resultado = await pool.query(
      `SELECT u.id_usuario, u.contrasenia, u.fk_estado,
              p.nombre_completo, p.apellido_completo, p.numero_identificacion
       FROM usuario u
       INNER JOIN persona p ON u.fk_persona = p.id_persona
       WHERE p.numero_identificacion = $1 AND u.fk_estado = 1`,
      [numero_identificacion],
    );

    console.log("Filas encontradas:", resultado.rows.length);

    if (resultado.rows.length === 0) {
      return res
        .status(401)
        .json({ mensaje: "Usuario no encontrado o inactivo." });
    }

    const usuario = resultado.rows[0];
    const passwordValida = contrasenia === usuario.contrasenia;

    console.log("Password válida:", passwordValida);

    if (!passwordValida) {
      return res.status(401).json({ mensaje: "Contraseña incorrecta." });
    }

    const token = jwt.sign(
      {
        id_usuario: usuario.id_usuario,
        numero_identificacion: usuario.numero_identificacion,
        nombre: `${usuario.nombre_completo} ${usuario.apellido_completo}`,
        tipo_usuario,
      },
      process.env.JWT_SECRET,
      { expiresIn: process.env.JWT_EXPIRES_IN },
    );

    try {
      await Promise.race([
        LogSesion.create({
          usuario: `${usuario.nombre_completo} ${usuario.apellido_completo}`,
          numero_identificacion,
          tipo_usuario,
          accion: "LOGIN",
          ip: req.ip,
        }),
        new Promise((_, reject) =>
          setTimeout(() => reject(new Error("timeout")), 1000),
        ),
      ]);
    } catch (mongoError) {
      // MongoDB no disponible
    }

    res.json({
      mensaje: "Login exitoso",
      token,
      usuario: {
        nombre: `${usuario.nombre_completo} ${usuario.apellido_completo}`,
        numero_identificacion: usuario.numero_identificacion,
        tipo_usuario,
      },
    });
  } catch (error) {
    console.error("Error detallado en login:", error.message, error.stack);
    res.status(500).json({ mensaje: "Error interno del servidor." });
  }
};

module.exports = { login };
