use Northwind_S02_Lab;
go

select top(5) ProductID, ProductName, UnitPrice
from dbo.Products
where UnitPrice IS NOT NULL 
Order by ProductID;

create or alter function dbo.fn_s12_PrecioDescuento(
	@Precio decimal(10,2), @Descuento decimal(5,2)
)
returns decimal(10,2)
as
begin
	if( @Precio is null or @Descuento is null or @Precio < 0 or @Descuento <0  or @Descuento>100 )
		return null;

	return round( @Precio * (1 - @Descuento/100.0),2);
end;
go
select dbo.fn_s12_PrecioDescuento(100.00,15.00) as conDescuento;
select dbo.fn_s12_PrecioDescuento(100.00,0.00) as sinDescuento;
select dbo.fn_s12_PrecioDescuento(100.00,110.00) as descuentoInvalido;