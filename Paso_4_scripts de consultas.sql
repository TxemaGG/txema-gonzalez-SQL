USE txema_gonzalez_sql_schema;

-- Nota media de cada profesor
SELECT 
    p.nombre AS nombre_profesor,
    p.apellido AS apellido_profesor,
    ROUND(AVG(ca.nota), 2) AS nota_media
FROM calificaciones ca
JOIN cursos cu ON ca.curso_id = cu.id
JOIN profesores p ON cu.profesor_id = p.id
GROUP BY p.id, p.nombre, p.apellido
ORDER BY nota_media DESC;

-- Mejores calificaciones estudiantes
SELECT 
    e.nombre AS nombre_estudiante,
    e.apellido AS apellido_estudiante,
    MAX(ca.nota) AS mejor_nota
FROM calificaciones ca
JOIN estudiantes e ON ca.estudiante_id = e.id
GROUP BY e.id, e.nombre, e.apellido
ORDER BY mejor_nota DESC;

-- Cursos en los que estan incritos los estudiantes
SELECT 
    cu.nombre AS nombre_curso,
    e.nombre AS nombre_estudiante,
    e.apellido AS apellido_estudiante
FROM calificaciones ca
JOIN estudiantes e ON ca.estudiante_id = e.id
JOIN cursos cu ON ca.curso_id = cu.id
ORDER BY cu.nombre ASC, e.apellido ASC, e.nombre ASC;

-- Informe de los cursos
SELECT 
    cu.nombre AS nombre_curso,
    ROUND(AVG(ca.nota), 2) AS nota_promedio
FROM calificaciones ca
JOIN cursos cu ON ca.curso_id = cu.id
GROUP BY cu.id, cu.nombre
ORDER BY nota_promedio ASC;

-- Cursos en comun estudiante y profesora
SELECT 
    e.nombre AS nombre_estudiante,
    e.apellido AS apellido_estudiante,
    p.nombre AS nombre_profesor,
    p.apellido AS apellido_profesor,
    COUNT(*) AS cursos_en_comun
FROM calificaciones ca
JOIN cursos cu ON ca.curso_id = cu.id
JOIN estudiantes e ON ca.estudiante_id = e.id
JOIN profesores p ON cu.profesor_id = p.id
GROUP BY e.id, p.id
ORDER BY cursos_en_comun DESC
LIMIT 1;
