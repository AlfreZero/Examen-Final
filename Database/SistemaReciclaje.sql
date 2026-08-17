IF DB_ID('SistemaReciclaje') IS NULL
    CREATE DATABASE SistemaReciclaje;
GO
USE SistemaReciclaje;
GO

IF OBJECT_ID('dbo.Canje','U') IS NOT NULL DROP TABLE dbo.Canje;
IF OBJECT_ID('dbo.RegistroReciclaje','U') IS NOT NULL DROP TABLE dbo.RegistroReciclaje;
IF OBJECT_ID('dbo.Recompensa','U') IS NOT NULL DROP TABLE dbo.Recompensa;
IF OBJECT_ID('dbo.Material','U') IS NOT NULL DROP TABLE dbo.Material;
IF OBJECT_ID('dbo.Usuario','U') IS NOT NULL DROP TABLE dbo.Usuario;
GO

CREATE TABLE dbo.Usuario(
    UsuarioID INT IDENTITY(1,1) CONSTRAINT PK_Usuario PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Correo NVARCHAR(150) NOT NULL CONSTRAINT UQ_Usuario_Correo UNIQUE,
    Telefono NVARCHAR(30) NULL,
    Clave NVARCHAR(200) NOT NULL CONSTRAINT DF_Usuario_Clave DEFAULT('123456'),
    PuntosDisponibles INT NOT NULL CONSTRAINT DF_Usuario_Puntos DEFAULT(0),
    Activo BIT NOT NULL CONSTRAINT DF_Usuario_Activo DEFAULT(1)
);

CREATE TABLE dbo.Material(
    MaterialID INT IDENTITY(1,1) CONSTRAINT PK_Material PRIMARY KEY,
    Nombre NVARCHAR(80) NOT NULL,
    Categoria NVARCHAR(80) NOT NULL,
    PuntosPorKg INT NOT NULL CONSTRAINT CK_Material_Puntos CHECK(PuntosPorKg > 0),
    Activo BIT NOT NULL CONSTRAINT DF_Material_Activo DEFAULT(1)
);

CREATE TABLE dbo.Recompensa(
    RecompensaID INT IDENTITY(1,1) CONSTRAINT PK_Recompensa PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Descripcion NVARCHAR(300) NULL,
    PuntosNecesarios INT NOT NULL CONSTRAINT CK_Recompensa_Puntos CHECK(PuntosNecesarios > 0),
    Stock INT NOT NULL CONSTRAINT CK_Recompensa_Stock CHECK(Stock >= 0),
    Activa BIT NOT NULL CONSTRAINT DF_Recompensa_Activa DEFAULT(1)
);

CREATE TABLE dbo.RegistroReciclaje(
    RegistroID INT IDENTITY(1,1) CONSTRAINT PK_RegistroReciclaje PRIMARY KEY,
    UsuarioID INT NOT NULL,
    MaterialID INT NOT NULL,
    CantidadKg DECIMAL(10,2) NOT NULL CONSTRAINT CK_Registro_Cantidad CHECK(CantidadKg > 0),
    FechaRegistro DATE NOT NULL CONSTRAINT DF_Registro_Fecha DEFAULT(CAST(GETDATE() AS DATE)),
    PuntosObtenidos INT NOT NULL CONSTRAINT CK_Registro_Puntos CHECK(PuntosObtenidos >= 0),
    Observaciones NVARCHAR(300) NULL,
    CONSTRAINT FK_Registro_Usuario FOREIGN KEY(UsuarioID) REFERENCES dbo.Usuario(UsuarioID),
    CONSTRAINT FK_Registro_Material FOREIGN KEY(MaterialID) REFERENCES dbo.Material(MaterialID)
);

CREATE TABLE dbo.Canje(
    CanjeID INT IDENTITY(1,1) CONSTRAINT PK_Canje PRIMARY KEY,
    UsuarioID INT NOT NULL,
    RecompensaID INT NOT NULL,
    FechaCanje DATE NOT NULL CONSTRAINT DF_Canje_Fecha DEFAULT(CAST(GETDATE() AS DATE)),
    PuntosUsados INT NOT NULL CONSTRAINT CK_Canje_Puntos CHECK(PuntosUsados > 0),
    Estado NVARCHAR(30) NOT NULL CONSTRAINT DF_Canje_Estado DEFAULT('Confirmado'),
    CONSTRAINT FK_Canje_Usuario FOREIGN KEY(UsuarioID) REFERENCES dbo.Usuario(UsuarioID),
    CONSTRAINT FK_Canje_Recompensa FOREIGN KEY(RecompensaID) REFERENCES dbo.Recompensa(RecompensaID)
);
GO

