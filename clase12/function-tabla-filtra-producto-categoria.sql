use Northwind_S02_Lab;
go

select top(8) ProductID, ProductName, CategoryID, UnitPrice
from dbo.Products
order by ProductID;

create or alter function dbo.fn_s12_ProductosCategoria(@CategoriaID int)
returns table
as
return(
	select ProductID, ProductName, CategoryID, UnitPrice, UnitsInStock
	from dbo.Products
	where CategoryID=@CategoriaID
)
go

select ProductID, ProductName, UnitPrice
from dbo.fn_s12_ProductosCategoria(1)
order by ProductName;

select count(*) as cantidadCategoria
from dbo.fn_s12_ProductosCategoria(2);