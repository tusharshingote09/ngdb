#!/bin/bash
# Practical No. 03: Hadoop Shell Commands

# Create local sample dataset
cat << 'EOF' > /root/sample.txt
Hadoop is fun
Hadoop is powerful
Big data with Hadoop
EOF

# Create /input in Hadoop FS
hadoop fs -mkdir /input
hadoop fs -ls /

# Q1: Upload sample.txt to /input
hadoop fs -put /root/sample.txt /input/

# Q2: List files inside /input
hadoop fs -ls /input

# Q3: Display file content
hadoop fs -cat /input/sample.txt

# Q4: Create nested directories
hadoop fs -mkdir -p /data/logs/2025
hadoop fs -ls /data/logs

# Q5: Move and rename file
hadoop fs -mv /input/sample.txt /data/logs/2025/log1.txt

# Q6: Copy file from Hadoop FS back to local
hadoop fs -copyToLocal /data/logs/2025/log1.txt /root/log1_copy.txt

# Q7: Check disk usage
hadoop fs -du -h /data

# Q8: List files inside /data/logs/2025
hadoop fs -ls /data/logs/2025

# Q9: Delete file
hadoop fs -rm /data/logs/2025/log1.txt

# Q10: Delete directory recursively
hadoop fs -rm -r /data/logs
