CREATE TABLE [dbo].[Salaries] (

	[SalaryID] int NULL, 
	[EmployeeID] int NULL, 
	[SalaryAmount] decimal(10,2) NULL, 
	[Bonus] decimal(10,2) NULL, 
	[Deductions] decimal(10,2) NULL, 
	[PayDate] date NULL, 
	[Year] int NULL, 
	[Month] int NULL
);