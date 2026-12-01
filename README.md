# Base de Datos - Centro de Salud

Proyecto en MySQL para gestionar empleados, médicos, pacientes, horarios de consulta, sustituciones y vacaciones de un centro de salud.

## Ejecución en MySQL

1. Ejecutar `estructura.sql` para crear la base de datos `centro_salud` y sus 6 tablas (`empleados`, `medicos`, `pacientes`, `horarios_consulta`, `sustituciones`, `vacaciones`).
2. Ejecutar `datos.sql` para insertar los datos de prueba.
3. Ejecutar las consultas SQL de abajo.

## Consultas SQL

1. **Número de pacientes atendidos por cada médico**

```sql
SELECT m.nombre, COUNT(p.id_paciente) AS pacientes
FROM medicos m
LEFT JOIN pacientes p ON m.id_medico = p.id_medico_asignado
GROUP BY m.id_medico, m.nombre;
```

Lógica: Une `medicos` y `pacientes` por `id_medico_asignado` usando `LEFT JOIN` para contar los pacientes de cada médico.

2. **Total de días de vacaciones planificadas y disfrutadas por cada empleado**

```sql
SELECT e.nombre, v.estado, SUM(v.dias) AS dias
FROM empleados e
JOIN vacaciones v ON e.id_empleado = v.id_empleado
GROUP BY e.id_empleado, e.nombre, v.estado;
```

Lógica: Une `empleados` y `vacaciones` por `id_empleado` y suma `dias` agrupando por empleado y `estado`.

3. **Médicos con mayor cantidad de horas de consulta en la semana**

```sql
SELECT m.nombre, SUM(h.horas_consulta) AS horas
FROM medicos m
JOIN horarios_consulta h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre
ORDER BY horas DESC;
```

Lógica: Une `medicos` y `horarios_consulta` por `id_medico`, suma las horas y ordena de mayor a menor.

4. **Número de sustituciones realizadas por cada médico sustituto**

```sql
SELECT m.nombre, COUNT(s.id_sustitucion) AS sustituciones
FROM medicos m
JOIN sustituciones s ON m.id_medico = s.id_medico_sustituto
WHERE m.tipo_medico = 'SUSTITUTO'
GROUP BY m.id_medico, m.nombre;
```

Lógica: Filtra los médicos con `tipo_medico = 'SUSTITUTO'` y cuenta sus registros en `sustituciones` por `id_medico_sustituto`.

5. **Número de médicos que están actualmente en sustitución**

```sql
SELECT COUNT(*) AS en_sustitucion
FROM sustituciones
WHERE CURDATE() BETWEEN fecha_inicio AND fecha_fin;
```

Lógica: Cuenta en `sustituciones` los registros donde la fecha actual (`CURDATE()`) está entre `fecha_inicio` y `fecha_fin`.

6. **Horas totales de consulta por médico por día de la semana**

```sql
SELECT m.nombre, h.dia_semana, SUM(h.horas_consulta) AS horas
FROM medicos m
JOIN horarios_consulta h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre, h.dia_semana;
```

Lógica: Une `medicos` y `horarios_consulta` y suma las horas agrupando por médico y `dia_semana`.

7. **Médico con mayor cantidad de pacientes asignados**

```sql
SELECT m.nombre, COUNT(p.id_paciente) AS pacientes
FROM medicos m
JOIN pacientes p ON m.id_medico = p.id_medico_asignado
GROUP BY m.id_medico, m.nombre
ORDER BY pacientes DESC
LIMIT 1;
```

Lógica: Cuenta pacientes por médico desde `pacientes` (`id_medico_asignado`), ordena descendentemente y toma el primero con `LIMIT 1`.

8. **Empleados con más de 10 días de vacaciones disfrutadas**

```sql
SELECT e.nombre, SUM(v.dias) AS dias
FROM empleados e
JOIN vacaciones v ON e.id_empleado = v.id_empleado
WHERE v.estado = 'DISFRUTADA'
GROUP BY e.id_empleado, e.nombre
HAVING SUM(v.dias) > 10;
```

Lógica: Filtra `vacaciones` con `estado = 'DISFRUTADA'`, suma los días por empleado y filtra con `HAVING > 10`.

9. **Médicos que actualmente están realizando una sustitución**

```sql
SELECT DISTINCT m.nombre
FROM medicos m
JOIN sustituciones s ON m.id_medico = s.id_medico_sustituto
WHERE CURDATE() BETWEEN s.fecha_inicio AND s.fecha_fin;
```

Lógica: Une `medicos` y `sustituciones` (`id_medico_sustituto`) filtrando por las sustituciones activas hoy (`CURDATE()`).

10. **Promedio de horas de consulta por médico por día de la semana**

```sql
SELECT m.nombre, h.dia_semana, AVG(h.horas_consulta) AS promedio
FROM medicos m
JOIN horarios_consulta h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre, h.dia_semana;
```

