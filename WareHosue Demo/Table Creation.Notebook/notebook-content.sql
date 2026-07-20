-- Fabric notebook source

-- METADATA ********************

-- META {
-- META   "kernel_info": {
-- META     "name": "sqldatawarehouse"
-- META   },
-- META   "dependencies": {
-- META     "warehouse": {
-- META       "default_warehouse": "1d1ec51d-75ac-a4ff-43a8-5cfb57f16484",
-- META       "known_warehouses": [
-- META         {
-- META           "id": "1d1ec51d-75ac-a4ff-43a8-5cfb57f16484",
-- META           "type": "Datawarehouse"
-- META         }
-- META       ]
-- META     }
-- META   }
-- META }

-- CELL ********************

-- Create table with DATETIME2(6)
CREATE TABLE MyNewTable (
    ID INT,
    Name VARCHAR(100)
);



-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

INSERT INTO MyNewTable (ID, Name)
VALUES
(1, 'Trail Version'),  -- returns DATETIME2(7), auto-truncated to (6)
(2, 'Power BI User');


-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

Select * from MyNewTable

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

INSERT INTO MyNewTable (ID, Name)
VALUES
(3, 'test'),  -- returns DATETIME2(7), auto-truncated to (6)
(5, 'Power BI');

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

Select * from MyNewTable

-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }

-- CELL ********************

EXEC sp_rename 'MyNewTable', 'CustomerOrders';



-- METADATA ********************

-- META {
-- META   "language": "sql",
-- META   "language_group": "sqldatawarehouse"
-- META }
