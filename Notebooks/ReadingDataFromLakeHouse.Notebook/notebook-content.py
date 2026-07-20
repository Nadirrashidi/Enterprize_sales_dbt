# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "dea4f12e-4a91-439a-b217-9ddae769951c",
# META       "default_lakehouse_name": "Githubdata",
# META       "default_lakehouse_workspace_id": "13f58150-d5e2-4e79-847f-e113e9d97e1e",
# META       "known_lakehouses": [
# META         {
# META           "id": "dea4f12e-4a91-439a-b217-9ddae769951c"
# META         }
# META       ]
# META     }
# META   }
# META }

# MARKDOWN ********************

# # **Read Data**
# 
# 


# CELL ********************

df = spark.read.format("csv").option("header","true").load("abfss://13f58150-d5e2-4e79-847f-e113e9d97e1e@onelake.dfs.fabric.microsoft.com/dea4f12e-4a91-439a-b217-9ddae769951c/Files/RawData/AdventureWorks_Calendar")
# df now is a Spark DataFrame containing CSV data from "Files/RawDataADLS/returns.csv".
display(df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
