-- Registrar los tiempos y revisar o simular los cambios
use S15_Origen;

UPDATE S15_Origen.dbo.ControlRecuperacion
 SET AntesBueno = GETDATE() WHERE Id = 1;
WAITFOR DELAY '00:00:02';
UPDATE S15_Origen.dbo.Pedidos
 SET Importe = 80.00 WHERE PedidoID = 4;
WAITFOR DELAY '00:00:02';
UPDATE S15_Origen.dbo.ControlRecuperacion
 SET AntesError = GETDATE() WHERE Id = 1;
WAITFOR DELAY '00:00:02';
UPDATE S15_Origen.dbo.Pedidos
 SET Importe = 0.00 WHERE PedidoID = 1;
SELECT * FROM S15_Origen.dbo.ControlRecuperacion;
SELECT PedidoID, Importe FROM [S15_Origen].dbo.Pedidos
ORDER BY PedidoID;
SELECT COUNT(*) AS Cantidad, SUM(Importe) AS Total
FROM [S15_Origen].dbo.Pedidos;