DROP DATABASE IF EXISTS centro_salud;
CREATE DATABASE centro_salud;
USE centro_salud;

CREATE TABLE empleados (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo_empleado ENUM('ATS', 'AUXILIAR_ENFERMERIA', 'CELADOR', 'ADMINISTRATIVO') NOT NULL,
    id_supervisor INT NULL,
    CONSTRAINT fk_empleado_supervisor FOREIGN KEY (id_supervisor) REFERENCES empleados(id_empleado)
);

CREATE TABLE medicos (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(50) NOT NULL,
    tipo_medico ENUM('TITULAR', 'INTERINO', 'SUSTITUTO') NOT NULL,
    id_empleado_supervisor INT NULL,
    CONSTRAINT fk_medico_supervisor FOREIGN KEY (id_empleado_supervisor) REFERENCES empleados(id_empleado)
);

CREATE TABLE pacientes (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    id_medico_asignado INT NOT NULL,
    fecha_atencion DATE NULL,
    CONSTRAINT fk_paciente_medico FOREIGN KEY (id_medico_asignado) REFERENCES medicos(id_medico)
);

CREATE TABLE horarios_consulta (
    id_horario INT AUTO_INCREMENT PRIMARY KEY,
    id_medico INT NOT NULL,
    dia_semana ENUM('Lunes', 'Martes', 'Miercoles', 'Jueves', 'Viernes', 'Sabado', 'Domingo') NOT NULL,
    horas_consulta DECIMAL(4,2) NOT NULL,
    CONSTRAINT fk_horario_medico FOREIGN KEY (id_medico) REFERENCES medicos(id_medico)
);

CREATE TABLE sustituciones (
    id_sustitucion INT AUTO_INCREMENT PRIMARY KEY,
    id_medico_sustituto INT NOT NULL,
    id_medico_sustituido INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    CONSTRAINT fk_sust_sustituto FOREIGN KEY (id_medico_sustituto) REFERENCES medicos(id_medico),
    CONSTRAINT fk_sust_sustituido FOREIGN KEY (id_medico_sustituido) REFERENCES medicos(id_medico)
);

CREATE TABLE vacaciones (
    id_vacaciones INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NULL,
    id_medico INT NULL,
    estado ENUM('PLANIFICADA', 'DISFRUTADA') NOT NULL,
    dias INT NOT NULL,
    CONSTRAINT fk_vac_empleado FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado),
    CONSTRAINT fk_vac_medico FOREIGN KEY (id_medico) REFERENCES medicos(id_medico)
);

