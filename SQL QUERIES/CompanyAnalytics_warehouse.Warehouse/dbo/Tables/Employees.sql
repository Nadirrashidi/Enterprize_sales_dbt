CREATE TABLE [dbo].[Employees] (

	[EmployeeID] int NULL, 
	[FirstName] varchar(50) NULL, 
	[LastName] varchar(50) NULL, 
	[Email] varchar(100) NULL, 
	[Phone] varchar(20) NULL, 
	[HireDate] date NULL, 
	[JobTitle] varchar(50) NULL, 
	[Salary] decimal(10,2) NULL, 
	[CommissionPct] decimal(5,2) NULL, 
	[ManagerID] int NULL, 
	[DepartmentID] int NULL, 
	[JoinYear] int NULL, 
	[ExperienceYears] int NULL
);