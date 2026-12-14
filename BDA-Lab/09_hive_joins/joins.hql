CREATE DATABASE IF NOT EXISTS test_db;
SHOW DATABASES;
USE test_db;

CREATE TABLE IF NOT EXISTS customer (
  cus_id INT,
  name STRING,
  acc_type STRING,
  address STRING,
  acc_bal FLOAT
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

CREATE TABLE IF NOT EXISTS transaction (
  tr_id INT,
  cus_id INT,
  tr_type STRING,
  amt FLOAT,
  d TIMESTAMP
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

LOAD DATA LOCAL INPATH './customer1.txt' OVERWRITE INTO TABLE customer;
LOAD DATA LOCAL INPATH './transaction1.txt' OVERWRITE INTO TABLE transaction;

SET hive.execution.engine=mr;
SET mapreduce.framework.name=local;
SET hive.exec.mode.local.auto=false;
SET hive.auto.convert.join=false;
SET mapreduce.task.io.sort.mb=10;

-- INNER JOIN
SELECT A.name, A.acc_type, A.address, A.acc_bal, B.tr_id, B.tr_type, B.amt, B.d
FROM customer A
JOIN transaction B ON (A.cus_id = B.cus_id);

-- LEFT OUTER JOIN
SELECT A.name, A.acc_type, A.address, A.acc_bal, B.tr_id, B.tr_type, B.amt
FROM customer A
LEFT OUTER JOIN transaction B ON (A.cus_id = B.cus_id);

-- RIGHT OUTER JOIN
SELECT A.name, A.acc_type, A.address, A.acc_bal, B.tr_id, B.tr_type, B.amt
FROM customer A
RIGHT OUTER JOIN transaction B ON (A.cus_id = B.cus_id);

-- FULL OUTER JOIN
SELECT A.name, A.acc_type, A.address, A.acc_bal, B.tr_id, B.tr_type, B.amt
FROM customer A
FULL OUTER JOIN transaction B ON (A.cus_id = B.cus_id);
