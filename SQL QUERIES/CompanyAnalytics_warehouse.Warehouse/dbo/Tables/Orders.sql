CREATE TABLE [dbo].[Orders] (

	[OrderID] int NULL, 
	[CustomerID] int NULL, 
	[EmployeeID] int NULL, 
	[OrderDate] date NULL, 
	[ShippedDate] date NULL, 
	[Amount] decimal(10,2) NULL, 
	[Status] varchar(20) NULL, 
	[PaymentType] varchar(20) NULL
);