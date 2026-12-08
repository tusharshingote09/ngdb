-- Practical 4: Wordcount using Pig (run: pig -x local P04_wordcount.pig)
lines = LOAD '/root/sample.txt' AS (line:chararray);
words = FOREACH lines GENERATE FLATTEN(TOKENIZE(line)) AS word;
grouped = GROUP words BY word;
wordcount = FOREACH grouped GENERATE group, COUNT(words);
DUMP wordcount;
