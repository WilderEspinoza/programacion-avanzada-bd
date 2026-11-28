/*PREPARAR EL AMBIENTE (BD)*/
use master;
go
if DB_ID('S13_Seguridad_Lab') IS NULL
	CREATE DATABASE S13_Seguridad_Lab;
GO

USE S13_Seguridad_Lab;
GO
/*CONSTRUIDO DATOS PUBLICOS Y SENSIBLES*/
IF OBJECT_ID('dbo.PedidosLab') IS NULL
BEGIN
	CREATE TABLE dbo.PedidosLab
	(PedidoID INT PRIMARY KEY,
	Cliente NVARCHAR(60)  NOT NULL,
	Total DECIMAL(10,2) NOT NULL);
	INSERT dbo.PedidosLab VALUES (1,'Luigui',550);
END

IF OBJECT_ID('dbo.AuditoriaLab') IS NULL
BEGIN
	CREATE TABLE dbo.AuditoriaLab
	(EventoID INT PRIMARY KEY,
	Descripcion NVARCHAR(100) NOT NULL);
	INSERT dbo.AuditoriaLab VALUES(1, 'Inicio de Laboratorio');
END
/*VALIDA - COMPROBAR*/

SELECT 'Pedidos' as Objeto, count(*) as Filas from dbo.PedidosLab
UNION ALL
SELECT 'Auditoria', count(*) from dbo.AuditoriaLab;