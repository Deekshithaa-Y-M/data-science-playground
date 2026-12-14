# 2. MapReduce Word Count (Hadoop Streaming)

## Run

**Local test (no Hadoop required):**

```bash
cat input.txt | python3 mapper.py | sort | python3 reducer.py
```

**On Hadoop (Linux / macOS):**

```bash
start-dfs.sh
start-yarn.sh
bash run.sh
```

**On Windows (as Administrator):**

```powershell
start-dfs.cmd
start-yarn.cmd
hdfs dfs -rm -r -f /wordcount/output
hdfs dfs -mkdir -p /wordcount/input
hdfs dfs -put .\input.txt /wordcount/input/
hadoop jar C:\hadoop\share\hadoop\tools\lib\hadoop-streaming-3.2.4.jar `
  -input /wordcount/input/input.txt `
  -output /wordcount/output `
  -mapper "python mapper.py" `
  -reducer "python reducer.py" `
  -file mapper.py `
  -file reducer.py
hdfs dfs -cat /wordcount/output/part-*
```

## Output

```text
big     2
data    2
hadoop  2
hello   3
is      1
world   1
```
