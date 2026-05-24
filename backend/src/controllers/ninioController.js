// src/controllers/ninioController.js
const pool = require("../config/postgres");

// Función auxiliar: obtener id_ninio a partir de la cédula
const getIdNinio = async (cedula) => {
  const res = await pool.query(
    `SELECT n.id_ninio FROM ninio n
     INNER JOIN persona p ON n.fk_persona = p.id_persona
     WHERE p.numero_identificacion = $1`,
    [cedula],
  );
  if (res.rows.length === 0) return null;
  return res.rows[0].id_ninio;
};

// GET /api/ninios
const getNinios = async (req, res) => {
  try {
    const resultado = await pool.query(
      `SELECT * FROM informacionbasicaninios ORDER BY "Nombre Completo"`,
    );
    res.json(resultado.rows);
  } catch (error) {
    console.error("Error obteniendo niños:", error);
    res.status(500).json({ mensaje: "Error al obtener los niños." });
  }
};

// GET /api/ninios/:cedula
const getNinioPorId = async (req, res) => {
  const { id } = req.params;
  try {
    const resultado = await pool.query(
      `SELECT n.*, p.nombre_completo, p.apellido_completo, p.numero_identificacion,
              p.fecha_nacimiento, p.sexo, p.telefono, p.correo_electronico,
              calcular_edad(p.fecha_nacimiento) as edad,
              funcion_calcularIMC(n.peso, n.estatura) as imc
       FROM ninio n
       INNER JOIN persona p ON n.fk_persona = p.id_persona
       WHERE p.numero_identificacion = $1`,
      [id],
    );
    if (resultado.rows.length === 0) {
      return res.status(404).json({ mensaje: "Niño no encontrado." });
    }
    res.json(resultado.rows[0]);
  } catch (error) {
    console.error("Error obteniendo niño:", error);
    res.status(500).json({ mensaje: "Error al obtener el niño." });
  }
};

// GET /api/ninios/:cedula/citas
const getCitasNinio = async (req, res) => {
  const { id } = req.params;
  try {
    const idNinio = await getIdNinio(id);
    if (!idNinio)
      return res.status(404).json({ mensaje: "Niño no encontrado." });

    const resultado = await pool.query(
      `SELECT c.*, te.nombre_especialidad, t.nombre_estado
       FROM citasmedicas c
       LEFT JOIN tipoespecialidad te ON c.fk_especialidad = te.id_especialidad
       LEFT JOIN tipoestado t ON c.fk_estado = t.id_tipoestado
       WHERE c.fk_ninio = $1
       ORDER BY c.fecha_cita DESC`,
      [idNinio],
    );
    res.json(resultado.rows);
  } catch (error) {
    console.error("Error obteniendo citas:", error);
    res.status(500).json({ mensaje: "Error al obtener las citas." });
  }
};

// GET /api/ninios/:cedula/medicamentos
const getMedicamentosNinio = async (req, res) => {
  const { id } = req.params;
  try {
    const idNinio = await getIdNinio(id);
    if (!idNinio)
      return res.status(404).json({ mensaje: "Niño no encontrado." });

    const resultado = await pool.query(
      `SELECT m.*, t.nombre_estado,
              calcular_dias(m.fecha_inicio, m.fecha_final) as dias_tratamiento
       FROM medicamentos m
       LEFT JOIN tipoestado t ON m.fk_estado = t.id_tipoestado
       WHERE m.fk_ninio = $1
       ORDER BY m.fecha_inicio DESC`,
      [idNinio],
    );
    res.json(resultado.rows);
  } catch (error) {
    console.error("Error obteniendo medicamentos:", error);
    res.status(500).json({ mensaje: "Error al obtener los medicamentos." });
  }
};

// GET /api/ninios/:cedula/actividades
const getActividadesNinio = async (req, res) => {
  const { id } = req.params;
  try {
    const idNinio = await getIdNinio(id);
    if (!idNinio)
      return res.status(404).json({ mensaje: "Niño no encontrado." });

    const resultado = await pool.query(
      `SELECT a.*, ar.nombre_actividadrealizada, ta.nombre_actividad, t.nombre_estado
       FROM actividades a
       LEFT JOIN actividadrealizada ar ON a.fk_actividadrealizada = ar.id_actividadrealizada
       LEFT JOIN tipoactividad ta ON ar.fk_tipoactividad = ta.id_tipoactividad
       LEFT JOIN tipoestado t ON a.fk_estado = t.id_tipoestado
       WHERE a.fk_ninio = $1
       ORDER BY a.fecha_inicio DESC`,
      [idNinio],
    );
    res.json(resultado.rows);
  } catch (error) {
    console.error("Error obteniendo actividades:", error);
    res.status(500).json({ mensaje: "Error al obtener las actividades." });
  }
};

