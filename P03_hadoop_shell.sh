#!/bin/bash
# Practical 3: Hadoop Shell Commands
echo "Hadoop is fun" > /root/sample.txt

hadoop fs -mkdir /input
hadoop fs -put /root/sample.txt /input/
hadoop fs -ls /input
hadoop fs -cat /input/sample.txt
hadoop fs -mkdir -p /data/logs/2025
hadoop fs -mv /input/sample.txt /data/logs/2025/log1.txt
hadoop fs -copyToLocal /data/logs/2025/log1.txt /root/log1_copy.txt
hadoop fs -du -h /data
hadoop fs -rm /data/logs/2025/log1.txt
hadoop fs -rm -r /data/logs
