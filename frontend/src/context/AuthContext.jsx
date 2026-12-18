import { createContext, useContext, useState } from 'react';

const AuthContext = createContext(null);

const fakeUsers = {
  employee: { name: 'Bhavani', role: 'employee' },
  manager: { name: 'Rahul', role: 'manager' },
  admin: { name: 'Admin', role: 'admin' },
};

export function AuthProvider({ children }) {
  const [user, setUser] = useState(null); // null means nobody is logged in

  function login(role) {
    setUser(fakeUsers[role]);
  }

  function logout() {
    setUser(null);
  }

  return (
    <AuthContext.Provider value={{ user, login, logout }}>
      {children}
    </AuthContext.Provider>
  );
}

export function useAuth() {
  return useContext(AuthContext);
}