-- Restaurar backup tipo full en un nuevo destino

USE master;
IF DB_ID('S15_EJ02') IS NOT NULL
    THROW 50001, 'Destino existente: detener y elegir otro nombre.', 1;
RESTORE DATABASE [S15_EJ02]
FROM DISK = 'C:\S15Lab\Backup\S15_full.bak'
WITH FILE = 1, RECOVERY,
 MOVE 'S15_Data' TO 'C:\S15Lab\Data\S15_EJ02.mdf',
 MOVE 'S15_Log' TO 'C:\S15Lab\Data\S15_EJ02_log.ldf',
 STATS = 10;