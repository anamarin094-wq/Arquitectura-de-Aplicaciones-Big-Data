CREATE DATABASE monitoreo_produccion;

Drop database monitoreo_produccion;

CREATE TABLE fabricas (
    id_fabrica SERIAL PRIMARY KEY,
    nombre VARCHAR(50),
    ciudad VARCHAR(50),
    direccion VARCHAR(100)
);

CREATE TABLE lineas_produccion (
    id_linea SERIAL PRIMARY KEY,
    nombre_linea VARCHAR(20),
    id_fabrica INT,
    FOREIGN KEY (id_fabrica)
    REFERENCES fabricas(id_fabrica)
);

CREATE TABLE sensores (
    id_sensor SERIAL PRIMARY KEY,
    modelo VARCHAR(30),
    estado VARCHAR(20),
    id_linea INT,
    FOREIGN KEY (id_linea)
    REFERENCES lineas_produccion(id_linea)
);

CREATE TABLE clasificacion_ppm (
    id_clasificacion SERIAL PRIMARY KEY,
    rango_ppm VARCHAR(30),
    nivel_peligro VARCHAR(50),
    accion VARCHAR(100)
);

CREATE TABLE lecturas (
    id_lectura SERIAL PRIMARY KEY,
    fecha DATE,
    hora TIME,
    ppm_gas FLOAT,
    temperatura FLOAT,
    humedad FLOAT,
    alerta BOOLEAN,
    id_sensor INT,
    id_clasificacion INT,
    FOREIGN KEY (id_sensor)
    REFERENCES sensores(id_sensor),
    FOREIGN KEY (id_clasificacion)
    REFERENCES clasificacion_ppm(id_clasificacion)
);



CREATE TABLE empleados (
    id_empleado SERIAL PRIMARY KEY,
    nombre VARCHAR(50),
    cargo VARCHAR(50),
    telefono VARCHAR(20)
);
CREATE TABLE turnos (
    id_turno SERIAL PRIMARY KEY,
    hora_inicio TIME,
    hora_fin TIME
);
CREATE TABLE empleado_turno (
    id_empleado_turno SERIAL PRIMARY KEY,
    id_empleado INT,
    id_turno INT,
    fecha DATE,
    FOREIGN KEY (id_empleado)
    REFERENCES empleados(id_empleado),
    FOREIGN KEY (id_turno)
    REFERENCES turnos(id_turno)
);

CREATE TABLE tipos_filtros (
    id_filtro SERIAL PRIMARY KEY,
    nombre_filtro VARCHAR(50),
    duracion_dias INT,
    costo FLOAT
)

 

INSERT INTO fabricas (nombre, ciudad, direccion)
VALUES
('Fabrica A', 'Medellin', 'Calle 10 #20-30'),
('Fabrica B', 'Bogota', 'Carrera 15 #40-20'),
('Fabrica C', 'Cali', 'Avenida 5 #12-80');


INSERT INTO lineas_produccion (nombre_linea, id_fabrica)
VALUES
('A1', 1),
('A2', 1),
('A3', 1),
('A4', 1),

('B1', 2),
('B2', 2),
('B3', 2),
('B4', 2),

('C1', 3),
('C2', 3),
('C3', 3),
('C4', 3);


INSERT INTO sensores (modelo, estado, id_linea)
VALUES
('MQ-135', 'Activo', 1),
('MQ-135', 'Activo', 1),
('MQ-135', 'Activo', 2),
('MQ-135', 'Mantenimiento', 2),
('MQ-135', 'Activo', 3),
('MQ-135', 'Activo', 4),
('MQ-135', 'Activo', 5),
('MQ-135', 'Activo', 6),
('MQ-135', 'Activo', 7),
('MQ-135', 'Activo', 8);

INSERT INTO empleados (nombre, cargo, telefono)
VALUES
('Carlos Ramirez', 'Supervisor', '3001234567'),
('Laura Gomez', 'Operario', '3019876543'),
('Andres Torres', 'Tecnico', '3024567890'),
('Maria Lopez', 'Analista', '3204561234'),
('Jorge Perez', 'Supervisor', '3157894561');


INSERT INTO turnos (hora_inicio, hora_fin)
VALUES
('08:00:00', '16:00:00'),
('16:00:00', '00:00:00'),
('00:00:00', '08:00:00');

INSERT INTO empleado_turno (id_empleado, id_turno, fecha)
VALUES
(1, 1, '2026-05-10'),
(2, 1, '2026-05-10'),
(3, 2, '2026-05-10'),
(4, 2, '2026-05-10'),
(5, 3, '2026-05-10');


INSERT INTO tipos_filtros (nombre_filtro, duracion_dias, costo)
VALUES
('Filtro Industrial A', 7, 300),
('Filtro Industrial B', 10, 350),
('Filtro Industrial Premium', 15, 500);


INSERT INTO clasificacion_ppm (rango_ppm, nivel_peligro, accion)
VALUES
('<=0.5', 'Exposicion leve', 'Monitoreo normal'),
('0.5-1', 'Permitido', 'Supervision preventiva'),
('1-10', 'Moderada toxicidad', 'Revisar sensores'),
('10-50', 'Peligroso', 'Detener linea'),
('50-500', 'Altamente peligroso', 'Evacuar personal'),
('>500', 'Peligro extremo', 'Llamar bomberos');


INSERT INTO lecturas
(fecha, hora, ppm_gas, temperatura, humedad, alerta, id_sensor, id_clasificacion)
VALUES

('2026-05-10', '08:00:00', 0.4, 25, 60, false, 1, 1),

('2026-05-10', '08:05:00', 0.8, 26, 61, false, 2, 2),

('2026-05-10', '08:10:00', 5.5, 27, 63, true, 3, 3),

('2026-05-10', '08:15:00', 15.0, 28, 65, true, 4, 4),

('2026-05-10', '08:20:00', 70.0, 29, 66, true, 5, 5),

('2026-05-10', '08:25:00', 550.0, 30, 68, true, 6, 6),

('2026-05-10', '08:30:00', 0.3, 24, 58, false, 7, 1),

('2026-05-10', '08:35:00', 2.0, 26, 60, true, 8, 3),

('2026-05-10', '08:40:00', 35.0, 27, 64, true, 9, 4),

('2026-05-10', '08:45:00', 120.0, 31, 70, true, 10, 5);


-----------------------------
consultas

SELECT * FROM fabricas;
SELECT * FROM lineas_produccion;
SELECT * FROM sensores;
SELECT * FROM empleados;
SELECT * FROM turnos;
SELECT * FROM empleado_turno;
SELECT * FROM tipos_filtros;
SELECT * FROM clasificacion_ppm;
SELECT * FROM lecturas;
