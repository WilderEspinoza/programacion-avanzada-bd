/*El area comercial pide que los nuevos proveedor deben tener correo antes de ser registrados*/
use Northwind_S02_Lab;
go

if OBJECT_ID('dbo.S11_EJ04_Proveedores','U') IS NOT NULL DROP TABLE dbo.S11_EJ04_Proveedores;
CREATE TABLE dbo.S11_EJ04_Proveedores(
	ProveedorID INT PRIMARY KEY,
	Nombre NVARCHAR(60),
	Correo NVARCHAR(100) NULL
);

/*Crear un disparador que valide si el proveedor tiene correo para registrarlo */

CREATE OR ALTER TRIGGER dbo_S11_EJ04_trg_InsteadInsert
ON dbo.S11_EJ04_Proveedores INSTEAD OF INSERT
AS
BEGIN
	SET NOCOUNT ON;
	IF EXISTS (SELECT 1 FROM inserted WHERE NULLIF(LTRIM(RTRIM(Correo)), '') is NULL)
	BEGIN
		THROW 51004, 'Correo es obligatorio, registro rechazado', 1;
	END;
	INSERT INTO dbo.S11_EJ04_Proveedores(ProveedorID,Nombre,Correo)
	SELECT ProveedorID, Nombre, Correo FROM inserted;
END;
GO

/*Valodar registro de proveedor antes de insertarlo */

insert into dbo.S11_EJ04_Proveedores values (1, 'Luigui', 'luigui@gmail.com');

begin try
	insert into dbo.S11_EJ04_Proveedores values (1, 'Anthony','');
end try
begin catch
	select ERROR_MESSAGE() as ErrorEsperado
end catch;
select *  from S11_EJ04_Proveedores