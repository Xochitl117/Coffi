-- SISTEMA COFFI
-- REGISTRO DE USUARIOS FICTICIOS
USE CoffiDB;
GO

SET XACT_ABORT ON;
BEGIN TRY
    BEGIN TRANSACTION;

INSERT INTO Usuarios (Nombre, Correo, ContrasenaHash, Rol, CorreoVerificado, Activo)
VALUES (N'Estudiante COFFI', N'26000001@aguascalientes.tecnm.mx', '$argon2id$v=19$m=65536,t=3,p=4$ncK95m6EJx749ectWXYc8Q$AfmSFOyd0WHr+TuddRZJwhpumiebEfPXxCXAE7xLZZw', 'Estudiante', 1, 1);

INSERT INTO Usuarios (Nombre, Correo, ContrasenaHash, Rol, CorreoVerificado, Activo)
VALUES (N'Mariana Rodríguez', N'26000002@aguascalientes.tecnm.mx', '$argon2id$v=19$m=65536,t=3,p=4$Zg5woJDDkqav/q/Ow5QigA$CUjstOG8fU98lQQ1S2HNb6Okepz0lCaV8u8gxk/AIcQ', 'Estudiante', 1, 1);

INSERT INTO Usuarios (Nombre, Correo, ContrasenaHash, Rol, CorreoVerificado, Activo)
VALUES (N'Carlos Pérez', N'carlos@coffi.example', '$argon2id$v=19$m=65536,t=3,p=4$hy/AVExt3cqAO2j/aFclHQ$/DFQFld6fcainOkwhrLbRJNPVQxxgvGP1Fog+I58u0o', 'Empleado', 1, 1);

INSERT INTO Usuarios (Nombre, Correo, ContrasenaHash, Rol, CorreoVerificado, Activo)
VALUES (N'María Torres', N'maria@coffi.example', '$argon2id$v=19$m=65536,t=3,p=4$a9rw/AombFfSMWY1VyNZ9g$QyPhqdR0EX/IST6JMpEj2smjK/CiMnOIeeqCfN4JpO4', 'Empleado', 1, 1);


    INSERT INTO Estudiantes
        (UsuarioID, Matricula, Carrera)
    SELECT
        UsuarioID,
        '26000001',
        N'Ingeniería en Sistemas Computacionales'
    FROM Usuarios
    WHERE Correo = '26000001@aguascalientes.tecnm.mx';

    INSERT INTO Estudiantes
        (UsuarioID, Matricula, Carrera)
    SELECT
        UsuarioID,
        '26000002',
        N'Ingeniería Industrial'
    FROM Usuarios
    WHERE Correo = '26000002@aguascalientes.tecnm.mx';
    

    INSERT INTO Empleados
        (UsuarioID, CafeteriaID, Puesto)
    VALUES (
        (SELECT UsuarioID FROM Usuarios
         WHERE Correo = 'carlos@coffi.example'),

        (SELECT CafeteriaID FROM Cafeterias
         WHERE Nombre = N'Cafetería 1'),

        N'Cajero'
    );

    INSERT INTO Empleados
        (UsuarioID, CafeteriaID, Puesto)
    VALUES (
        (SELECT UsuarioID FROM Usuarios
         WHERE Correo = 'maria@coffi.example'),

        (SELECT CafeteriaID FROM Cafeterias
         WHERE Nombre = N'Cafetería 2'),

        N'Cajera'
    );

    COMMIT TRANSACTION;

END TRY
BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;

END CATCH;
GO

-- Comprobar los registros.

SELECT 'Usuarios' AS Tabla,
       COUNT(*) AS TotalRegistros
FROM Usuarios

UNION ALL

SELECT 'Estudiantes', COUNT(*)
FROM Estudiantes

UNION ALL

SELECT 'Empleados', COUNT(*)
FROM Empleados;
GO
    