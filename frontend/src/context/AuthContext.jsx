// src/context/AuthContext.jsx

import React, { createContext, useState, useContext, useEffect } from "react";
import axios from "axios";
import { jwtDecode } from "jwt-decode";

const AuthContext = createContext({
    user: null,
    token: null,
    isAuthenticated: false,
    loading: true,
    login: () => {},
    logout: () => {},
});

export const AuthProvider = ({ children }) => {
    const [user, setUser] = useState(null);
    const [token, setToken] = useState(() => localStorage.getItem('token'));
    const [loading, setLoading] = useState(true);

    useEffect(() => {
        if (token) {
            try {
                const decodedToken = jwtDecode(token);
                if (decodedToken.exp * 1000 > Date.now()) {
                    axios.defaults.headers.common['Authorization'] = `Bearer ${token}`;

                    // --- CORRECTION DÉFINITIVE ICI ---
                    // Le claim 'authorities' est un tableau qui contient des objets.
                    // Nous devons prendre le premier objet et lire sa propriété 'authority'.
                    // On ajoute aussi une vérification pour éviter les crashs.
                    const role = decodedToken.authorities && decodedToken.authorities.length > 0 
                                 ? decodedToken.authorities[0].authority // Cas standard pour Spring Security
                                 : decodedToken.authorities[0]; // Fallback si c'est juste un tableau de strings

                    setUser({ email: decodedToken.sub, role: role });

                } else {
                    localStorage.removeItem('token');
                    setToken(null);
                }
            } catch (error) {
                console.error("Token invalide ou erreur de décodage", error);
                localStorage.removeItem('token');
                setToken(null);
            }
        }
        setLoading(false);
    }, [token]);

    const login = (newToken) => {
        localStorage.setItem('token', newToken);
        setToken(newToken);
    };

    const logout = () => {
        localStorage.removeItem('token');
        setToken(null);
    };

    const value = { user, token, loading, login, logout, isAuthenticated: !!token };

    return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
};

export const useAuth = () => {
    return useContext(AuthContext);
};