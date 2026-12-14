#!/usr/bin/env bash
# Basic HDFS File Operations

start-all.sh
jps

hdfs dfs -mkdir /mydir
hdfs dfs -ls /

echo "Old is Gold" > myfile.txt
hdfs dfs -copyFromLocal ./myfile.txt /sample1.txt
hdfs dfs -copyToLocal -f /sample1.txt ./myfile.txt

hdfs dfs -cp /sample1.txt /datafile.txt
hdfs dfs -count /mydir

hdfs dfs -rm /sample1.txt
hdfs dfs -rm -r /mydir
hdfs dfs -ls /

hdfs dfs -cat /datafile.txt
hdfs dfs -du /datafile.txt

stop-all.sh
