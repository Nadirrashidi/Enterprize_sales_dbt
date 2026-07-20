CREATE TABLE [dbo].[Returns] (

	[ReturnID] int NOT NULL, 
	[OrderItemID] int NULL, 
	[ReturnDate] date NULL, 
	[ReturnReason] varchar(100) NULL, 
	[ReturnedAmount] decimal(10,2) NULL
);