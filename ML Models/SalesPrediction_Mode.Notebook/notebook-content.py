# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "ff966589-7d26-47cd-a4a1-5cd14972061e",
# META       "default_lakehouse_name": "SalesData_Lakehouse",
# META       "default_lakehouse_workspace_id": "13f58150-d5e2-4e79-847f-e113e9d97e1e",
# META       "known_lakehouses": [
# META         {
# META           "id": "ff966589-7d26-47cd-a4a1-5cd14972061e"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

# Add these imports at the top of your code
import mlflow
import mlflow.spark

print("=== SETTING UP MLFLOW EXPERIMENT ===")

# Set experiment name
experiment_name = "Sales_Prediction_Experiment_New"
mlflow.set_experiment(experiment_name)

print(f"Experiment set to: {experiment_name}")

# Now, wrap your existing training code in MLflow run
with mlflow.start_run(run_name="Linear_Regression_Run"):
    
    print("=== STARTING MLFLOW TRACKED RUN ===")
    
    # Your existing code starts from here (copy paste your entire code inside this block)
    # But we'll just show the key parts that need to be logged
    
    # ... [Your existing data loading and preparation code] ...
    
    # Step 4: Create and train the Linear Regression model
    print("Training Linear Regression Model with MLflow tracking...")
    
    # Define the Linear Regression model
    lr = LinearRegression(featuresCol="features", labelCol="SalesAmount")
    
    # Create a pipeline
    pipeline = Pipeline(stages=[assembler, lr])
    
    # Train the model
    lr_model = pipeline.fit(train_data)
    
    print("Model training completed!")
    
    # Get the trained Linear Regression model
    trained_lr = lr_model.stages[1]
    
    # Log parameters to MLflow
    mlflow.log_param("model_type", "LinearRegression")
    mlflow.log_param("features", ", ".join(feature_columns))
    mlflow.log_param("train_test_split", "70/30")
    mlflow.log_param("random_seed", 42)
    
    # Log model coefficients
    mlflow.log_param("intercept", float(trained_lr.intercept))
    for i, (feature, coef) in enumerate(zip(feature_columns, trained_lr.coefficients)):
        mlflow.log_param(f"coef_{feature}", float(coef))
    
    # Step 5: Make predictions on training data
    train_predictions = lr_model.transform(train_data)
    
    # Step 6: Evaluate the model on training data
    evaluator = RegressionEvaluator(labelCol="SalesAmount", predictionCol="prediction", 
                                    metricName="rmse")
    train_rmse = evaluator.evaluate(train_predictions)
    
    # Calculate R²
    evaluator_r2 = RegressionEvaluator(labelCol="SalesAmount", predictionCol="prediction", 
                                       metricName="r2")
    train_r2 = evaluator_r2.evaluate(train_predictions)
    
    # Log metrics to MLflow
    mlflow.log_metric("train_rmse", train_rmse)
    mlflow.log_metric("train_r2", train_r2)
    
    print(f"\nTraining RMSE (logged to MLflow): {train_rmse:.2f}")
    print(f"Training R² Score (logged to MLflow): {train_r2:.4f}")
    
    # Step 7: Evaluate model on test data
    test_predictions = lr_model.transform(test_data)
    
    # Evaluate on test data
    test_rmse = evaluator.evaluate(test_predictions)
    test_r2 = evaluator_r2.evaluate(test_predictions)
    
    # Log test metrics to MLflow
    mlflow.log_metric("test_rmse", test_rmse)
    mlflow.log_metric("test_r2", test_r2)
    
    print(f"\nTest RMSE (logged to MLflow): {test_rmse:.2f}")
    print(f"Test R² Score (logged to MLflow): {test_r2:.4f}")
    
    # Step 8: Save the trained model (also log to MLflow)
    model_save_path = "Files/ML_Models/SalesPredictionModel_MLflow"
    lr_model.save(model_save_path)
    
    # Also log the model to MLflow
    mlflow.spark.log_model(lr_model, "spark_model")
    
    print(f"\nModel saved locally to: {model_save_path}")
    print("Model logged to MLflow registry")
    
    # Get the run ID for reference
    run_id = mlflow.active_run().info.run_id
    print(f"\nMLflow Run ID: {run_id}")
    print("Run completed and tracked in MLflow!")

print("\n" + "="*60)
print("✅ MLFLOW EXPERIMENT RUN COMPLETED!")
print("="*60)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

print("\n=== VERIFYING MLFLOW RUN ===")

# List all experiments
experiments = mlflow.search_experiments()
print(f"Total experiments found: {len(experiments)}")

for exp in experiments:
    print(f"\nExperiment: {exp.name}")
    
    # Search runs in this experiment
    runs = mlflow.search_runs(experiment_ids=[exp.experiment_id])
    print(f"Total runs in this experiment: {len(runs)}")
    
    if len(runs) > 0:
        print("Recent runs:")
        for index, row in runs.head(3).iterrows():
            run_name = row.get('tags.mlflow.runName', 'N/A')
            train_rmse = row.get('metrics.train_rmse', 'N/A')
            test_rmse = row.get('metrics.test_rmse', 'N/A')
            print(f"  - Run: {run_name}, Train RMSE: {train_rmse}, Test RMSE: {test_rmse}")

print("\n" + "="*60)
print("To view in Fabric UI:")
print("1. Go to Fabric Portal → Data Science → Experiments")
print("2. Select 'Sales_Prediction_Experiment_New'")
print("3. You'll see your run with all metrics and parameters")
print("="*60)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
