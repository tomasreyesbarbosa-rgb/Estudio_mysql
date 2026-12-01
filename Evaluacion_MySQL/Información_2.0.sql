E centro_salud;

-- 1 Empleados (incluye supervisores y distintos tipos)
INSERT INTO empleados (nombre, tipo_empleado, id_supervisor) VALUES
('Carlos Gomez', 'ADMINISTRATIVO', NULL),
('Laura Torres', 'ATS', 1),
('Andres Ruiz', 'AUXILIAR_ENFERMERIA', 1),
('Marta Diaz', 'CELADOR', 2);

-- 2 Medicos (titular, interino y sustituto, con supervisor de empleados)
INSERT INTO medicos (nombre, especialidad, tipo_medico, id_empleado_supervisor) VALUES
('Dr. Juan Perez', 'Medicina General', 'TITULAR', 2),
('Dra. Sofia Lopez', 'Pediatria', 'TITULAR', 2),
('Dr. Mateo Vargas', 'Medicina General', 'SUSTITUTO', 3),
('Dra. Camila Rojas', 'Cardiologia', 'INTERINO', 1);

-- 3 Pacientes (mas de 5 en el primer medico para probar consultas con filtro > 5)
INSERT INTO pacientes (nombre, id_medico_asignado, fecha_atencion) VALUES
('Paciente 1', 1, '2026-11-01'),
('Paciente 2', 1, '2026-11-02'),
('Paciente 3', 1, '2026-11-03'),
('Paciente 4', 1, '2026-11-04'),
('Paciente 5', 1, '2026-11-05'),
('Paciente 6', 1, '2026-11-06'),
('Paciente 7', 2, '2026-11-07'),
('Paciente 8', 2, '2026-11-08'),
('Paciente 9', 3, '2026-11-09'),
('Paciente 10', 4, '2026-11-10');

-- 4 Horarios de consulta por dia de la semana
INSERT INTO horarios_consulta (id_medico, dia_semana, horas_consulta) VALUES
(1, 'Lunes', 4.00),
(1, 'Martes', 5.00),
(1, 'Miercoles', 4.50),
(2, 'Lunes', 6.00),
(2, 'Jueves', 5.50),
(3, 'Viernes', 4.00),
(4, 'Martes', 3.50);

-- 5 Sustituciones (incluye una activa hoy con CURDATE())
INSERT INTO sustituciones (id_medico_sustituto, id_medico_sustituido, fecha_inicio, fecha_fin) VALUES
(3, 1, DATE_SUB(CURDATE(), INTERVAL 2 DAY), DATE_ADD(CURDATE(), INTERVAL 5 DAY)),
(3, 2, '2026-08-01', '2026-08-15');

-- 6 Vacaciones (incluye > 10 disfrutadas y > 20 planificadas para probar filtros)
INSERT INTO vacaciones (id_empleado, id_medico, estado, dias) VALUES
(1, NULL, 'DISFRUTADA', 12),
(2, NULL, 'PLANIFICADA', 22),
(3, NULL, 'DISFRUTADA', 7),
(4, NULL, 'PLANIFICADA', 10),
(NULL, 1, 'PLANIFICADA', 25),
(NULL, 2, 'DISFRUTADA', 15);
