/**Crear usuarios para este laboratio sin LOGIN*/

/*Crear entidades de prueba*/

USE S13_Seguridad_Lab;
GO

if DATABASE_PRINCIPAL_ID('lector_s13') IS NULL
	CREATE USER lector_s13 WITHOUT LOGIN;

IF DATABASE_PRINCIPAL_ID('auditor_s13') IS NULL
	CREATE USER auditor_s13 WITHOUT LOGIN;

/*Comprobar su tipo*/

SELECT name, type_desc, authentication_type_desc
FROM sys.database_principals
WHERE name IN ('lector_s13','auditor_s13' )
ORDER BY name;