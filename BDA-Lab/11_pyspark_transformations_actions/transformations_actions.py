from pyspark.sql import SparkSession
from pyspark.sql.functions import col, desc

spark = SparkSession.builder.appName("DataFrameAnalysis").getOrCreate()

data = [
    ("Smartphone", "Electronics", 45000, 4.5),
    ("Trimmer", "Electronics", 1500, 3.8),
    ("T-Shirt", "Apparel", 800, 4.2),
    ("Running Shoes", "Apparel", 5000, 4.6),
    ("Sofa Set", "Furniture", 35000, 4.0),
    ("Desk Lamp", "Furniture", 1200, 4.1),
]
columns = ["product_name", "category", "price", "rating"]

df = spark.createDataFrame(data, schema=columns)

print("--- 1. Verification: DataFrame Structural Blueprint ---")
df.printSchema()

print("\n--- 2. Summary Statistics: Summary of Numerical Columns ---")
df.describe("price", "rating").show()

print("\n--- 3. Analysis Query: Premium Products Sorted by Rating ---")
premium_df = df.filter(col("price") > 2000).sort(desc("rating"))
premium_df.show()

spark.stop()
