use Northwind_S02_Lab;
go

select top(5) p.ProductID, p.ProductName, p.SupplierID, s.CompanyName
from dbo.Products as p inner join
dbo.Suppliers as s
on s.SupplierID = p.SupplierID
order by p.ProductID;

create or alter function dbo.fn_s12_FichaProductosCategoria(@CategoriaID int)
returns @Ficha TABLE
(
	ProductID INT, ProductName nvarchar(50),
	Supplier nvarchar(100), UnitInStock int
)
as
begin
	insert into @Ficha(ProductID, ProductName,Supplier,  UnitInStock)
	select  p.ProductID, p.ProductName, s.CompanyName, p.UnitsInStock
	from dbo.Products as p inner join
	dbo.Suppliers as s
	on s.SupplierID = p.SupplierID
	where p.CategoryID = @CategoriaID;
	return;
end;
go

select * from dbo.fn_s12_FichaProductosCategoria(2) order by ProductID;
select count(*) as filas, count(distinct ProductID) AS ProductosUnicos
from dbo.fn_s12_FichaProductosCategoria(2) ;