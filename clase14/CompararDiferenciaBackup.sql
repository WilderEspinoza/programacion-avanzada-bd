use S14_BackupLab;
go
insert into dbo.Pedidos values(103,'Cliente Pepe', 900);
select * from dbo.Pedidos;
USE master;
DECLARE @dir nvarchar(4000) = CONVERT(nvarchar(4000),
    SERVERPROPERTY('InstanceDefaultBackupPath'));
IF @dir IS NULL THROW 51000, 'Ruta de backup no disponible.', 1;
DECLARE @file nvarchar(4000) = CONCAT(@dir,
    CASE WHEN RIGHT(@dir,1) = '\' THEN '' ELSE '\' END,
    'S14_EJ03_DIFF2_', CONVERT(nvarchar(36), NEWID()), '.bak');
BACKUP DATABASE [S14_BackupLab]
TO DISK = @file
WITH DIFFERENTIAL, CHECKSUM, NAME = 'S14_EJ03_DIFF2', STATS = 10;
SELECT @file AS ArchivoGenerado;

use S14_BackupLab;
go
insert into dbo.Pedidos values(104,'Cliente Luigui', 1000);
select * from dbo.Pedidos;

/*Comparar bases diferenciales*/

SELECT name, type, checkpoint_lsn, database_backup_lsn,
differential_base_lsn, backup_finish_date
FROM msdb.dbo.backupset
WHERE name IN ('S14_EJ03_DIFF2','S14_EJ03_DIFF1', 'S14_EJ02_FULL')
ORDER BY backup_set_id