// GET /api/ninios/:cedula/comportamiento
const getComportamientoNinio = async (req, res) => {
  const { id } = req.params;
  try {
    const idNinio = await getIdNinio(id);
    if (!idNinio)
      return res.status(404).json({ mensaje: "Niño no encontrado." });

    const resultado = await pool.query(
      `SELECT * FROM comportamiento
       WHERE fk_ninio = $1
       ORDER BY fecha_registro DESC`,
      [idNinio],
    );
    res.json(resultado.rows);
  } catch (error) {
    console.error("Error obteniendo comportamiento:", error);
    res.status(500).json({ mensaje: "Error al obtener el comportamiento." });
  }
};

// POST /api/ninios/:cedula/citas
const registrarCita = async (req, res) => {
  const { id } = req.params;
  const {
    fecha_cita,
    nombre_doctor,
    descripcion,
    observaciones,
    asitio,
    fk_especialidad,
  } = req.body;
  try {
    const idNinio = await getIdNinio(id);
    if (!idNinio)
      return res.status(404).json({ mensaje: "Niño no encontrado." });

    await pool.query(`CALL insertar_citamedica($1, $2, $3, $4, $5, $6, $7)`, [
      fecha_cita,
      nombre_doctor,
      descripcion,
      observaciones,
      asitio,
      idNinio,
      fk_especialidad,
    ]);
    res.status(201).json({ mensaje: "Cita registrada exitosamente." });
  } catch (error) {
    console.error("Error registrando cita:", error);
    res.status(500).json({ mensaje: "Error al registrar la cita." });
  }
};

// POST /api/ninios/:cedula/medicamentos
const registrarMedicamento = async (req, res) => {
  const { id } = req.params;
  const {
    nombre,
    descripcion,
    dosificacion,
    frecuencia,
    fecha_inicio,
    fecha_final,
    observaciones,
  } = req.body;
  try {
    const idNinio = await getIdNinio(id);
    if (!idNinio)
      return res.status(404).json({ mensaje: "Niño no encontrado." });

    await pool.query(
      `CALL insertar_medicamento($1, $2, $3, $4, $5, $6, $7, $8)`,
      [
        nombre,
        descripcion,
        dosificacion,
        frecuencia,
        fecha_inicio,
        fecha_final,
        observaciones,
        idNinio,
      ],
    );
    res.status(201).json({ mensaje: "Medicamento registrado exitosamente." });
  } catch (error) {
    console.error("Error registrando medicamento:", error);
    res.status(500).json({ mensaje: "Error al registrar el medicamento." });
  }
};

// POST /api/ninios/:cedula/comportamiento
const registrarComportamiento = async (req, res) => {
  const { id } = req.params;
  const { fecha_registro, descripcion, observaciones } = req.body;
  try {
    const idNinio = await getIdNinio(id);
    if (!idNinio)
      return res.status(404).json({ mensaje: "Niño no encontrado." });

    await pool.query(`CALL insertar_comportamiento($1, $2, $3, $4)`, [
      fecha_registro,
      descripcion,
      observaciones,
      idNinio,
    ]);
    res
      .status(201)
      .json({ mensaje: "Comportamiento registrado exitosamente." });
  } catch (error) {
    console.error("Error registrando comportamiento:", error);
    res.status(500).json({ mensaje: "Error al registrar el comportamiento." });
  }
};

// POST /api/ninios/:cedula/actividades
const registrarActividad = async (req, res) => {
  const { id } = req.params;
  const {
    fk_actividadrealizada,
    fecha_inicio,
    nombre_encargado,
    descripcion,
    observaciones,
  } = req.body;
  try {
    const idNinio = await getIdNinio(id);
    if (!idNinio)
      return res.status(404).json({ mensaje: "Niño no encontrado." });

    await pool.query(`CALL insertar_actividad($1, $2, $3, $4, $5, $6)`, [
      fk_actividadrealizada,
      fecha_inicio,
      nombre_encargado,
      descripcion,
      observaciones,
      idNinio,
    ]);
    res.status(201).json({ mensaje: "Actividad registrada exitosamente." });
  } catch (error) {
    console.error("Error registrando actividad:", error);
    res.status(500).json({ mensaje: "Error al registrar la actividad." });
  }
};

module.exports = {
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
};
