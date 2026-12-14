# 6. Keyspace and Table in Apache Cassandra

## Run

```bash
cqlsh -f schema_and_insert.cql
```

## Output

```text
 student_id | department             | email           | name   | year
------------+------------------------+-----------------+--------+------
        105 |  Computer Applications |  arun@gmail.com |   Arun |    3
        104 |           Data Science | kaviya@gmail.com| Kaviya |    2
        102 |       Computer Science | priya@gmail.com |  Priya |    2
        101 |           Data Science |   anu@gmail.com |    Anu |    1
        103 | Information Technology | rahul@gmail.com |  Rahul |    3

(5 rows)
```
