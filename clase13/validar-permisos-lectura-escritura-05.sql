/*Demostraremos autorizacion positiva y negativa*/

/*1. Comprobar lectura permitida*/

execute as user = 'lector_s13';
select user_name() as UsuarioSimulado;
select PedidoID, Cliente, Total
from dbo.PedidosLab;
revert;

/*Comprobar modificacion denegada sin alterar datos*/
execute as user = 'lector_s13';
SELECT 
HAS_PERMS_BY_NAME('dbo.PedidosLab', 'OBJECT', 'SELECT') AS PuedeLeer,
HAS_PERMS_BY_NAME('dbo.PedidosLab', 'OBJECT', 'INSERT') AS PuedeInsertar;
REVERT;