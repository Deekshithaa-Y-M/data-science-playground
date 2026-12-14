# 12. RDD Operations using PySpark

## Run

```bash
python rdd_operations.py
```

## Output

```text
--- ORIGINAL RDD ---
RDD 1: [10, 20, 30, 40, 50, 60]
RDD 2: [30, 40, 50, 70, 80, 90]

--- RDD1 PARTITIONING ---
Number of Partitions: 2
Values in Each Partition:
Partition 0 : [10, 20, 30]
Partition 1 : [40, 50, 60]

--- MATHEMATICAL OPERATIONS ---
Squared Values: [100, 400, 900, 1600, 2500, 3600]
Even Values Greater Than 20: [30, 40, 50, 60]
Sum of RDD 1: 210

--- SET OPERATIONS ---
Union Result: [10, 20, 30, 40, 50, 60, 30, 40, 50, 70, 80, 90]
Common Elements: [40, 30, 50]
Elements Only in RDD 1: [20, 60, 10]

Spark Session Cleanly Terminated.
```
