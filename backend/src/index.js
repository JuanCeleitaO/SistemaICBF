// src/index.js
// Punto de entrada del servidor backend
require("dotenv").config();
const express = require("express");
const cors = require("cors");
const connectMongoDB = require("./config/mongodb");

// Rutas
const authRoutes = require("./routes/authRoutes");
const ninioRoutes = require("./routes/ninioRoutes");
const madreRoutes = require("./routes/madreRoutes");
const logRoutes = require("./routes/logRoutes");

const app = express();
const PORT = process.env.PORT || 3001;

// =============================================
// MIDDLEWARES GLOBALES
// =============================================
app.use(
  cors({
    origin: "*",
    methods: ["GET", "POST", "PUT", "DELETE", "OPTIONS"],
    allowedHeaders: ["Content-Type", "Authorization"],
  }),
);
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// =============================================
// RUTAS DE LA API
// =============================================
app.use("/api/auth", authRoutes);
app.use("/api/ninios", ninioRoutes);
app.use("/api/madres", madreRoutes);
app.use("/api/logs", logRoutes);

// Ruta de estado del servidor
app.get("/api/health", (req, res) => {
  res.json({
    estado: "ok",
    mensaje: "Servidor Bienestar Familiar funcionando",
    timestamp: new Date().toISOString(),
  });
});

// =============================================
// INICIAR SERVIDOR
// =============================================
app.listen(PORT, async () => {
  console.log("\n🚀 ================================");
  console.log(`   Servidor corriendo en puerto ${PORT}`);
  console.log("================================\n");

  // Conectar MongoDB (opcional, no detiene el servidor si falla)
  await connectMongoDB();
});
