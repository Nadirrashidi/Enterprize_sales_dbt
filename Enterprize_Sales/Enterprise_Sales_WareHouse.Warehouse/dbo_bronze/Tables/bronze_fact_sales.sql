CREATE TABLE [dbo_bronze].[bronze_fact_sales] (

	[SalesLineID] varchar(8000) NULL, 
	[OrderID] varchar(8000) NULL, 
	[OrderDateKey] bigint NULL, 
	[OrderDate] date NULL, 
	[CustomerID] varchar(8000) NULL, 
	[ProductID] varchar(8000) NULL, 
	[GeographyID] varchar(8000) NULL, 
	[Quantity] bigint NULL, 
	[UnitPrice] float NULL, 
	[GrossSales] float NULL, 
	[DiscountAmount] float NULL, 
	[NetSales] float NULL, 
	[TotalCost] float NULL, 
	[Profit] float NULL
);