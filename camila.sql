USE VeterinariaDB;
GO

-- Por si acaso la tabla no existe o está vacía
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Mascotas')
BEGIN
    CREATE TABLE Mascotas (
        id INT PRIMARY KEY IDENTITY(1,1),
        nombre VARCHAR(50),
        especie VARCHAR(30),
        edad INT,
        nombre_dueno VARCHAR(100)
    );
END

INSERT INTO Mascotas (nombre, especie, edad, nombre_dueno) 
VALUES ('Firulais', 'Perro', 5, 'Camila');
GO

SELECT * FROM Mascotas;