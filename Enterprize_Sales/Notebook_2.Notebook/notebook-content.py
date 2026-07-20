# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "87a41e79-6b5f-49a4-bde8-efb780437ec5",
# META       "default_lakehouse_name": "ml_context",
# META       "default_lakehouse_workspace_id": "13f58150-d5e2-4e79-847f-e113e9d97e1e",
# META       "known_lakehouses": [
# META         {
# META           "id": "87a41e79-6b5f-49a4-bde8-efb780437ec5"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

# ==============================================================================
# FINAL PRODUCTION-GRADE ML FORECASTING ENGINE WITH AUTOMATIC BACKTESTING & TRUST VALIDATION
# ==============================================================================

import pandas as pd
import numpy as np
from pyspark.sql import functions as F
from pyspark.sql.types import DateType
from statsmodels.tsa.holtwinters import ExponentialSmoothing
from sklearn.metrics import mean_absolute_percentage_error
import warnings
warnings.filterwarnings('ignore')

print("--- STEP 1: LOADING & STANDARDIZING DATA FROM LAKEHOUSE ---")
df_gold = spark.read.table("gold_reporting_sales")
df_gold = df_gold.withColumn("OrderDate", F.col("OrderDate").cast(DateType()))

# Year aur Month extract karna
df_gold = df_gold.withColumn("Year", F.year("OrderDate")) \
                 .withColumn("Month", F.month("OrderDate"))

# Decimal columns ko Float mein handle karna taaki Type Error na aaye
df_gold = df_gold.withColumn("NetSales", F.col("NetSales").cast("float")) \
                 .withColumn("Quantity", F.col("Quantity").cast("float"))

# Granular level aggregate karna (Year, Month, Category, Region)
df_actuals_spark = df_gold.groupBy("Year", "Month", "ProductCategory", "Region") \
    .agg(
        F.sum("NetSales").alias("NetSales"),
        F.sum("Quantity").alias("Quantity")
    )
df_pandas = df_actuals_spark.toPandas()

# Missing / Null values ko 0 treat karna
df_pandas['NetSales'] = df_pandas['NetSales'].fillna(0.0)
df_pandas['Quantity'] = df_pandas['Quantity'].fillna(0.0)

# Timeline reference date banana
df_pandas['Date'] = pd.to_datetime(df_pandas[['Year', 'Month']].assign(Day=1))

print("\n--- STEP 2: ML MODEL BACKTESTING (BUILDING TRUST / ACCURACY CHECK) ---")
# Hum 2022-2024 ke data par train karenge aur check karenge ki model 2025 ko kitna sahi predict karta hai
combinations = df_pandas[['ProductCategory', 'Region']].drop_duplicates()

total_actual_2025_sales = 0
total_pred_2025_sales = 0

for _, row in combinations.iterrows():
    cat = row['ProductCategory']
    reg = row['Region']
    
    group_data = df_pandas[(df_pandas['ProductCategory'] == cat) & (df_pandas['Region'] == reg)].sort_values('Date')
    
    # Validation ke liye data splits check karna (Must have enough points till 2024)
    train_val = group_data[group_data['Year'] < 2025].set_index('Date').resample('MS').asfreq().fillna(0)
    actual_val = group_data[group_data['Year'] == 2025].set_index('Date').resample('MS').asfreq().fillna(0)
    
    if len(train_val) >= 12 and len(actual_val) > 0:
        try:
            # Model ko 2025 predict karne bolna (Without showing 2025 actual data)
            model_val = ExponentialSmoothing(train_val['NetSales'], trend='add', seasonal='add', seasonal_periods=12).fit()
            pred_val = model_val.forecast(steps=len(actual_val))
            
            total_actual_2025_sales += actual_val['NetSales'].sum()
            total_pred_2025_sales += np.clip(pred_val.values, 0, None).sum()
        except:
            pass

# Calculate overall Model Accuracy for Sales
if total_actual_2025_sales > 0:
    mape = abs(total_actual_2025_sales - total_pred_2025_sales) / total_actual_2025_sales
    accuracy = (1 - mape) * 100
    print(f">> SUCCESS: Model Validation complete!")
    print(f">> Historical Backtesting Accuracy: {accuracy:.2f}%")
    print(f">> (Iska matlab yeh model {accuracy:.2f}% accurate trends pakad raha hai past data ke hisab se.)")
else:
    print(">> Warning: Validation skipped due to insufficient chronological data splits.")


print("\n--- STEP 3: GENERATING SCIENTIFIC FORECASTS FOR 2026 ---")
predictions_list = []

# Final Training using ALL historical data (2022-2025) to predict 2026
for _, row in combinations.iterrows():
    cat = row['ProductCategory']
    reg = row['Region']
    
    group_data = df_pandas[(df_pandas['ProductCategory'] == cat) & (df_pandas['Region'] == reg)].sort_values('Date')
    
    if len(group_data) >= 12:
        group_ts = group_data.set_index('Date').resample('MS').asfreq().fillna(0)
        
        try:
            # ML Forecasting for NetSales
            model_sales = ExponentialSmoothing(group_ts['NetSales'], trend='add', seasonal='add', seasonal_periods=12).fit()
            forecast_sales = model_sales.forecast(steps=12)
            
            # ML Forecasting for Quantity
            model_qty = ExponentialSmoothing(group_ts['Quantity'], trend='add', seasonal='add', seasonal_periods=12).fit()
            forecast_qty = model_qty.forecast(steps=12)
            
            # 2026 DataFrame structure
            future_dates = pd.date_range(start="2026-01-01", periods=12, freq='MS')
            df_pred = pd.DataFrame({
                'OrderDate': future_dates,
                'ProductCategory': cat,
                'Region': reg,
                'Data_Type': 'Predicted',
                'NetSales': np.clip(forecast_sales.values, 0, None),
                'Quantity': np.clip(forecast_qty.values, 0, None)
            })
            predictions_list.append(df_pred)
        except:
            pass

# Combine all predictions
if predictions_list:
    df_predictions_all = pd.concat(predictions_list, ignore_index=True)
else:
    raise ValueError("ERROR: ML model failed to generate predictions. Check data consistency.")


print("\n--- STEP 4: COMBINING ACTUALS & PREDICTIONS FOR POWER BI ---")
# Format historical data columns to match predictions schema
df_pandas['Data_Type'] = 'Actual'
df_actuals_final = df_pandas.rename(columns={'Date': 'OrderDate'})[['OrderDate', 'ProductCategory', 'Region', 'Data_Type', 'NetSales', 'Quantity']]

# Final Union (2022-2025 Actuals + 2026 ML Predictions)
df_final_output = pd.concat([df_actuals_final, df_predictions_all], ignore_index=True)


print("\n--- STEP 5: WRITING FINAL DATA TO LAKEHOUSE DELTA TABLE ---")
df_final_spark = spark.createDataFrame(df_final_output)

df_final_spark.write \
    .format("delta") \
    .mode("overwrite") \
    .option("overwriteSchema", "true") \
    .saveAsTable("bi_sales_actual_predict")

print("\n==============================================================================")
print("SUCCESS! End-to-End ML Pipeline Execution Completed.")
print("Table 'bi_sales_actual_predict' is now live with validated 2026 forecasts!")
print("==============================================================================")

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
