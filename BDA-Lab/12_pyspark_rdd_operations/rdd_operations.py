from pyspark.sql import SparkSession

spark = SparkSession.builder.appName("RDDNumericalOperations").getOrCreate()
sc = spark.sparkContext

numbers1 = [10, 20, 30, 40, 50, 60]
numbers2 = [30, 40, 50, 70, 80, 90]

rdd1 = sc.parallelize(numbers1, 2)
rdd2 = sc.parallelize(numbers2, 2)

print("--- ORIGINAL RDD ---")
print("RDD 1:", rdd1.collect())
print("RDD 2:", rdd2.collect())

print("\n--- RDD1 PARTITIONING ---")
print("Number of Partitions:", rdd1.getNumPartitions())
print("Values in Each Partition:")
for i, values in enumerate(rdd1.glom().collect()):
    print("Partition", i, ":", values)

squared_rdd = rdd1.map(lambda x: x * x)
print("\n--- MATHEMATICAL OPERATIONS ---")
print("Squared Values:", squared_rdd.collect())

even_rdd = rdd1.filter(lambda x: x > 20 and x % 2 == 0)
print("Even Values Greater Than 20:", even_rdd.collect())

total = rdd1.reduce(lambda x, y: x + y)
print("Sum of RDD 1:", total)

union_rdd = rdd1.union(rdd2)
print("\n--- SET OPERATIONS ---")
print("Union Result:", union_rdd.collect())

intersection_rdd = rdd1.intersection(rdd2)
print("Common Elements:", intersection_rdd.collect())

subtract_rdd = rdd1.subtract(rdd2)
print("Elements Only in RDD 1:", subtract_rdd.collect())

spark.stop()
print("\nSpark Session Cleanly Terminated.")
