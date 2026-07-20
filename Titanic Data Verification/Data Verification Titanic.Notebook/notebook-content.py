# Fabric notebook source

# METADATA ********************

# META {
# META   "kernel_info": {
# META     "name": "synapse_pyspark"
# META   },
# META   "dependencies": {
# META     "lakehouse": {
# META       "default_lakehouse": "5367578c-0a99-4edf-8bb1-c0eb3e492902",
# META       "default_lakehouse_name": "TitanicLakeHouse",
# META       "default_lakehouse_workspace_id": "13f58150-d5e2-4e79-847f-e113e9d97e1e",
# META       "known_lakehouses": [
# META         {
# META           "id": "5367578c-0a99-4edf-8bb1-c0eb3e492902"
# META         }
# META       ]
# META     }
# META   }
# META }

# CELL ********************

# Read Lakehouse table using Spark
df_spark = spark.read.table("Titanic")

# Convert to pandas DataFrame
Titanic_df = df_spark.toPandas()

# Preview
Titanic_df.head()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

print("DataFrame shape:", Titanic_df.shape)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Show rows and columns in Titanic_df
print('rows:', Titanic_df.shape[0])
print('cols:', Titanic_df.shape[1])

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Show column names in Titanic_df
Titanic_df.columns

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Total Passengers
len(Titanic_df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Male Passengers
male_count = (Titanic_df['sex'] == 'male').sum()
print(male_count)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Female Passengers
female_count=(Titanic_df['sex']=='female').sum()
print(female_count)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Survived 
Survived_count=(Titanic_df['survived']==1).sum()
Survived_count

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Total Deaths 
Total_Death=(Titanic_df['survived']==0).sum()
Total_Death

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Survived By Gender 
Survived_By_Gender_df=Titanic_df[['survived','sex']]
Survived_By_Gender_df

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(Survived_By_Gender_df.groupby('sex')['survived'].sum().reset_index())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Survived By Class

Survived_By_Class_df=Titanic_df[['class','survived','emba']]
Survived_By_Class_df

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(Survived_By_Class_df.groupby('class')['survived'].sum().reset_index())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Suvived by Embarged 
Survived_By_Embarged_df=Titanic_df[['embarked','survived','embark_town']]
Survived_By_Embarged_df

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

Survived_By_Embarged_df.columns

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(Survived_By_Embarged_df.groupby(['embarked','embark_town'])['survived'].sum().reset_index())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# survived By adult_male	
Survived_by_adult_only_df=Titanic_df[['survived','adult_male']]


# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(Survived_by_adult_only_df.groupby('adult_male')['survived'].sum().reset_index())

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

# Total Death by Alone
Death_by_Alone_df=Titanic_df[['survived','alone']]

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

Death_by_Alone_df

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

death_by_alone_df = Death_by_Alone_df[
    Death_by_Alone_df['survived'] == False
]



# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

death_by_alone_df

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************


result = death_by_alone_df['alone'].value_counts().reset_index()




# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

display(result)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

import seaborn as sns

sns.pairplot(Titanic_df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

import seaborn as sns
sns.boxplot(x='survived', y='fare', data=Titanic_df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

sns.scatterplot(x='age', y='fare', data=Titanic_df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

import numpy as np
sns.histplot(Titanic_df['age'], bins=np.arange(0, 85, 1))



# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

Titanic_df['death'] = 1 - Titanic_df['survived']

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

Titanic_df

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

type(T)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

import seaborn as sns

sns.heatmap(
    Titanic_df[['fare', 'death']].corr(),
    annot=True
)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

sns.boxplot(x='survived', y='fare', data=Titanic_df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

sns.countplot(x='alone', data=Titanic_df)

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }

# CELL ********************

Titanic_df.groupby('alone')['survived'].mean()

# METADATA ********************

# META {
# META   "language": "python",
# META   "language_group": "synapse_pyspark"
# META }
