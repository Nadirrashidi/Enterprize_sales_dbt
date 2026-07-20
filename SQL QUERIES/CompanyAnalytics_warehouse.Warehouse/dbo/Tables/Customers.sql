CREATE TABLE [dbo].[Customers] (

	[CustomerID] int NULL, 
	[CustomerName] varchar(100) NULL, 
	[City] varchar(50) NULL, 
	[Country] varchar(50) NULL, 
	[RegistrationDate] date NULL, 
	[TotalPurchase] decimal(12,2) NULL, 
	[LoyaltyPoints] int NULL
);