CREATE OR ALTER PROCEDURE dbo.Usuario_Listar AS SELECT UsuarioID,Nombre,Correo,Telefono,PuntosDisponibles,Activo FROM dbo.Usuario ORDER BY UsuarioID;
GO
CREATE OR ALTER PROCEDURE dbo.Usuario_Guardar @Nombre NVARCHAR(100),@Correo NVARCHAR(150),@Telefono NVARCHAR(30)=NULL,@Clave NVARCHAR(200)='123456' AS INSERT dbo.Usuario(Nombre,Correo,Telefono,Clave) VALUES(@Nombre,@Correo,@Telefono,@Clave);
GO
CREATE OR ALTER PROCEDURE dbo.Usuario_Editar @UsuarioID INT,@Nombre NVARCHAR(100),@Correo NVARCHAR(150),@Telefono NVARCHAR(30),@Activo BIT AS UPDATE dbo.Usuario SET Nombre=@Nombre,Correo=@Correo,Telefono=@Telefono,Activo=@Activo WHERE UsuarioID=@UsuarioID;
GO
CREATE OR ALTER PROCEDURE dbo.Usuario_Eliminar @UsuarioID INT AS UPDATE dbo.Usuario SET Activo=0 WHERE UsuarioID=@UsuarioID;
GO
CREATE OR ALTER PROCEDURE dbo.Login_Validar @Correo NVARCHAR(150),@Clave NVARCHAR(200) AS SELECT TOP 1 UsuarioID,Nombre,Correo,PuntosDisponibles FROM dbo.Usuario WHERE Correo=@Correo AND Clave=@Clave AND Activo=1;
GO

CREATE OR ALTER PROCEDURE dbo.Material_Listar AS SELECT MaterialID,Nombre,Categoria,PuntosPorKg,Activo FROM dbo.Material ORDER BY Nombre;
GO
CREATE OR ALTER PROCEDURE dbo.Material_Guardar @Nombre NVARCHAR(80),@Categoria NVARCHAR(80),@PuntosPorKg INT AS INSERT dbo.Material(Nombre,Categoria,PuntosPorKg) VALUES(@Nombre,@Categoria,@PuntosPorKg);
GO
CREATE OR ALTER PROCEDURE dbo.Material_Editar @MaterialID INT,@Nombre NVARCHAR(80),@Categoria NVARCHAR(80),@PuntosPorKg INT,@Activo BIT AS UPDATE dbo.Material SET Nombre=@Nombre,Categoria=@Categoria,PuntosPorKg=@PuntosPorKg,Activo=@Activo WHERE MaterialID=@MaterialID;
GO
CREATE OR ALTER PROCEDURE dbo.Material_Eliminar @MaterialID INT AS UPDATE dbo.Material SET Activo=0 WHERE MaterialID=@MaterialID;
GO

CREATE OR ALTER PROCEDURE dbo.Recompensa_Listar AS SELECT RecompensaID,Nombre,Descripcion,PuntosNecesarios,Stock,Activa FROM dbo.Recompensa ORDER BY PuntosNecesarios;
GO
CREATE OR ALTER PROCEDURE dbo.Recompensa_Guardar @Nombre NVARCHAR(100),@Descripcion NVARCHAR(300),@PuntosNecesarios INT,@Stock INT AS INSERT dbo.Recompensa(Nombre,Descripcion,PuntosNecesarios,Stock) VALUES(@Nombre,@Descripcion,@PuntosNecesarios,@Stock);
GO
CREATE OR ALTER PROCEDURE dbo.Recompensa_Editar @RecompensaID INT,@Nombre NVARCHAR(100),@Descripcion NVARCHAR(300),@PuntosNecesarios INT,@Stock INT,@Activa BIT AS UPDATE dbo.Recompensa SET Nombre=@Nombre,Descripcion=@Descripcion,PuntosNecesarios=@PuntosNecesarios,Stock=@Stock,Activa=@Activa WHERE RecompensaID=@RecompensaID;
GO
CREATE OR ALTER PROCEDURE dbo.Recompensa_Eliminar @RecompensaID INT AS UPDATE dbo.Recompensa SET Activa=0 WHERE RecompensaID=@RecompensaID;
GO

