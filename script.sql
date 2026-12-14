-- =====================================================================
-- Base de datos para la API de multiplicación de matrices (PostgreSQL)
-- =====================================================================
-- En servicios gestionados (Render, Neon, Railway) la base suele venir creada.
-- En ese caso conéctate a ella y ejecuta desde la sección "Tabla".
CREATE DATABASE matrices_db;
\c matrices_db

-- Tabla
DROP TABLE IF EXISTS usuarios;

CREATE TABLE usuarios (
    id              SERIAL PRIMARY KEY,
    username        VARCHAR(50)  NOT NULL UNIQUE,
    password_hash   VARCHAR(100) NOT NULL,          -- hash bcrypt, nunca la clave en texto plano
    nombre_completo VARCHAR(100) NOT NULL,
    creado_en       TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Usuarios de prueba
--   alumno  / Alumno2026!
--   docente / Docente2026!
INSERT INTO usuarios (username, password_hash, nombre_completo) VALUES
('alumno',  '$2b$12$npBlYPSBJChe8qE4umUf9.LS2NXJqBzCmea57SaA2yBMOHi8XHHvu', 'Alumno de Prueba'),
('docente', '$2b$12$jDhRnqyv366VeM0NX5zoq.XeFup66zCXoOvdXImEwisI76z4zdhM.', 'Docente Evaluador');

SELECT id, username, nombre_completo, creado_en FROM usuarios;
