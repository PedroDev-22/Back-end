SELECT
  *
FROM
  nyc_yellow_taxi_trips
LIMIT
  2;

CREATE MATERIALIZED VIEW taxi_trips_per_hour AS
SELECT
  date_part('hour', tpep_pickup_datetime) AS hour,
  count(*)
FROM
  nyc_yellow_taxi_trips
GROUP BY
  date_part('hour', tpep_pickup_datetime);

SELECT
  *
FROM
  taxi_trips_per_hour
ORDER BY
  hour;

--_______
REFRESH MATERIALIZED VIEW taxi_trips_per_hour;
