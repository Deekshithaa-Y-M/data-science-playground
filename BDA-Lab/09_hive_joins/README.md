# 9. Join Operations in Hive

## Run

```bash
start-all.sh
jps
beeline -u "jdbc:hive2://" -f joins.hql
stop-all.sh
```

## Output

```text
+---------+------------+------------+------------+---------+------------+----------+
| a.name  | a.acc_type | a.address  | a.acc_bal  | b.tr_id | b.tr_type  |  b.amt   |
+---------+------------+------------+------------+---------+------------+----------+
| aadhi   | current    | peelamedu  | 35000.0    | 10      | cash       | 25000.0  |
| kaviya  | saving     | Rkpuram    | 20000.0    | 11      | cash       | 29000.0  |
| janani  | fixed      | ganapathy  | 21000.0    | 13      | cash       | 19000.0  |
| anu     | fixed      | peelamedu  | 35000.0    | 12      | cash       | 5000.0   |
| harini  | saving     | townhall   | 29000.0    | 14      | cash       | 19000.0  |
+---------+------------+------------+------------+---------+------------+----------+
```
