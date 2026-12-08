-- Practical No. 04: WordCount implementation using Apache Pig
-- Input dataset: /root/sample.txt (sample_wordcount.txt)

lines = LOAD '/root/sample.txt' AS (line:chararray);
words = FOREACH lines GENERATE FLATTEN(TOKENIZE(line)) AS word;
grouped = GROUP words BY word;
wordcount = FOREACH grouped GENERATE group, COUNT(words);
DUMP wordcount;
