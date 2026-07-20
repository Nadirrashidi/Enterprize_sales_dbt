# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "783ac1da-c39d-4f40-b349-ad8710bc07ae",
# META       "default_lakehouse_name": "ZomatoDataLake",
# META       "default_lakehouse_workspace_id": "13f58150-d5e2-4e79-847f-e113e9d97e1e",
# META       "known_lakehouses": [
# META         {
# META           "id": "783ac1da-c39d-4f40-b349-ad8710bc07ae"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

# Convert the Table in the Data frame 
df_spark = spark.read.table("Country")

# Convert to pandas DataFrame
Country_df = df_spark.toPandas()

# Preview
Country_df.head()


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Convert the Table in the Data frame 
df_spark = spark.read.table("restaurant")

# Convert to pandas DataFrame
restaurant_df = df_spark.toPandas()

# Preview
restaurant_df.head()


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

#Total Restaurant 
display(restaurant_df["RestaurantID"].count())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

#Total city
display(restaurant_df["City"].nunique())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

#Total Country
display(restaurant_df["CountryCode"].nunique())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

#Avergae Rating
display(restaurant_df["Rating"].mean())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Total Votes
restaurant_df["Votes"].sum()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Total Cusines 
restaurant_df["Cuisines"].nunique()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

#Has Online Delivery 

Has_Online_delivery_df = restaurant_df[["HasOnlinedelivery","RestaurantID"]]
display(Has_Online_delivery_df)


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(Has_Online_delivery_df.groupby("HasOnlinedelivery")["RestaurantID"].count().reset_index())


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Has Table booking
Has_Table_booking_df=restaurant_df[["HasTablebooking","RestaurantID"]]
display(Has_Table_booking_df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Has Table booking
display(Has_Table_booking_df.groupby("HasTablebooking")["RestaurantID"].count().reset_index())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# No. Restaurants by Cuisines
No_Restaurants_by_Cuisines_df=restaurant_df[["Cuisines","RestaurantID"]]
display(No_Restaurants_by_Cuisines_df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(No_Restaurants_by_Cuisines_df.groupby("Cuisines")["RestaurantID"].count().sort_values(ascending=False).reset_index())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

merged_df = restaurant_df.merge(Country_df, 
                                 left_on="CountryCode", 
                                 right_on="countryID", 
                                 how="left")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

merged_df

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

cuisine_counts = merged_df.groupby(["country name", "Cuisines"])["RestaurantID"].count().sort_values(ascending=False)

cuisine_counts 

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

#No. Restaurants by Cuisines
canada_cuisines_df=merged_df[merged_df["country name"] == "Canada"].groupby("Cuisines")["RestaurantID"].count().sort_values(ascending=False)
canada_cuisines_df

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
