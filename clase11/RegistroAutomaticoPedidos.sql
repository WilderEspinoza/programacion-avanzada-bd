/*En una plataforma de venta se registra un pedido pero el equipo de operaciones necesita una evidencia
de esa alta de la operacion*/

use Northwind_S02_Lab;
go


if OBJECT_ID('dbo.S11_EJ01_Auditoria', 'U')IS NOT NULL DROP TABLE dbo.S11_EJ01_Auditoria;
if OBJECT_ID('dbo.S11_EJ01_Pedidos', 'U')IS NOT NULL DROP TABLE dbo.S11_EJ01_Pedidos;

/*crear tablas para almacenar pedido y auditoria del pedido*/
CREATE TABLE S11_EJ01_Auditoria (
	AuditoriaID INT IDENTITY PRIMARY KEY, 
	PedidoID int NOT NULL, 
	Accion varchar(10) NOT NULL,
	Fecha datetime2 NOT NULL DEFAULT SYSDATETIME()
);


CREATE TABLE S11_EJ01_Pedidos(
	PedidoID INT NOT NULL PRIMARY KEY,
	Cliente varchar(60) NOT NULL
);

/*Crear disparador que insertar en auditoria un registro en base a la operacion de inserrtado
en la tabla pedido*/
CREATE OR ALTER TRIGGER dbo.S11_EJ01_trg_AfterInsert
ON dbo.S11_EJ01_Pedidos AFTER INSERT
AS
BEGIN
	SET NOCOUNT ON;
	INSERT INTO S11_EJ01_Auditoria (PedidoID, Accion)
	SELECT i.PedidoID, 'INSERT' from inserted as i;

END;
GO
/*insertar en la tabla pedido y verificar tabla auditoria*/
insert into dbo.S11_EJ01_Pedidos (PedidoID,Cliente )
values (1100, 'Luigui'), (1200, 'Fatima');
select * from S11_EJ01_Pedidos;
select * from S11_EJ01_Auditoria;
