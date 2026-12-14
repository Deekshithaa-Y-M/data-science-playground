# 10. Data Analysis using Apache Spark DataFrames

## Run

```bash
python dataframe_analysis.py
```

## Output

```text
--- [ACTION] Showing Newly Created DataFrame ---
+-----+---+----------+
| name|age|department|
+-----+---+----------+
|Rahul| 21|        IT|
|Sneha| 22|        HR|
| Amit| 20|        IT|
|Priya| 23|        HR|
+-----+---+----------+

--- [ACTION] Showing DataFrame After Narrow Transformations & Updates ---
+------------+---+----------+-------------+
|student_name|age|department|age_next_year|
+------------+---+----------+-------------+
|       Rahul| 21|        IT|           22|
|       Sneha| 22|        HR|           23|
|       Priya| 23|        HR|           24|
+------------+---+----------+-------------+

--- [ACTION] Showing Final Aggregated and Sorted Report ---
+----------+-----------+
|department|average_age|
+----------+-----------+
|        HR|       22.5|
|        IT|       21.0|
+----------+-----------+

--- [ACTION] Count Result: Total unique departments processed = 2 ---
--- [ACTION] First Record Result: Highest average age department is HR ---

Spark session cleanly terminated.
```
