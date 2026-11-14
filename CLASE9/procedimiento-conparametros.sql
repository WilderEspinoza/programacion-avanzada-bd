USE Northwind_S02_Lab;
GO

CREATE PROCEDURE dbo.usp_s09_ProductoPorCategoriaPrecio
	@CategoryID INT,
	@UnitPrice DECIMAL(10,2) =0


AS
BEGIN
	SET NOCOUNT ON;

	IF(@CategoryID <=0 OR @UnitPrice < 0)
	BEGIN
		PRINT 'Parametros invalidos';
		return 20;
	END

	SELECT p.ProductID, p.ProductName, p.UnitPrice
	FROM dbo.Products AS p
	WHERE p.CategoryID = @CategoryID AND p.UnitPrice >=@UnitPrice
	ORDER BY p.UnitPrice DESC, P.ProductID;
END;


DECLARE @ESTADOS INT;
EXEC @ESTADOS = dbo.usp_s09_ProductoPorCategoriaPrecio @CategoryID = 2 , @UnitPrice=25;