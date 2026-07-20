-- Fabric notebook source

-- METADATA ********************

-- META {
-- META   "kernel_info": {
-- META     "name": "synapse_pyspark"
-- META   },
-- META   "dependencies": {
-- META     "lakehouse": {
-- META       "default_lakehouse": "197fe88b-a49f-4f55-8cf7-ab804732e5e2",
-- META       "default_lakehouse_name": "Graph_Model_Map_Model_LakeHouse",
-- META       "default_lakehouse_workspace_id": "13f58150-d5e2-4e79-847f-e113e9d97e1e",
-- META       "known_lakehouses": [
-- META         {
-- META           "id": "197fe88b-a49f-4f55-8cf7-ab804732e5e2"
-- META         }
-- META       ]
-- META     }
-- META   }
-- META }

-- CELL ********************

CREATE TABLE Customers (
    CustomerId INT,
    CustomerName STRING,
    City STRING
)
USING DELTA;

INSERT INTO Customers VALUES
(1, 'Rahul', 'Bangalore'),
(2, 'Amit', 'Delhi'),
(3, 'Sneha', 'Mumbai');


-- METADATA ********************

-- META {
-- META   "language": "sparksql",
-- META   "language_group": "synapse_pyspark"
-- META }

-- CELL ********************

CREATE TABLE Stores (
    StoreId INT,
    StoreName STRING,
    City STRING,
    Latitude DOUBLE,
    Longitude DOUBLE
)
USING DELTA;

INSERT INTO Stores VALUES
(101, 'Reliance Digital', 'Bangalore', 12.9716, 77.5946),
(102, 'Croma', 'Delhi', 28.6139, 77.2090),
(103, 'Vijay Sales', 'Mumbai', 19.0760, 72.8777);

-- METADATA ********************

-- META {
-- META   "language": "sparksql",
-- META   "language_group": "synapse_pyspark"
-- META }

-- CELL ********************

CREATE TABLE Purchases (
    PurchaseId INT,
    CustomerId INT,
    StoreId INT,
    PurchaseAmount DOUBLE,
    PurchaseDate DATE
)
USING DELTA;

INSERT INTO Purchases VALUES
(1001, 1, 101, 45000, '2025-12-15'),
(1002, 2, 102, 30000, '2025-12-16'),
(1003, 3, 103, 25000, '2025-12-17'),
(1004, 1, 103, 15000, '2025-12-18');

-- METADATA ********************

-- META {
-- META   "language": "sparksql",
-- META   "language_group": "synapse_pyspark"
-- META }

-- CELL ********************

SELECT * FROM Customers 

-- METADATA ********************

-- META {
-- META   "language": "sparksql",
-- META   "language_group": "synapse_pyspark"
-- META }

-- CELL ********************

SELECT * FROM Stores

-- METADATA ********************

-- META {
-- META   "language": "sparksql",
-- META   "language_group": "synapse_pyspark"
-- META }
