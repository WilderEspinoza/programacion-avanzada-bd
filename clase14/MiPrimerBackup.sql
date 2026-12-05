use S14_BackupLab;
go

select * from dbo.Pedidos order by PedidoID;

use master
declare @dir nvarchar(4000) = convert(nvarchar(4000), serverproperty('InstanceDefaultBackupPath'));
if @dir is null throw 51000, 'Ruta de backup no disponible', 1;
DECLARE @file nvarchar(4000) = CONCAT(@dir,
    CASE WHEN RIGHT(@dir,1) = '\' THEN '' ELSE '\' END,
    'S14_EJ02_FULL_', CONVERT(nvarchar(36), NEWID()), '.bak');
backup database [S14_BackupLab]
to disk = @file
with checksum, Name = 'S14_EJ02_FULL_', stats = 10;

select @file as ArchivoBackup;

  