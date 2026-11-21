use Northwind_S02_Lab;
go

select top(5) EmployeeID, FirstName, LastName 
from dbo.Employees
order by EmployeeID;

create or alter function dbo.fn_s12_NombreCompleto(@EmpleadoID int)
returns nvarchar(100)
as
begin
	declare @NombreCompleto nvarchar(100);
	select @NombreCompleto = concat(FirstName, ' ', LastName)
	from dbo.Employees
	where EmployeeID = @EmpleadoID;
	return @NombreCompleto;
end;
go

select dbo.fn_s12_NombreCompleto(5) as NombreEmpleado;
select dbo.fn_s12_NombreCompleto(-1) as NombreEmpleado;