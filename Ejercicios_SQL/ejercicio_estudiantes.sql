-- 0. EL BOTÓN DE REINICIO (Destruye cualquier error o conexión trabada)
DROP DATABASE IF EXISTS Escuela;

-- 1. CREACIÓN DEL ENTORNO
CREATE DATABASE Escuela;
USE Escuela;

-- 2. CREACIÓN DE LA TABLA (Ejercicio 3)
CREATE TABLE Estudiantes (
    id_estudiante INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    edad INT NOT NULL,
    grado VARCHAR(50)
);

-- 3. INSERCIÓN DE LOS 5 REGISTROS (Ejercicio 3)
INSERT INTO Estudiantes (nombre, edad, grado) VALUES
('Carlos Ruiz', 14, 'Noveno'),
('Juan Perez', 16, 'Decimo'),
('Ana Gomez', 17, 'Undecimo'),
('Luis Vargas', 15, 'Decimo'),
('Marta Rojas', 18, 'Undecimo');

-- 4. CONSULTAS (Ejercicio 3)
-- Consultar mayores de 15:
SELECT * FROM Estudiantes WHERE edad > 15;
-- Ordenar por edad descendentemente:
SELECT * FROM Estudiantes WHERE edad > 15 ORDER BY edad DESC;

-- 5. ACTUALIZACIÓN SEGURO (Ejercicio 4)
-- Apagamos seguridad, actualizamos, y volvemos a encender
SET SQL_SAFE_UPDATES = 0;
UPDATE Estudiantes SET grado = 'Doceavo' WHERE nombre = 'Ana Gomez';
SET SQL_SAFE_UPDATES = 1;

-- 6. VERIFICACIÓN FINAL (Para que veas el cambio)
SELECT * FROM Estudiantes;