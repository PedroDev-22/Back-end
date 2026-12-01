SELECT
  trip_id,
  tpep_pickup_datetime,
  tpep_dropoff_datetime,
  tpep_dropoff_datetime - tpep_pickup_datetime AS length
FROM
  nyc_yellow_taxi_trips
WHERE
  tpep_pickup_datetime <> tpep_dropoff_datetime
ORDER BY
  length;

-- I wanna ask why there are negative lengths. The guys goes back in the time?
