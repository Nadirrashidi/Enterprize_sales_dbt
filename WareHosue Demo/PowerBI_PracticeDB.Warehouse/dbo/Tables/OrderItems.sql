CREATE TABLE [dbo].[OrderItems] (

	[OrderItemID] int NOT NULL, 
	[OrderID] int NULL, 
	[ProductID] int NULL, 
	[Quantity] int NULL, 
	[UnitPrice] decimal(10,2) NULL, 
	[DiscountPercent] decimal(5,2) NULL
);