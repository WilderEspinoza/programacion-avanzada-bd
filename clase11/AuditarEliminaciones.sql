/*Se elimina un producto del catalogo de la empresa y el equipo necesita saber que producto desaparecio*/

use Northwind_S02_Lab;
go

if OBJECT_ID('dbo.S11_EJ03_Bajas','U') IS NOT NULL DROP TABLE dbo.S11_EJ03_Bajas;
if OBJECT_ID('dbo.S11_EJ03_Productos','U') IS NOT NULL DROP TABLE dbo.S11_EJ03_Productos;

CREATE TABLE dbo.S11_EJ03_Productos(
	ProductID INT PRIMARY KEY,
	Nombre NVARCHAR(60)
);

CREATE TABLE dbo.S11_EJ03_Bajas(
	BajaID INT IDENTITY PRIMARY KEY,
	ProductID INT,
	Nombre NVARCHAR(60),
	Fecha datetime2 default Sysdatetime()
);

INSERT INTO dbo.S11_EJ03_Productos VALUES (1, ' Cuaderno'),(2, 'Folder'),(3, 'Lapicero');

/*Crear triger para registrar en la tabla bajas en caso se elimine algun producto*/

CREATE OR ALTER TRIGGER dbo.S11_EJ03_trg_AfterDelete
ON dbo.S11_EJ03_Productos AFTER DELETE
AS
BEGIN
	SET NOCOUNT ON
	INSERT INTO dbo.S11_EJ03_Bajas (ProductID, Nombre)
	SELECT d.ProductID, d.Nombre FROM deleted as d;
END;
GO

/*Validar que se esta insertando en la tabla bajas el producto eliminado*/
delete from dbo.S11_EJ03_Productos where ProductID in (1,2);
select * from dbo.S11_EJ03_Productos;
select * from dbo.S11_EJ03_Bajas;