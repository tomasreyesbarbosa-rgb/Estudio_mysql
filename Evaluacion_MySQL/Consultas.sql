USE centro_salud;USE centro_salud;

-- 1 Número de pacientes atendidos por cada médico
SELECT m.nombre, COUNT(p.id_paciente) AS pacientes
FROM medicos m
LEFT JOIN pacientes p ON m.id_medico = p.id_medico_asignado
GROUP BY m.id_medico, m.nombre;

-- 2 Total de días de vacaciones planificadas y disfrutadas por cada empleado
SELECT e.nombre, v.estado, SUM(v.dias) AS dias
FROM empleados e
JOIN vacaciones v ON e.id_empleado = v.id_empleado
GROUP BY e.id_empleado, e.nombre, v.estado;

-- 3 Médicos con mayor cantidad de horas de consulta en la semana
SELECT m.nombre, SUM(h.horas_consulta) AS horas
FROM medicos m
JOIN horarios_consulta h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre
ORDER BY horas DESC;

-- 4 Número de sustituciones realizadas por cada médico sustituto
SELECT m.nombre, COUNT(s.id_sustitucion) AS sustituciones
FROM medicos m
JOIN sustituciones s ON m.id_medico = s.id_medico_sustituto
WHERE m.tipo_medico = 'SUSTITUTO'
GROUP BY m.id_medico, m.nombre;

-- 5 Número de médicos que están actualmente en sustitución
SELECT COUNT(*) AS en_sustitucion
FROM sustituciones
WHERE CURDATE() BETWEEN fecha_inicio AND fecha_fin;

-- 6 Horas totales de consulta por médico por día de la semana
SELECT m.nombre, h.dia_semana, SUM(h.horas_consulta) AS horas
FROM medicos m
JOIN horarios_consulta h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre, h.dia_semana;

-- 7 Médico con mayor cantidad de pacientes asignados
SELECT m.nombre, COUNT(p.id_paciente) AS pacientes
FROM medicos m
JOIN pacientes p ON m.id_medico = p.id_medico_asignado
GROUP BY m.id_medico, m.nombre
ORDER BY pacientes DESC
LIMIT 1;

-- 8 Empleados con más de 10 días de vacaciones disfrutadas
SELECT e.nombre, SUM(v.dias) AS dias
FROM empleados e
JOIN vacaciones v ON e.id_empleado = v.id_empleado
WHERE v.estado = 'DISFRUTADA'
GROUP BY e.id_empleado, e.nombre
HAVING SUM(v.dias) > 10;

-- 9 Médicos que actualmente están realizando una sustitución
SELECT DISTINCT m.nombre
FROM medicos m
JOIN sustituciones s ON m.id_medico = s.id_medico_sustituto
WHERE CURDATE() BETWEEN s.fecha_inicio AND s.fecha_fin;

-- 10 Promedio de horas de consulta por médico por día de la semana
SELECT m.nombre, h.dia_semana, AVG(h.horas_consulta) AS promedio
FROM medicos m
JOIN horarios_consulta h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre, h.dia_semana;

-- 11 Empleados con mayor número de pacientes atendidos por los médicos bajo su supervisión
SELECT e.nombre, COUNT(p.id_paciente) AS pacientes
FROM empleados e
JOIN medicos m ON m.id_empleado_supervisor = e.id_empleado
JOIN pacientes p ON p.id_medico_asignado = m.id_medico
GROUP BY e.id_empleado, e.nombre
ORDER BY pacientes DESC;

-- 12 Médicos con más de 5 pacientes y total de horas de consulta en la semana
SELECT m.nombre, COUNT(p.id_paciente) AS pacientes, SUM(h.horas_consulta) AS horas
FROM medicos m
JOIN pacientes p ON m.id_medico = p.id_medico_asignado
JOIN horarios_consulta h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre
HAVING COUNT(p.id_paciente) > 5;

-- 13. Total de días de vacaciones planificadas y disfrutadas por cada tipo de empleado
SELECT e.tipo_empleado, v.estado, SUM(v.dias) AS dias
FROM empleados e
JOIN vacaciones v ON e.id_empleado = v.id_empleado
GROUP BY e.tipo_empleado, v.estado;

-- 14. Total de pacientes por cada tipo de médico
SELECT m.tipo_medico, COUNT(p.id_paciente) AS pacientes
FROM medicos m
JOIN pacientes p ON m.id_medico = p.id_medico_asignado
GROUP BY m.tipo_medico;

-- 15. Total de horas de consulta por médico y día de la semana
SELECT m.nombre, h.dia_semana, SUM(h.horas_consulta) AS horas
FROM medicos m
JOIN horarios_consulta h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre, h.dia_semana;

-- 16. Número de sustituciones por tipo de médico
SELECT m.tipo_medico, COUNT(s.id_sustitucion) AS sustituciones
FROM medicos m
JOIN sustituciones s ON m.id_medico = s.id_medico_sustituto
GROUP BY m.tipo_medico;

-- 17. Total de pacientes por médico y por especialidad
SELECT m.nombre, m.especialidad, COUNT(p.id_paciente) AS pacientes
FROM medicos m
LEFT JOIN pacientes p ON m.id_medico = p.id_medico_asignado
GROUP BY m.id_medico, m.nombre, m.especialidad;

-- 18. Empleados y médicos con más de 20 días de vacaciones planificadas
SELECT e.nombre, SUM(v.dias) AS dias
FROM empleados e
JOIN vacaciones v ON e.id_empleado = v.id_empleado
WHERE v.estado = 'PLANIFICADA'
GROUP BY e.id_empleado, e.nombre
HAVING SUM(v.dias) > 20
UNION
SELECT m.nombre, SUM(v.dias) AS dias
FROM medicos m
JOIN vacaciones v ON m.id_medico = v.id_medico
WHERE v.estado = 'PLANIFICADA'
GROUP BY m.id_medico, m.nombre
HAVING SUM(v.dias) > 20;

-- 19. Médicos con el mayor número de pacientes actualmente en sustitución
SELECT m.nombre, COUNT(p.id_paciente) AS pacientes
FROM sustituciones s
JOIN medicos m ON s.id_medico_sustituto = m.id_medico
JOIN pacientes p ON p.id_medico_asignado = s.id_medico_sustituido
WHERE CURDATE() BETWEEN s.fecha_inicio AND s.fecha_fin
GROUP BY m.id_medico, m.nombre
ORDER BY pacientes DESC;

-- 20. Total de horas de consulta por especialidad y día de la semana
SELECT m.especialidad, h.dia_semana, SUM(h.horas_consulta) AS horas
FROM medicos m
JOIN horarios_consulta h ON m.id_medico = h.id_medico
GROUP BY m.especialidad, h.dia_semana;
