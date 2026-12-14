# 11. Simple Transformations and Actions in Spark

## Run

```bash
python transformations_actions.py
```

## Output

```text
--- 1. Verification: DataFrame Structural Blueprint ---
root
 |-- product_name: string (nullable = true)
 |-- category: string (nullable = true)
 |-- price: long (nullable = true)
 |-- rating: double (nullable = true)

--- 2. Summary Statistics: Summary of Numerical Columns ---
+-------+------------------+-------------------+
|summary|             price|             rating|
+-------+------------------+-------------------+
|  count|                 6|                  6|
|   mean|           14750.0|                4.2|
| stddev|19869.348253025313|0.30331501776206204|
|    min|               800|                3.8|
|    max|             45000|                4.6|
+-------+------------------+-------------------+

--- 3. Analysis Query: Premium Products Sorted by Rating ---
+-------------+-----------+-----+------+
| product_name|   category|price|rating|
+-------------+-----------+-----+------+
|Running Shoes|    Apparel| 5000|   4.6|
|   Smartphone|Electronics|45000|   4.5|
|     Sofa Set|  Furniture|35000|   4.0|
+-------------+-----------+-----+------+
```
