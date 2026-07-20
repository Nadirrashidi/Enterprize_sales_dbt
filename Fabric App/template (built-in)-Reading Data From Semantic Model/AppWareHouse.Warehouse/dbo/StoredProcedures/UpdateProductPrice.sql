CREATE PROCEDURE UpdateProductPrice
    @ProductID VARCHAR(50),
    @NewPrice DECIMAL(18,2)
AS
BEGIN
    UPDATE DimProduct
    SET ListPrice = @NewPrice
    WHERE ProductID = @ProductID;
END;