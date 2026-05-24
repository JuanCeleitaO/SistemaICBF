# 🏠 Bienestar Familiar - Sistema ICBF

## Estructura del proyecto

```
bienestarfamiliar/
├── backend/                  ← Node.js + Express (API REST)
│   ├── src/
│   │   ├── config/
│   │   │   ├── postgres.js   ← Conexión PostgreSQL
│   │   │   └── mongodb.js    ← Conexión MongoDB
│   │   ├── controllers/
│   │   │   ├── authController.js    ← Login/Logout
│   │   │   ├── ninioController.js   ← CRUD niños
│   │   │   ├── madreController.js   ← CRUD madres
│   │   │   └── logController.js     ← Logs MongoDB
│   │   ├── middleware/
│   │   │   └── auth.js       ← Verificación JWT
│   │   ├── models/
│   │   │   └── LogSesion.js  ← Modelo MongoDB
│   │   ├── routes/
│   │   │   ├── authRoutes.js
│   │   │   ├── ninioRoutes.js
│   │   │   ├── madreRoutes.js
│   │   │   └── logRoutes.js
│   │   └── index.js          ← Servidor principal
│   ├── .env                  ← Variables de entorno
│   └── package.json
│
└── frontend/                 ← React + Vite + Ant Design
    ├── src/
    │   ├── context/
    │   │   └── AuthContext.jsx   ← Estado global auth
    │   ├── services/
    │   │   └── api.js            ← Llamadas al backend (axios)
    │   ├── components/
    │   │   └── AppLayout.jsx     ← Menú lateral y header
    │   ├── pages/
    │   │   ├── Login.jsx
    │   │   ├── Dashboard.jsx
    │   │   ├── Ninios.jsx
    │   │   ├── NinioDetalle.jsx
    │   │   ├── Madres.jsx
    │   │   └── Logs.jsx          ← Logs de MongoDB
    │   ├── App.jsx               ← Rutas
    │   └── main.jsx
    ├── index.html
    ├── vite.config.js
    └── package.json
```

---

## 🚀 Pasos para ejecutar

### 1. Asegúrate de tener PostgreSQL corriendo
- Abre pgAdmin o psql
- Ejecuta el script `scrip_proyectofinal.sql` si no lo has hecho
- Verifica que la BD `bienestarfamiliar` existe

### 2. Configurar el backend

```bash
cd backend
npm install
```

Abre el archivo `.env` y verifica que los datos de PostgreSQL son correctos:
```
PG_USER=admin
PG_PASSWORD=admin123
PG_DATABASE=bienestarfamiliar
```

Iniciar el backend:
```bash
npm run dev
```

Deberías ver:
```
✅ PostgreSQL conectado correctamente
⚠️  MongoDB no disponible (normal si no lo tienes instalado)
🚀 Servidor corriendo en puerto 3001
```

### 3. Configurar el frontend

```bash
cd frontend
npm install
npm run dev
```

Abre el navegador en: **http://localhost:5173**

### 4. Iniciar sesión

Usa los usuarios creados en el SQL:
- **Cédula:** la de cualquier madre sustituta (ej: `1023456789`)
- **Contraseña:** la que registraste
- **Tipo:** `madresustituta`

Para admin usa el usuario `admin` creado en PostgreSQL.

---

## 📦 Instalar MongoDB (Punto 10 del proyecto)

1. Descarga MongoDB Community: https://www.mongodb.com/try/download/community
2. Instala con las opciones por defecto
3. Activa el servicio: busca "Services" en Windows → MongoDB → Start
4. Reinicia el backend → verás `✅ MongoDB conectado`
5. Los logs de sesión empezarán a guardarse automáticamente

---

## 🏗️ Arquitectura 3 capas (para la sustentación)

```
Capa 1 - Presentación:   React + Vite + Ant Design (frontend/)
Capa 2 - Lógica:         Node.js + Express (backend/src/)
Capa 3 - Datos:          PostgreSQL (BD relacional) + MongoDB (BD NoSQL)
```

## 🔗 Endpoints disponibles

| Método | URL | Descripción |
|--------|-----|-------------|
| POST | /api/auth/login | Iniciar sesión |
| GET | /api/ninios | Lista de niños |
| GET | /api/ninios/:id | Detalle de un niño |
| GET | /api/ninios/:id/citas | Citas del niño |
| POST | /api/ninios/:id/citas | Registrar cita |
| GET | /api/ninios/:id/medicamentos | Medicamentos |
| POST | /api/ninios/:id/medicamentos | Registrar medicamento |
| GET | /api/ninios/:id/comportamiento | Comportamiento |
| POST | /api/ninios/:id/comportamiento | Registrar comportamiento |
| GET | /api/madres | Lista madres sustitutas |
| GET | /api/madres/:id/ninios | Niños de una madre |
| GET | /api/logs | Logs MongoDB (solo admin) |
