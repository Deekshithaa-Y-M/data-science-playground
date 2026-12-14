#!/usr/bin/env bash
# Hadoop Streaming Word Count

# Local pipe test (without Hadoop)
# cat input.txt | python3 mapper.py | sort | python3 reducer.py

hdfs dfs -rm -r -f /wordcount/output
hdfs dfs -mkdir -p /wordcount/input
hdfs dfs -put -f ./input.txt /wordcount/input/
hdfs dfs -ls /wordcount/input

hadoop jar "$HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-3.2.4.jar" \
  -input /wordcount/input/input.txt \
  -output /wordcount/output \
  -mapper "python3 mapper.py" \
  -reducer "python3 reducer.py" \
  -file mapper.py \
  -file reducer.py

hdfs dfs -cat /wordcount/output/part-*
