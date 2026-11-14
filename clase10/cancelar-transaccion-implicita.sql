USE Northwind_S02_Lab;
GO

SET IMPLICIT_TRANSACTIONS OFF;
IF @@ROWCOUNT <> 0 THROW 51102, 'Existe una transaccion pendiente', 1;
DECLARE @PaisAntes NVARCHAR(15);
SELECT @PaisAntes = Country FROM dbo.S10_ClientesLab WHERE CustomerID = 'ALFKI';
SET IMPLICIT_TRANSACTIONS ON;
BEGIN TRY
	UPDATE dbo.S10_ClientesLab SET Country = 'Peru' WHERE CustomerID = 'ALFKI';
	SELECT Country AS PaisProvisional, @@TRANCOUNT as Transacciones
	FROM dbo.S10_ClientesLab WHERE CustomerID = 'ALFKI';
	ROLLBACK TRANSACTION;
	SET IMPLICIT_TRANSACTIONS OFF;
END TRY
BEGIN CATCH
	IF XACT_STATE() <> 0 ROLLBACK TRANSACTION
	SET IMPLICIT_TRANSACTIONS OFF;
	THROW;
END CATCH
SELECT @PaisAntes as PaisAntes, Country as PaisDespues, @@TRANCOUNT as TransaccionesPendientes
FROM dbo.S10_ClientesLab WHERE CustomerID = 'ALFKI';