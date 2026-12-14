# Big Data Analytics (BDA) Lab

College Big Data Analytics lab programs covering HDFS, MapReduce, MongoDB, Apache Cassandra, Apache Hive, and PySpark.

## Experiments

| # | Topic | Tech Stack | Code | Notes & Output |
| :-: | :--- | :--- | :--- | :--- |
| 01 | Basic HDFS File Operations | Hadoop HDFS | [hdfs_operations.sh](./01_hdfs_file_operations/hdfs_operations.sh) | [README](./01_hdfs_file_operations/README.md) |
| 02 | Word Count using MapReduce | Hadoop Streaming, Python | [mapper.py](./02_mapreduce_wordcount/mapper.py), [reducer.py](./02_mapreduce_wordcount/reducer.py) | [README](./02_mapreduce_wordcount/README.md) |
| 03 | Database & Collections in MongoDB | MongoDB (`mongosh`) | [queries.js](./03_mongodb_db_collections/queries.js) | [README](./03_mongodb_db_collections/README.md) |
| 04 | CRUD Operations in MongoDB | MongoDB (`mongosh`) | [crud.js](./04_mongodb_crud/crud.js) | [README](./04_mongodb_crud/README.md) |
| 05 | Count, Sort, Limit, Skip & Aggregate | MongoDB (`mongosh`) | [aggregation.js](./05_mongodb_aggregation/aggregation.js) | [README](./05_mongodb_aggregation/README.md) |
| 06 | Keyspace & Table in Cassandra | Apache Cassandra (`cqlsh`) | [schema_and_insert.cql](./06_cassandra_keyspace_table/schema_and_insert.cql) | [README](./06_cassandra_keyspace_table/README.md) |
| 07 | CRUD Operations in Cassandra | Apache Cassandra (`cqlsh`) | [crud.cql](./07_cassandra_crud/crud.cql) | [README](./07_cassandra_crud/README.md) |
| 08 | HiveQL Queries (Sort, Group, Distribute) | Apache Hive (Beeline) | [queries.hql](./08_hive_queries/queries.hql) | [README](./08_hive_queries/README.md) |
| 09 | Join Operations in Hive | Apache Hive (Beeline) | [joins.hql](./09_hive_joins/joins.hql) | [README](./09_hive_joins/README.md) |
| 10 | Data Analysis with Spark DataFrames | PySpark | [dataframe_analysis.py](./10_pyspark_dataframes/dataframe_analysis.py) | [README](./10_pyspark_dataframes/README.md) |
| 11 | Transformations & Actions in Spark | PySpark | [transformations_actions.py](./11_pyspark_transformations_actions/transformations_actions.py) | [README](./11_pyspark_transformations_actions/README.md) |
| 12 | RDD Operations in PySpark | PySpark | [rdd_operations.py](./12_pyspark_rdd_operations/rdd_operations.py) | [README](./12_pyspark_rdd_operations/README.md) |

## Prerequisites

- **Experiments 01–02, 08–09:** Apache Hadoop (HDFS + YARN) and Apache Hive (for 08–09)
- **Experiments 03–05:** MongoDB and `mongosh`
- **Experiments 06–07:** Apache Cassandra and `cqlsh`
- **Experiments 10–12:** Python 3 with `pyspark` (`pip install pyspark`)
