USE Northwind_S02_Lab;
GO




CREATE PROCEDURE dbo.usp_s09_ConsultaStockEstado
	@ProductID INT,
	@Stock INT OUTPUT
AS
BEGIN
	SET NOCOUNT ON;
	SET @Stock = NULL;
	IF(@ProductID <= 0) RETURN 20;

	IF NOT EXISTS (SELECT 1 as Encontrados from dbo.Products where ProductID=@ProductID)
		RETURN 10;

	SELECT  @Stock= convert(int, coalesce(UnitsInStock,0))
	FROM dbo.Products
	order by ProductID;
	RETURN 0;

END;
GO

DECLARE @Id int = (Select min(ProductID) FROM dbo.Products);
DECLARE @Estado INT, @Stock int;
EXEC @Estado = dbo.usp_s09_ConsultaStockEstado @ProductID = @Id, @Stock = @Stock output;
SELECT @Id as IdBuscado, @Estado as codigo, @Stock as StrockEncontrado