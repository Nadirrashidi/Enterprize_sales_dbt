# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "4a72d6c5-f088-4fc4-9037-205590daf440",
# META       "default_lakehouse_name": "Pyspark_Practice",
# META       "default_lakehouse_workspace_id": "13f58150-d5e2-4e79-847f-e113e9d97e1e",
# META       "known_lakehouses": [
# META         {
# META           "id": "4a72d6c5-f088-4fc4-9037-205590daf440"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

from pyspark.sql import Row
from pyspark.sql.functions import col

# 1. Sales Data
sales_data = [Row(SaleID=1, ProductID=101, Amount=600, Date="2026-07-01"),
              Row(SaleID=2, ProductID=102, Amount=400, Date="2026-07-02"),
              Row(SaleID=3, ProductID=101, Amount=1200, Date="2026-07-03")]
df_sales = spark.createDataFrame(sales_data)

# 2. Products Data
product_data = [Row(ProductID=101, ProductName="Laptop", Category="Electronics"),
                Row(ProductID=102, ProductName="Mouse", Category="Accessories")]
df_products = spark.createDataFrame(product_data)

# 3. Customers Data
customer_data = [Row(SaleID=1, CustomerName="Rahul"),
                 Row(SaleID=2, CustomerName="Priya"),
                 Row(SaleID=3, CustomerName="Amit")]
df_customers = spark.createDataFrame(customer_data)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Agar aapko df_sales ko Lakehouse me 'SalesTable' naam se save karna hai:
df_sales.write.format("delta").mode("overwrite").saveAsTable("Sales")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Agar aapko df_sales ko Lakehouse me 'SalesTable' naam se save karna hai:
df_products.write.format("delta").mode("overwrite").saveAsTable("Products")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Agar aapko df_sales ko Lakehouse me 'SalesTable' naam se save karna hai:
df_customers.write.format("delta").mode("overwrite").saveAsTable("Customers")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# filter out all the records from df_sales where the Amount is greater than 500
from pyspark.sql.functions import col
df_sales=spark.read.table("sales")

df_filtered = df_sales.filter(col("Amount") > 500)
df_filtered.head(5)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# df_sales DataFrame. I need a new DataFrame that contains only the SaleID and Amount columns. Also, 
# I need to add a new column called Tax, which is calculated as 10% of the Amount (Amount * 0.10)

df_sales_select=df_sales.select("SaleID","Amount")
df_sales_select.head(10)

df_final=df_sales_select.withColumn("Tax",col("Amount")*0.10)
df_final.head(10)


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Joined the data frames and find out the sum categogry wise

from pyspark.sql.functions import sum, col

# Pehle imports check karo
df_joined = df_sales.join(df_products, "ProductID", "inner")

# Ab sum() function wahi use hoga jo PySpark ka hai, na ki Python ka default sum()
df_grouped = df_joined.groupBy("Category").agg(sum("Amount"))

df_grouped.show()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df_Left_joined = df_sales.join(df_products, "ProductID", "left")
df_Left_joined

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df_grouped = df_Left_joined.groupBy("Category").agg(sum("Amount"))
df_Left_joined.show()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Handling Missing Values 
df_cleaned = df_joined.fillna("Unknown", subset=["Category"])

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# I want to add one conditional column in the df_sales like that 
from pyspark.sql.functions import when
df_cond=df_sales.withColumn("Segment", when(col("Amount") > 1000, "Premium").otherwise("Regular"))

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

df_cond.show()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

Amount > 1000: 'Premium'

Amount > 500 but <= 1000: 'Standard'

Otherwise: 'Budget'

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql.functions import col, when

df_cond = df_sales.withColumn("Segment", 
    when(col("Amount") > 1000, "Premium")
    .when((col("Amount") > 500) & (col("Amount") <= 1000), "Standard") # '&' for AND
    .otherwise("Budget")
)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

from pyspark.sql.window import Window
from pyspark.sql.functions import rank, col

# 1. Window define karo (Kiske andar, kis basis par?)
windowSpec = Window.partitionBy("Category").orderBy(col("Amount").desc())

# 2. Rank lagao
df_ranked = df_joined.withColumn("rank", rank().over(windowSpec))

# 3. Filter karo (Top 3 chahiye na?)
df_top3 = df_ranked.filter(col("rank") <= 3)

df_top3.show()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
