USE Northwind_S02_Lab;
GO



CREATE PROCEDURE dbo.usp_s09_catalogo
AS
BEGIN
SET NOCOUNT ON;
    SELECT TOP (10) p.ProductID, p.ProductName,
       c.CategoryName, p.UnitPrice, p.UnitsInStock
    FROM dbo.Products AS p
    INNER JOIN dbo.Categories AS c ON c.CategoryID = p.CategoryID
    ORDER BY p.ProductID;
END;
GO


EXEC dbo.usp_s09_catalogo;
