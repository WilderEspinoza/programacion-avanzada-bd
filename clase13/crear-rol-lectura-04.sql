/*Crear un rol lector con priviligeios minimos*/

/*1. Declarar rol y membresia*/


IF DATABASE_PRINCIPAL_ID('rol_lectura_pedidos') IS NULL
	CREATE ROLE rol_lectura_pedidos;
IF IS_ROLEMEMBER('rol_lectura_pedidos', 'lector_s13') =0
	ALTER ROLE rol_lectura_pedidos ADD MEMBER lector_s13;

/*2. Conceder acceso al objeto*/

GRANT SELECT ON OBJECT::dbo.PedidosLab TO rol_lectura_pedidos

/*3. Verificar la pertenencia y el permiso registrado*/

SELECT r.name as Rol, m.name as Miembro
FROM sys.database_role_members rm
JOIN sys.database_principals r on r.principal_id = rm.role_principal_id
JOIN sys.database_principals m on m.principal_id = rm.member_principal_id
WHERE r.name = 'rol_lectura_pedidos';