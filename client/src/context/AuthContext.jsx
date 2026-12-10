import { createContext, useMemo, useState } from 'react';
import api from '../services/api';

const AuthContext = createContext(null);

export const AuthProvider = ({ children }) => {
  const [user, setUser] = useState(() => {
    const rawUser = localStorage.getItem('voicecare_user');
    const token = localStorage.getItem('voicecare_token');

    if (rawUser && token) {
      try {
        return JSON.parse(rawUser);
      } catch {
        localStorage.removeItem('voicecare_user');
        localStorage.removeItem('voicecare_token');
      }
    }
    return null;
  });

  const login = async ({ email, password }) => {
    const { data } = await api.post('/auth/login', { email, password });
    const nextUser = data.doctor;

    localStorage.setItem('voicecare_user', JSON.stringify(nextUser));
    localStorage.setItem('voicecare_token', data.token);
    setUser(nextUser);
    return nextUser;
  };

  const register = async (payload) => {
    const { data } = await api.post('/auth/register', payload);
    const nextUser = data.doctor;

    localStorage.setItem('voicecare_user', JSON.stringify(nextUser));
    localStorage.setItem('voicecare_token', data.token);
    setUser(nextUser);
    return nextUser;
  };

  const logout = () => {
    localStorage.removeItem('voicecare_user');
    localStorage.removeItem('voicecare_token');
    setUser(null);
  };

  const value = useMemo(() => ({ user, loading: false, login, register, logout }), [user]);

  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
};

export default AuthContext;
