use Northwind_S02_Lab;
go

select top(5) CustomerID, ContactName from dbo.Customers
order by CustomerID;

declare @nombre nvarchar(50);
declare cur_s12_Cliente CURSOR LOCAL FAST_FORWARD FOR
	select top(5) ContactName from dbo.Customers
	order by CustomerID;
OPEN cur_s12_Cliente
FETCH NEXT FROM cur_s12_Cliente INTO @nombre;
while @@FETCH_STATUS = 0
begin
	print @nombre
	fetch next from cur_s12_Cliente INTO @nombre;
end
close cur_s12_Cliente;
deallocate cur_s12_Cliente;