USE txema_gonzalez_sql_schema;

INSERT INTO profesores (nombre, apellido, departamento) VALUES
('Ane', 'Etxebarria', 'Sociología'),
('Maite', 'Agirre', 'Antropología'),
('Nerea', 'Aramburu', 'Historia'),
('Leire', 'Zubizarreta', 'Economía'),
('Irati', 'Mendizabal', 'Ciencia Política');

INSERT INTO cursos (nombre, descripcion, profesor_id) VALUES
('Sociología Urbana', 'Estudio de las dinámicas sociales en entornos urbanos', 1),
('Antropología Cultural', 'Análisis de culturas y costumbres humanas', 2),
('Historia Contemporánea', 'Eventos y procesos desde el siglo XIX hasta hoy', 3),
('Economía Internacional', 'Relaciones económicas entre países y mercados globales', 4),
('Teoría Política Moderna', 'Principales corrientes del pensamiento político moderno', 5);

INSERT INTO estudiantes (nombre, apellido, email, fecha_nacimiento) VALUES
('Emily', 'Johnson', 'emily.johnson@example.com', '2002-04-15'),
('James', 'Smith', 'james.smith@example.com', '2001-08-22'),
('Olivia', 'Brown', 'olivia.brown@example.com', '2003-01-09'),
('William', 'Davis', 'william.davis@example.com', '2000-12-02'),
('Sophia', 'Miller', 'sophia.miller@example.com', '2002-06-30');

INSERT INTO calificaciones (estudiante_id, curso_id, nota, fecha) VALUES
(1, 1, 8.2, '2025-06-10'),
(1, 3, 7.5, '2025-06-12'),
(2, 2, 6.8, '2025-06-13'),
(2, 4, 7.9, '2025-06-15'),
(3, 1, 9.0, '2025-06-16'),
(3, 5, 8.7, '2025-06-18'),
(4, 3, 5.9, '2025-06-20'),
(4, 2, 6.2, '2025-06-21'),
(5, 4, 7.3, '2025-06-22'),
(5, 5, 8.1, '2025-06-23');
