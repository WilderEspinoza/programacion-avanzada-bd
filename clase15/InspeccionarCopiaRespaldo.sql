-- Inspecciinar un respaldo antes de restaurar
--leer emcabezados

RESTORE HEADERONLY
FROM DISK = 'C:\S15Lab\Backup\S15_full.bak';

--Consultar los nombres logicos
RESTORE FILELISTONLY
FROM DISK = 'C:\S15Lab\Backup\S15_full.bak' WITH FILE = 1;

-- Verificar la legibilidad del respaldo
RESTORE VERIFYONLY
FROM DISK = 'C:\S15Lab\Backup\S15_full.bak' WITH FILE = 1 ,CHECKSUM;