Lógica: Calcula el promedio (`AVG`) de `horas_consulta` agrupando por médico y `dia_semana`.

11. **Empleados con mayor número de pacientes atendidos por los médicos bajo su supervisión**

```sql
SELECT e.nombre, COUNT(p.id_paciente) AS pacientes
FROM empleados e
JOIN medicos m ON m.id_empleado_supervisor = e.id_empleado
JOIN pacientes p ON p.id_medico_asignado = m.id_medico
GROUP BY e.id_empleado, e.nombre
ORDER BY pacientes DESC;
```

Lógica: Une `empleados`, `medicos` (`id_empleado_supervisor`) y `pacientes` (`id_medico_asignado`) para contar pacientes por supervisor.

12. **Médicos con más de 5 pacientes y total de horas de consulta en la semana**

```sql
SELECT m.nombre, COUNT(p.id_paciente) AS pacientes, SUM(h.horas_consulta) AS horas
FROM medicos m
JOIN pacientes p ON m.id_medico = p.id_medico_asignado
JOIN horarios_consulta h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre
HAVING COUNT(p.id_paciente) > 5;
```

Lógica: Une `medicos` con `pacientes` y `horarios_consulta`, mostrando con `HAVING` los que superan 5 pacientes.

13. **Total de días de vacaciones planificadas y disfrutadas por cada tipo de empleado**

```sql
SELECT e.tipo_empleado, v.estado, SUM(v.dias) AS dias
FROM empleados e
JOIN vacaciones v ON e.id_empleado = v.id_empleado
GROUP BY e.tipo_empleado, v.estado;
```

Lógica: Agrupa `empleados` y `vacaciones` por `tipo_empleado` y `estado` para sumar los días.

14. **Total de pacientes por cada tipo de médico**

```sql
SELECT m.tipo_medico, COUNT(p.id_paciente) AS pacientes
FROM medicos m
JOIN pacientes p ON m.id_medico = p.id_medico_asignado
GROUP BY m.tipo_medico;
```

Lógica: Une `medicos` y `pacientes` y cuenta los pacientes agrupando por `tipo_medico`.

15. **Total de horas de consulta por médico y día de la semana**

```sql
SELECT m.nombre, h.dia_semana, SUM(h.horas_consulta) AS horas
FROM medicos m
JOIN horarios_consulta h ON m.id_medico = h.id_medico
GROUP BY m.id_medico, m.nombre, h.dia_semana;
```

Lógica: Suma `horas_consulta` en `horarios_consulta` agrupando por médico y `dia_semana`.

16. **Número de sustituciones por tipo de médico**

```sql
SELECT m.tipo_medico, COUNT(s.id_sustitucion) AS sustituciones
FROM medicos m
JOIN sustituciones s ON m.id_medico = s.id_medico_sustituto
GROUP BY m.tipo_medico;
```

Lógica: Une `medicos` y `sustituciones` por `id_medico_sustituto` y cuenta las sustituciones por `tipo_medico`.

17. **Total de pacientes por médico y por especialidad**

```sql
SELECT m.nombre, m.especialidad, COUNT(p.id_paciente) AS pacientes
FROM medicos m
LEFT JOIN pacientes p ON m.id_medico = p.id_medico_asignado
GROUP BY m.id_medico, m.nombre, m.especialidad;
```

Lógica: Cuenta pacientes por médico incluyendo `especialidad` en la agrupación.

18. **Empleados y médicos con más de 20 días de vacaciones planificadas**

```sql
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
```

Lógica: Consulta en `vacaciones` los empleados y médicos con `estado = 'PLANIFICADA'` y más de 20 días, uniéndolos con `UNION`.

19. **Médicos con el mayor número de pacientes actualmente en sustitución**

```sql
SELECT m.nombre, COUNT(p.id_paciente) AS pacientes
FROM sustituciones s
JOIN medicos m ON s.id_medico_sustituto = m.id_medico
JOIN pacientes p ON p.id_medico_asignado = s.id_medico_sustituido
WHERE CURDATE() BETWEEN s.fecha_inicio AND s.fecha_fin
GROUP BY m.id_medico, m.nombre
ORDER BY pacientes DESC;
```

Lógica: Une `sustituciones` activas hoy con el médico sustituto y los pacientes del médico sustituido (`id_medico_sustituido`).

20. **Total de horas de consulta por especialidad y día de la semana**

```sql
SELECT m.especialidad, h.dia_semana, SUM(h.horas_consulta) AS horas
FROM medicos m
JOIN horarios_consulta h ON m.id_medico = h.id_medico
GROUP BY m.especialidad, h.dia_semana;
```

Lógica: Une `medicos` y `horarios_consulta` y suma las horas agrupando por `especialidad` y `dia_semana`.
