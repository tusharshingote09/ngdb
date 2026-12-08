-- Practical No. 02: Access Data Warehouse in Google BigQuery (ETL, Exploration & Visualization)

-- Query 1: Chicago Taxi Trips (Top 100 longest trips)
SELECT
    taxi_id,
    trip_start_timestamp,
    trip_end_timestamp,
    trip_miles
FROM
    `bigquery-public-data.chicago_taxi_trips.taxi_trips`
ORDER BY
    trip_miles DESC
LIMIT 100;

-- Query 2: NYC Tree Census Join (2015 vs 1995)
SELECT
    *
FROM
    `bigquery-public-data.new_york_trees.tree_census_2015` AS t2015
JOIN
    `bigquery-public-data.new_york_trees.tree_census_1995` AS t1995
ON
    t2015.address = t1995.address;

-- Query 3: USA Names Exploration
SELECT
    state,
    gender,
    year,
    name,
    number
FROM
    `bigquery-public-data.usa_names.usa_1910_current`;
