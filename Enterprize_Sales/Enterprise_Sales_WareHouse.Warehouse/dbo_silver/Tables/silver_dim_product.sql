CREATE TABLE [dbo_silver].[silver_dim_product] (

	[ProductID] varchar(8000) NULL, 
	[Category] varchar(8000) NULL, 
	[Subcategory] varchar(8000) NULL, 
	[ProductName] varchar(8000) NULL, 
	[StandardCost] decimal(10,2) NULL, 
	[ListPrice] decimal(10,2) NULL, 
	[PotentialProfitMarginPercent] decimal(5,2) NULL
);