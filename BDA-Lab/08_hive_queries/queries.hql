CREATE DATABASE IF NOT EXISTS test_db;
SHOW DATABASES;
USE test_db;

CREATE TABLE IF NOT EXISTS user_1 (
  userid STRING,
  uname STRING,
  uemaild STRING,
  uphno STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

CREATE TABLE IF NOT EXISTS movie_1 (
  mid STRING,
  mname STRING,
  category STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

CREATE TABLE IF NOT EXISTS review_1 (
  movieid STRING,
  userid STRING,
  rating STRING
)
ROW FORMAT DELIMITED
FIELDS TERMINATED BY ','
STORED AS TEXTFILE;

LOAD DATA LOCAL INPATH './user_11.txt' OVERWRITE INTO TABLE user_1;
LOAD DATA LOCAL INPATH './review_11.txt' OVERWRITE INTO TABLE review_1;
LOAD DATA LOCAL INPATH './movie_11.txt' OVERWRITE INTO TABLE movie_1;

SET hive.execution.engine=mr;
SET hive.exec.mode.local.auto=true;
SET mapreduce.framework.name=local;

SELECT userid, movieid, rating FROM review_1 ORDER BY rating DESC;
SELECT rating, COUNT(*) FROM review_1 GROUP BY rating;
SELECT mid, mname FROM movie_1 SORT BY mname;
SELECT mid, mname FROM movie_1 CLUSTER BY mid;
SELECT mid, mname FROM movie_1 DISTRIBUTE BY mid;
