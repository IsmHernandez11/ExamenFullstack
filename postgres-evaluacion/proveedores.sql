-- Actividad 4: Creación de tabla proveedores, inserción de datos y consulta

CREATE TABLE IF NOT EXISTS proveedores (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    ciudad VARCHAR(50) NOT NULL,
    telefono VARCHAR(20) NOT NULL
);

INSERT INTO proveedores (nombre, ciudad, telefono)
VALUES
    ('Distribuidora Andina S.A.', 'Quito', '02-245-8890'),
    ('TecnoImport del Pacífico', 'Guayaquil', '04-268-3315');

SELECT * FROM proveedores;
