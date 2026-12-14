# 8. HiveQL Queries (Selection, Filtering, Grouping)

## Run

```bash
start-all.sh
jps
chmod 644 user_11.txt movie_11.txt review_11.txt
beeline -u "jdbc:hive2://" -f queries.hql
stop-all.sh
```

## Output

```text
-- ORDER BY rating DESC
+---------+----------+---------+
| userid  | movieid  | rating  |
+---------+----------+---------+
| 1       | 06       | 5       |
| 3       | 03       | 5       |
| 2       | 02       | 5       |
| 1       | 01       | 5       |
| 5       | 05       | 4       |
| 4       | 04       | 4       |
+---------+----------+---------+

-- GROUP BY rating
+---------+------+
| rating  | _c1  |
+---------+------+
| 4       | 2    |
| 5       | 4    |
+---------+------+

-- SORT BY mname
+------+---------+
| mid  |  mname  |
+------+---------+
| 05   | coco    |
| 03   | comali  |
| 01   | dev     |
| 06   | june    |
| 02   | kgf     |
| 04   | lisa    |
+------+---------+
```
