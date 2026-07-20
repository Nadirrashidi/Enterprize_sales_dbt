CREATE TABLE [dbo].[Orders] (

	[OrderID] int NOT NULL, 
	[OrderDate] date NULL, 
	[CustomerID] int NULL, 
	[SalespersonID] int NULL, 
	[OrderStatus] varchar(20) NULL, 
	[PaymentMode] varchar(20) NULL
);