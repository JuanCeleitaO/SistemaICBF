// src/services/api.js
// Capa de servicios: toda comunicación con el backend pasa por aquí
import axios from 'axios';

const api = axios.create({
  baseURL: 'http://localhost:3001/api',
  timeout: 10000,
});

// Interceptor: agrega el token JWT a cada petición automáticamente
api.interceptors.request.use((config) => {
  const token = localStorage.getItem('token');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

// Interceptor: si el token expiró, redirige al login
api.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401 || error.response?.status === 403) {
      localStorage.removeItem('token');
      localStorage.removeItem('usuario');
      window.location.href = '/login';
    }
    return Promise.reject(error);
  }
);

// =============================================
// AUTH
// =============================================
export const authService = {
  login: (datos) => api.post('/auth/login', datos),
};

// =============================================
// NIÑOS
// =============================================
export const ninioService = {
  getAll: () => api.get('/ninios'),
  getById: (id) => api.get(`/ninios/${id}`),
  getCitas: (id) => api.get(`/ninios/${id}/citas`),
  getMedicamentos: (id) => api.get(`/ninios/${id}/medicamentos`),
  getActividades: (id) => api.get(`/ninios/${id}/actividades`),
  getComportamiento: (id) => api.get(`/ninios/${id}/comportamiento`),
  registrarCita: (id, datos) => api.post(`/ninios/${id}/citas`, datos),
  registrarMedicamento: (id, datos) => api.post(`/ninios/${id}/medicamentos`, datos),
  registrarComportamiento: (id, datos) => api.post(`/ninios/${id}/comportamiento`, datos),
  registrarActividad: (id, datos) => api.post(`/ninios/${id}/actividades`, datos),
};

// =============================================
// MADRES SUSTITUTAS
// =============================================
export const madreService = {
  getAll: () => api.get('/madres'),
  getNinios: (id) => api.get(`/madres/${id}/ninios`),
  getVinculos: (id) => api.get(`/madres/${id}/vinculos`),
  getRedApoyo: (id) => api.get(`/madres/${id}/redapoyo`),
};

// =============================================
// LOGS (MongoDB - solo admin)
// =============================================
export const logService = {
  getAll: () => api.get('/logs'),
  getPorUsuario: (identificacion) => api.get(`/logs/usuario/${identificacion}`),
};

export default api;
