from pyspark.sql import SparkSession
from pyspark.sql.functions import avg, col, desc

spark = SparkSession.builder.appName("AllConceptsCombined").getOrCreate()

student_data = [
    ("Rahul", 21, "IT"),
    ("Sneha", 22, "HR"),
    ("Amit", 20, "IT"),
    ("Priya", 23, "HR"),
]
headers = ["name", "age", "department"]

df = spark.createDataFrame(student_data, schema=headers)
print("--- [ACTION] Showing Newly Created DataFrame ---")
df.show()

filtered_df = df.filter(col("age") > 20)
updated_df = filtered_df.withColumn("age_next_year", col("age") + 1)
transformed_df = updated_df.withColumnRenamed("name", "student_name")
print("--- [ACTION] Showing DataFrame After Narrow Transformations & Updates ---")
transformed_df.show()

analytics_df = transformed_df.groupBy("department").agg(avg("age").alias("average_age"))
final_report_df = analytics_df.sort(desc("average_age"))
print("--- [ACTION] Showing Final Aggregated and Sorted Report ---")
final_report_df.show()

total_summary_rows = final_report_df.count()
print(f"--- [ACTION] Count Result: Total unique departments processed = {total_summary_rows} ---")

top_record = final_report_df.first()
print(f"--- [ACTION] First Record Result: Highest average age department is {top_record['department']} ---")

spark.stop()
print("\nSpark session cleanly terminated.")
