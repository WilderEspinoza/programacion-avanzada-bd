/*Historial de respaldo*/
SELECT b.name, b.type, b.is_copy_only,
    b.backup_start_date, b.backup_finish_date,
    b.first_lsn, b.last_lsn, b.database_backup_lsn,
    m.physical_device_name
FROM msdb.dbo.backupset AS b
JOIN msdb.dbo.backupmediafamily AS m
    ON b.media_set_id = m.media_set_id
WHERE b.database_name = 'S14_BackupLab' AND b.name = 'S14_EJ02_FULL_'
ORDER BY b.backup_set_id DESC;