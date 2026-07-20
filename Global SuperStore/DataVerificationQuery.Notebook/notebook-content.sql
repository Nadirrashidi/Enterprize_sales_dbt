-- Fabric notebook source

-- METADATA ********************

-- META {
-- META   "kernel_info": {
-- META     "name": "sqldatawarehouse"
-- META   },
-- META   "dependencies": {
-- META     "warehouse": {
-- META       "default_warehouse": "c5206933-ae12-46a1-a7ae-bf82657eb4a1",
-- META       "known_warehouses": [
-- META         {
-- META           "id": "c5206933-ae12-46a1-a7ae-bf82657eb4a1",
-- META           "type": "Lakewarehouse"
-- META         }
-- META       ]
-- META     }
-- META   }
-- META }

-- CELL ********************

Select sum(Sales) as 'Sum of Sales'  FROM [Globallake].[dbo].[Global-Superstore]

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

 Select Sum(Profit) AS 'Total profit 'FROM [Globallake].[dbo].[Global-Superstore]

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

Select Count(Distinct Category) as 'No of Category' FROM [Globallake].[dbo].[Global-Superstore]

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

Select Count(Distinct SubCategory) as 'No of Category' FROM [Globallake].[dbo].[Global-Superstore]

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

Select Top (5) Sum (Sales) as 'Total Sales' , Country  FROM [Globallake].[dbo].[Global-Superstore]
GROUP by Country ORDER by  'Total Sales' desc

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

Select Top 10 Sum (Sales) as 'Total Sales' , [ProductName]FROM [Globallake].[dbo].[Global-Superstore]
GROUP by [ProductName] ORDER by 'Total Sales' DESC

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

Select Sum(Profit) as 'Total profit',Category FROM [Globallake].[dbo].[Global-Superstore]
GROUP by Category 
order by 'Total profit' DESC

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

Select Sum(ShippingCost) as 'Total Shippingcost',Category FROM [Globallake].[dbo].[Global-Superstore]
GROUP by Category 
order by 'Total Shippingcost' DESC


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

select Category, sum(Sales) as 'Total Sales' , sum(Discount) as 'Total Discount' FROM [Globallake].[dbo].[Global-Superstore]
group by Category
order by [Total Sales] , [Total Discount] desc 

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************


select  Region , Round(sum(ShippingCost),2) as 'Total Shipping Cost' from [Globallake].[dbo].[Global-Superstore]
group by Region
order by [Total Shipping Cost] desc

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

SELECT TOP (100) [Segment],
			[City],
			[State],
			[Country],
			[Market],
			[Region],
			[Category],
			[Sales],
			[Quantity],
			[Discount],
			[Profit],
			[RowID],
			[OrderID],
			[OrderDate],
			[ShipDate],
			[ShipMode],
			[CustomerID],
			[CustomerName],
			[PostalCode],
			[ProductID],
			[SubCategory],
			[ProductName],
			[ShippingCost],
			[OrderPriority]
FROM [Globallake].[dbo].[Global-Superstore]

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
