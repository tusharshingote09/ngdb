-- Practical 2: Cloud Data Warehouse (BigQuery)
SELECT taxi_id, trip_miles, trip_total
FROM `bigquery-public-data.chicago_taxi_trips.taxi_trips`
WHERE trip_miles > 0
LIMIT 20;

SELECT payment_type, COUNT(*) AS trips
FROM `bigquery-public-data.chicago_taxi_trips.taxi_trips`
GROUP BY payment_type
LIMIT 10;
