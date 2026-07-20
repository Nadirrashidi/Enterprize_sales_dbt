# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "5f830b2d-95c4-4a60-9f63-ba6c405f270b",
# META       "default_lakehouse_name": "RetailLakeHouse",
# META       "default_lakehouse_workspace_id": "13f58150-d5e2-4e79-847f-e113e9d97e1e",
# META       "known_lakehouses": [
# META         {
# META           "id": "5f830b2d-95c4-4a60-9f63-ba6c405f270b"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

# Read Lakehouse table using Spark
df_spark = spark.read.table("retail_sales")

# Convert to pandas DataFrame
Retail_df = df_spark.toPandas()




# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

Retail_df.head()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

Retail_df.info()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Total Sales
Retail_df['Total Amount'].sum()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Average Sales
Retail_df['Total Amount'].mean()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Maximum Sales 
Retail_df['Total Amount'].max()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Minimum Sales 
Retail_df['Total Amount'].min()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Total Products  
len(Retail_df['Product Category'].unique())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(Retail_df[['Gender','Total Amount']])

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(Retail_df[['Product Category','Total Amount']])

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(Retail_df[['Total Amount','Product Category']])

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

import pandas as pd 
Retail_df['Date'] = pd.to_datetime(Retail_df['Date'])


Retail_df['Year-Month'] = Retail_df['Date'].dt.strftime('%Y-%m')


monthly_sales = Retail_df.groupby(['Year-Month', 'Product Category'])['Total Amount'].sum().reset_index()


display(monthly_sales)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

Pair_Plot_df = Retail_df.copy(deep=True)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

Pair_Plot_df.head(5)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

Pair_Plot_df.drop(columns=['Transaction ID','Customer ID','Date','Year-Month'], inplace=True)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

Pair_Plot_df.head(5)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

import seaborn as sns
sns.pairplot(Pair_Plot_df)



# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(Pair_Plot_df[['Age','Total Amount','Gender']])


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(Pair_Plot_df[['Total Amount','Quantity']])

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(Pair_Plot_df[['Age','Product Category','Gender']])

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# 1. Calculate the 'Whale' threshold (Top 10% of spenders)
threshold = Pair_Plot_df['Total Amount'].quantile(0.90)

# 2. Filter the dataset for these High-Value Customers (HVC)
whales_df = Pair_Plot_df[Pair_Plot_df['Total Amount'] >= threshold]

# 3. Profile the Whales: What is their average age and top category?
avg_age_whales = whales_df['Age'].mean()
top_category_whales = whales_df['Product Category'].mode()[0]
avg_quantity_whales = whales_df['Quantity'].mean()

print(f"--- VIP Customer Profile ---")
print(f"Spending Threshold: {threshold}")
print(f"Average VIP Age: {avg_age_whales:.1f}")
print(f"Preferred Category: {top_category_whales}")
print(f"Avg Units per VIP Purchase: {avg_quantity_whales:.1f}")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

whales_df 


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Count genders in the VIP group
vip_gender_counts = whales_df['Gender'].value_counts()

# Calculate the percentage
vip_gender_pct = whales_df['Gender'].value_counts(normalize=True) * 100

print("--- VIP Gender Breakdown ---")
print(vip_gender_counts)
print(f"\nPercentage Split:\n{vip_gender_pct}")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Check if VIPs buy many of one item or one expensive item
quantity_analysis = whales_df.groupby('Product Category')['Quantity'].mean()

print("\n--- VIP Quantity by Category ---")
print(quantity_analysis)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# 1. Create a table that shows Quantity for each Category per Gender/Age group
pivot_df = whales_df.pivot_table(index=['Age', 'Gender'], 
                                 columns='Product Category', 
                                 values='Quantity', 
                                 aggfunc='sum').fillna(0)

# 2. Look for correlations (Does buying 'Beauty' correlate with buying 'Electronics'?)
correlation_matrix = pivot_df.corr()

print("--- Category Correlation (The 'Combo' Factor) ---")
display(print(correlation_matrix))


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

sns.heatmap(correlation_matrix, 
            annot=True, 
            fmt=".2f", 
            cmap="RdBu_r", 
            center=0,
            linewidths=1.5, 
            linecolor='white',
            annot_kws={
                'size': 16, 
                'color': 'red', 
                'weight': 'bold'
            })

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# 1. Create the VIP list as a clean COPY to avoid warnings
threshold = Pair_Plot_df['Total Amount'].quantile(0.90)
whales_df = Pair_Plot_df[Pair_Plot_df['Total Amount'] >= threshold].copy()

# 2. Now calculate Price per Unit (this will not trigger a warning)
whales_df['Price_Per_Unit'] = whales_df['Total Amount'] / whales_df['Quantity']

# 3. Find the average price per unit for each category
unit_price_analysis = whales_df.groupby('Product Category')['Price_Per_Unit'].mean()

print("--- VIP Price per Unit (Luxury Check) ---")
print(unit_price_analysis)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
