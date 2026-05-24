// src/context/AuthContext.jsx
// Estado global de autenticación compartido en toda la app
import { createContext, useContext, useState } from 'react';

const AuthContext = createContext(null);

export const AuthProvider = ({ children }) => {
  const [usuario, setUsuario] = useState(() => {
    const guardado = localStorage.getItem('usuario');
    return guardado ? JSON.parse(guardado) : null;
  });

  const login = (datosUsuario, token) => {
    localStorage.setItem('token', token);
    localStorage.setItem('usuario', JSON.stringify(datosUsuario));
    setUsuario(datosUsuario);
  };

  const logout = () => {
    localStorage.removeItem('token');
    localStorage.removeItem('usuario');
    setUsuario(null);
  };

  const esAdmin = () => usuario?.tipo_usuario === 'admin';
  const esMadre = () => usuario?.tipo_usuario === 'madresustituta';

  return (
    <AuthContext.Provider value={{ usuario, login, logout, esAdmin, esMadre }}>
      {children}
    </AuthContext.Provider>
  );
};

export const useAuth = () => useContext(AuthContext);
