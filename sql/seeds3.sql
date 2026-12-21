-- =====================================================================
-- ADMINISTRADOR DE ROSEMARY
-- Cuenta de administrador para acceder al panel de administración
-- Para entrar en el perfil del administrador
    -- Correo: admin@rosemary.com
    -- Contraseña: Secreta123
-- =====================================================================

USE rosemary;

-- 1. Crear el usuario administrador si todavía no existe
INSERT INTO usuario (nombre, email, password_hash, rol)
SELECT
    'Administrador',
    'admin@rosemary.com',
    '$2a$12$mEDxhXdawa5TbGl5/Ki7reViGUJKO0JjXofx/F3kPcsHusliQDVuK',
    'ADMIN'
    WHERE NOT EXISTS (
    SELECT 1
    FROM usuario
    WHERE email = 'admin@rosemary.com'
);

-- 2. Registrar el usuario en la tabla administrador
INSERT INTO administrador (id_usuario)
SELECT u.id
FROM usuario u
WHERE u.email = 'admin@rosemary.com'
  AND u.rol = 'ADMIN'
  AND NOT EXISTS (
    SELECT 1
    FROM administrador a
    WHERE a.id_usuario = u.id
);

-- 3. Comprobar que se ha creado correctamente
SELECT
    u.id,
    u.nombre,
    u.email,
    u.rol
FROM usuario u
         JOIN administrador a ON u.id = a.id_usuario
WHERE u.email = 'admin@rosemary.com';