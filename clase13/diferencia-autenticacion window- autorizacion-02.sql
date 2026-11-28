/*Diferenciar autenticacion de window, sql y autorización*/
select 
ORIGINAL_LOGIN() AS LoginOriginal,
SUSER_NAME() AS LoginContexto,
DB_NAME() AS BaseActual,
SERVERPROPERTY('IsIntegratedSecurityOnly') as SoloAutenticacionWindow

/*Distino un login y un usuario*/
select SUSER_NAME() as LoginInstancia,
USER_NAME() AS UsuarioBD,
DB_NAME() AS BaseActual