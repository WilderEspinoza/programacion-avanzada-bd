/*El area comercial modifica precios y necesita recuperar el valor anterior de precio de cada producto,
no solamente su valor actual*/

use Northwind_S02_Lab;
go

if OBJECT_ID('dbo.S11_EJ02_Cambios','U') IS NOT NULL DROP TABLE dbo.S11_EJ02_Cambios;
if OBJECT_ID('dbo.S11_EJ02_Productos','U') IS NOT NULL DROP TABLE dbo.S11_EJ02_Productos;

CREATE TABLE dbo.S11_EJ02_Productos(
	ProductID INT PRIMARY KEY, 
	Nombre nvarchar(60),
	UnitPrice decimal (10,2)
);
CREATE TABLE dbo.S11_EJ02_Cambios(
	CambioID INT IDENTITY PRIMARY KEY,
	ProductID INT,
	PrecioAnterior decimal(10,2),
	PrecioNuevo decimal(10,2)
);
INSERT INTO dbo.S11_EJ02_Productos values(1,'Té',10),(2, 'Café', 30);
SELECT * FROM dbo.S11_EJ02_Productos;

/*Creacion de trigger el cual registrara en la tabla cambio actualicaciones de precio de cada producto*/

CREATE OR ALTER TRIGGER dbo. S11_EJ02_trg_AfterUpdate
ON dbo.S11_EJ02_Productos AFTER UPDATE
AS
BEGIN
	SET NOCOUNT ON;
	INSERT INTO dbo.S11_EJ02_Cambios (ProductID,PrecioAnterior,PrecioNuevo )
	SELECT i.ProductID, d.UnitPrice, i.UnitPrice
	FROM inserted AS i JOIN deleted as d on d.ProductID = i.ProductID
	WHERE i.UnitPrice <> d.UnitPrice
END;
GO

/*validar que se esta insertando en la tabla cambios al actualizar el precio del producto*/
UPDATE dbo.S11_EJ02_Productos SET UnitPrice = UnitPrice+5 WHERE ProductID in (1,2);
select * from dbo.S11_EJ02_Cambios order by CambioID;
UPDATE dbo.S11_EJ02_Productos SET Nombre = 'Pantalla' WHERE ProductID =1;
select * from dbo.S11_EJ02_Cambios order by CambioID;