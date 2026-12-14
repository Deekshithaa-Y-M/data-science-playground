# 1. Basic HDFS File Operations

## Run

```bash
bash hdfs_operations.sh
```

## Output

```text
grg@LAB4-1:~$ start-all.sh
Starting namenodes on [localhost]
Starting datanodes
Starting secondary namenodes [LAB4-1]
Starting resourcemanager
Starting nodemanagers

grg@LAB4-1:~$ jps
16341 DataNode
16806 ResourceManager
16198 NameNode
17326 Jps
16590 SecondaryNameNode
16959 NodeManager

grg@LAB4-1:~$ hdfs dfs -ls /
Found 5 items
-rw-r--r--   1 grg supergroup         34 2026-08-24 13:12 /datafile.txt
drwxr-xr-x   - grg supergroup          0 2026-08-24 13:29 /mydir
-rw-r--r--   1 grg supergroup         37 2026-08-24 13:23 /sample1.txt
drwxrwxr-x   - grg supergroup          0 2026-08-14 13:38 /tmp
drwxr-xr-x   - grg supergroup          0 2026-08-14 13:27 /user

grg@LAB4-1:~$ hdfs dfs -count /mydir
           1            0                  0 /mydir

grg@LAB4-1:~$ hdfs dfs -rm /sample1.txt
Deleted /sample1.txt

grg@LAB4-1:~$ hdfs dfs -rm -r /mydir
Deleted /mydir

grg@LAB4-1:~$ hdfs dfs -cat /datafile.txt
Old is Gold

grg@LAB4-1:~$ hdfs dfs -du /datafile.txt
12  12  /datafile.txt
```
