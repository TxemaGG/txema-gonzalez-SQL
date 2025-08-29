USE txema_gonzalez_sql_schema;

ALTER TABLE cursos
ADD CONSTRAINT fk_cursos_profesor
FOREIGN KEY (profesor_id) REFERENCES profesores(id)
ON DELETE SET NULL ON UPDATE CASCADE;

ALTER TABLE calificaciones
ADD CONSTRAINT fk_calificaciones_estudiante
FOREIGN KEY (estudiante_id) REFERENCES estudiantes(id)
ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE calificaciones
ADD CONSTRAINT fk_calificaciones_curso
FOREIGN KEY (curso_id) REFERENCES cursos(id)
ON DELETE CASCADE ON UPDATE CASCADE;
