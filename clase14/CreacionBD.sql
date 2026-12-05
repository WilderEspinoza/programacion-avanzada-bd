/*Obtener informacion del servidor*/

SELECT @@SERVERNAME AS Instancia,
SERVERPROPERTY('Edition') as Edicion,
SERVERPROPERTY('ProductVersion')  as Version,
SERVERPROPERTY('InstanceDefaultBackupPath') as RutaBackup

/*Crear el laboratorio - BD - backup*/

use master;
if DB_ID('S14_BackupLab') IS NOT NULL
	THROW 5100, 'La base de datos ya existe', 1;
exec('create database [S14_BackupLab]');
alter database [S14_BackupLab] set recovery simple;


/*Crear TABLAS a la - BD - backup*/

use S14_BackupLab;

create table dbo.Pedidos(
	PedidoID INT NOT NULL PRIMARY KEY,
	Cliente nvarchar(60) not null,
	Importe decimal(10,2) not null
);
insert into dbo.Pedidos (PedidoID, Cliente, Importe)
values(101,'Cliente A', 120),
(102,'Cliente B', 90);
GO

SELECT * FROM dbo.Pedidos ORDER BY PedidoID;
