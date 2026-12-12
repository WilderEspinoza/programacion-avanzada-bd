BACKUP DATABASE S15_Origen
TO DISK = 'C:\S15Lab\Backup\S15_full.bak'
WITH CHECKSUM, STATS = 10;

--Agregar nuevo pedido

INSERT S15_Origen.dbo.Pedidos VALUES (3,50.00);
SELECT PedidoID, Importe FROM [S15_Origen].dbo.Pedidos
ORDER BY PedidoID;
SELECT COUNT(*) AS Cantidad, SUM(Importe) AS Total
FROM [S15_Origen].dbo.Pedidos;

--Generar el respaldo diferencial
BACKUP DATABASE S15_Origen
TO DISK = 'C:\S15Lab\Backup\S15_diff.bak'
WITH DIFFERENTIAL, CHECKSUM, STATS = 10;

--Registrar una operacion post al backup diferencial
INSERT S15_Origen.dbo.Pedidos VALUES (5,75.00);
SELECT PedidoID, Importe FROM [S15_Origen].dbo.Pedidos
ORDER BY PedidoID;
SELECT COUNT(*) AS Cantidad, SUM(Importe) AS Total
FROM [S15_Origen].dbo.Pedidos;

--Respaldo en el primer tramo del log
BACKUP LOG S15_Origen
TO DISK = N'C:\S15Lab\Backup\S15_log1.trn'
WITH CHECKSUM, STATS = 10;