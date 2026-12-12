-- Comprobar instancias y rutas 
SELECT @@SERVERNAME AS Instancia,
 SERVERPROPERTY('ProductVersion') AS Version,
 SERVERPROPERTY('InstanceDefaultDataPath') AS RutaDatos,
 SERVERPROPERTY('InstanceDefaultBackupPath') AS RutaBackup;

 -- Confirmar que no exista transacciones abiertas
 SELECT @@TRANCOUNT AS TransaccionesAbierto,
 CASE WHEN(@@OPTIONS & 2)=2 THEN 'ON' ELSE 'OFF' END 
 AS ImplicitTransaction

 -- Crear BD aislada con archivos identificados
use master;
IF DB_ID('S15_Origen') IS NOT NULL
	THROW 5001,'Destino existente: detener  elegir otro nombre', 1;
create database S15_Origen
on primary (name = 'S15_Data', FILENAME = 'C:\S15Lab\Data\S15_Origen.mdf')
log on(name= 'S15_Log', FILENAME = 'C:\S15Lab\Data\S15_Origen_log.ldf');

-- Configuracion recuperacion
alter database S15_Origen set recovery full;
select recovery_model_desc from sys.databases
where name = 'S15_Origen'