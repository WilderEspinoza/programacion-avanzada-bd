-- Crear tablas
use S15_Origen;

CREATE TABLE dbo.Pedidos (
 PedidoID int PRIMARY KEY, Importe decimal(10,2) NOT NULL);

CREATE TABLE dbo.ControlRecuperacion (
 Id int PRIMARY KEY, AntesBueno datetime NULL,
 AntesError datetime NULL);

INSERT dbo.Pedidos VALUES (1,100.00),(2,200.00);
INSERT dbo.ControlRecuperacion (Id) VALUES (1);

SELECT * FROM dbo.Pedidos ORDER BY PedidoID;