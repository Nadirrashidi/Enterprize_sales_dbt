CREATE TABLE [dbo_bronze].[bronze_dim_product] (

	[ProductID] varchar(8000) NULL, 
	[Category] varchar(8000) NULL, 
	[Subcategory] varchar(8000) NULL, 
	[ProductName] varchar(8000) NULL, 
	[StandardCost] float NULL, 
	[ListPrice] bigint NULL
);