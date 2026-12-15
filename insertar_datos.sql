-- ============================================================
--  Script de inserción de datos
--  Base de datos: EF202620Valenzuela  (PostgreSQL)
--  Ejecutar DESPUÉS de haber levantado el backend al menos
--  una vez (el backend crea las tablas con ddl-auto=update).
-- ============================================================

-- ------------------------------------------------------------
-- 1) LABORATORIOS DE INNOVACIÓN
-- ------------------------------------------------------------
INSERT INTO laboratorio_innovacion
    (name_lab, type_lab, descripcion_lab, methodology_lab, date_lab, time_lab)
VALUES
    ('AI Solutions Lab',   'IA',           'Laboratorio de soluciones con inteligencia artificial', 'Scrum',           '2024-04-15', '09:30'),
    ('Data Science Lab',   'Data Science', 'Laboratorio de ciencia de datos',                       'CRISP-DM',        '2024-05-22', '11:45'),
    ('Cybersecurity Lab',  'Security',     'Laboratorio de ciberseguridad',                         'Pentesting',      '2024-06-10', '14:15'),
    ('IoT Innovation Lab', 'IA',           'Laboratorio de innovacion en IoT',                      'Design Thinking', '2024-07-05', '16:20'),
    ('Robotics Lab',       'IA',           'Laboratorio de robotica avanzada',                      'Scrum',           '2024-08-12', '08:00'),
    ('Blockchain Lab',     'Security',     'Laboratorio de tecnologias blockchain',                 'Kanban',          '2024-09-03', '10:30');

-- ------------------------------------------------------------
-- 2) USUARIO ADICIONAL (contraseña = 123456, BCrypt)
--    El usuario 'recoba' ya lo crea el DataLoader del backend.
--    Este inserta un usuario 'admin' con rol ADMINISTRADOR.
-- ------------------------------------------------------------
INSERT INTO users (username, password, enabled)
VALUES ('admin', '$2b$10$LnTgvByFcLsgT0jkucNua.NNw3UyielbLZJ/qEEFRuSN9Bg2ng.1y', true)
ON CONFLICT (username) DO NOTHING;

INSERT INTO roles (rol, user_id)
SELECT 'ADMINISTRADOR', id FROM users WHERE username = 'admin'
ON CONFLICT (user_id, rol) DO NOTHING;

-- ------------------------------------------------------------
-- Verificación
-- ------------------------------------------------------------
SELECT id_lab, name_lab, type_lab, date_lab, time_lab FROM laboratorio_innovacion ORDER BY id_lab;
SELECT u.username, r.rol FROM users u JOIN roles r ON r.user_id = u.id ORDER BY u.username;
