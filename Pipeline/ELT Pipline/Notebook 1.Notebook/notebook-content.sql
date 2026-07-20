-- Fabric notebook source

-- METADATA ********************

-- META {
-- META   "kernel_info": {
-- META     "name": "sqldatawarehouse"
-- META   },
-- META   "dependencies": {
-- META     "lakehouse": {
-- META       "default_lakehouse_name": "",
-- META       "default_lakehouse_workspace_id": ""
-- META     },
-- META     "warehouse": {}
-- META   }
-- META }

-- CELL ********************

select * from 

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

SELECT TOP (100) [CustomerKey],
			[Prefix],
			[FirstName],
			[LastName],
			[BirthDate],
			[MaritalStatus],
			[Gender],
			[EmailAddress],
			[AnnualIncome],
			[TotalChildren],
			[EducationLevel],
			[Occupation],
			[HomeOwner]
FROM [Githubdata].[dbo].[adventureworks_customers]

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
