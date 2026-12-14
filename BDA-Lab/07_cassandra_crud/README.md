# 7. CRUD Operations in Apache Cassandra

## Run

```bash
cqlsh -f crud.cql
```

## Output

```text
-- After UPDATE (student_id = 101)
 student_id | department   | email               | name    | year
------------+--------------+---------------------+---------+------
        101 | Data Science | sandhya.b@gmail.com | Sandhya |    2

-- After DELETE (student_id = 103 removed)
(Remaining rows returned by SELECT * FROM students)
```