CREATE OR ALTER PROCEDURE dbo.RegistroReciclaje_Listar AS SELECT r.RegistroID,r.UsuarioID,u.Nombre NombreUsuario,r.MaterialID,m.Nombre NombreMaterial,r.CantidadKg,r.FechaRegistro,r.PuntosObtenidos,r.Observaciones FROM dbo.RegistroReciclaje r INNER JOIN dbo.Usuario u ON u.UsuarioID=r.UsuarioID INNER JOIN dbo.Material m ON m.MaterialID=r.MaterialID ORDER BY r.FechaRegistro DESC,r.RegistroID DESC;
GO
CREATE OR ALTER PROCEDURE dbo.RegistroReciclaje_Guardar @UsuarioID INT,@MaterialID INT,@CantidadKg DECIMAL(10,2),@FechaRegistro DATE,@Observaciones NVARCHAR(300)=NULL AS BEGIN SET NOCOUNT ON; DECLARE @Puntos INT; SELECT @Puntos=CONVERT(INT,ROUND(@CantidadKg*PuntosPorKg,0)) FROM dbo.Material WHERE MaterialID=@MaterialID AND Activo=1; IF @Puntos IS NULL OR @CantidadKg<=0 THROW 50001,'Material inactivo o cantidad invalida.',1; BEGIN TRANSACTION; INSERT dbo.RegistroReciclaje(UsuarioID,MaterialID,CantidadKg,FechaRegistro,PuntosObtenidos,Observaciones) VALUES(@UsuarioID,@MaterialID,@CantidadKg,@FechaRegistro,@Puntos,@Observaciones); UPDATE dbo.Usuario SET PuntosDisponibles=PuntosDisponibles+@Puntos WHERE UsuarioID=@UsuarioID; COMMIT; SELECT @Puntos AS PuntosObtenidos; END;
GO

CREATE OR ALTER PROCEDURE dbo.Canje_Listar AS SELECT c.CanjeID,c.UsuarioID,u.Nombre NombreUsuario,c.RecompensaID,r.Nombre NombreRecompensa,c.FechaCanje,c.PuntosUsados,c.Estado FROM dbo.Canje c INNER JOIN dbo.Usuario u ON u.UsuarioID=c.UsuarioID INNER JOIN dbo.Recompensa r ON r.RecompensaID=c.RecompensaID ORDER BY c.FechaCanje DESC,c.CanjeID DESC;
GO
CREATE OR ALTER PROCEDURE dbo.Canje_Realizar @UsuarioID INT,@RecompensaID INT AS BEGIN SET NOCOUNT ON; DECLARE @PuntosUsuario INT,@PuntosNecesarios INT,@Stock INT; SELECT @PuntosUsuario=PuntosDisponibles FROM dbo.Usuario WHERE UsuarioID=@UsuarioID AND Activo=1; SELECT @PuntosNecesarios=PuntosNecesarios,@Stock=Stock FROM dbo.Recompensa WHERE RecompensaID=@RecompensaID AND Activa=1; IF @PuntosUsuario IS NULL OR @PuntosNecesarios IS NULL OR @Stock<=0 OR @PuntosUsuario<@PuntosNecesarios THROW 50002,'No hay puntos suficientes o la recompensa no esta disponible.',1; BEGIN TRANSACTION; INSERT dbo.Canje(UsuarioID,RecompensaID,PuntosUsados) VALUES(@UsuarioID,@RecompensaID,@PuntosNecesarios); UPDATE dbo.Usuario SET PuntosDisponibles=PuntosDisponibles-@PuntosNecesarios WHERE UsuarioID=@UsuarioID; UPDATE dbo.Recompensa SET Stock=Stock-1 WHERE RecompensaID=@RecompensaID; COMMIT; END;
GO

CREATE OR ALTER PROCEDURE dbo.Estadisticas_Resumen AS SELECT COUNT(*) TotalRegistros,COALESCE(SUM(CantidadKg),0) TotalKg,COALESCE(SUM(PuntosObtenidos),0) TotalPuntos FROM dbo.RegistroReciclaje;
GO
CREATE OR ALTER PROCEDURE dbo.Estadisticas_PorMaterial AS SELECT m.Nombre Material,COALESCE(SUM(r.CantidadKg),0) TotalKg,COALESCE(SUM(r.PuntosObtenidos),0) TotalPuntos FROM dbo.Material m LEFT JOIN dbo.RegistroReciclaje r ON r.MaterialID=m.MaterialID GROUP BY m.Nombre ORDER BY TotalKg DESC;
GO

INSERT dbo.Material(Nombre,Categoria,PuntosPorKg) VALUES('Botellas PET','Plástico',10),('Cartón','Papel',8),('Latas de aluminio','Metal',15),('Vidrio','Vidrio',12);
INSERT dbo.Recompensa(Nombre,Descripcion,PuntosNecesarios,Stock) VALUES('Botella reutilizable','Reduce el uso de plástico de un solo uso.',100,20),('Bolsa ecológica','Bolsa reutilizable para compras.',150,15),('Kit de semillas','Semillas para crear un pequeño jardín.',250,10);
INSERT dbo.Usuario(Nombre,Correo,Telefono,Clave) VALUES('Administrador','admin@reciclaje.local','0000000000','123456');
GO
