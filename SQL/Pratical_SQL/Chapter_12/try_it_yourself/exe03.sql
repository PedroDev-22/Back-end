SELECT * FROM nyc_yellow_taxi_trips;

SELECT
  round(
    corr(
      total_amount, (
        date_part('epoch', tpep_dropoff_datetime) -
        date_part('epoch', tpep_pickup_datetime)
      ))::numeric, 2
  ) AS tpep_income_r,
   round(
    REGR_R2(
      total_amount, (
        date_part('epoch', tpep_dropoff_datetime) -
        date_part('epoch', tpep_pickup_datetime)
      ))::numeric, 3
  ) AS tpep_r,
  round(
    corr(total_amount, trip_distance)::numeric, 2
  ) AS trip_income_r,
  round(
    REGR_R2(total_amount, trip_distance)::numeric, 3
  ) AS tripe_r
FROM
  nyc_yellow_taxi_trips
WHERE tpep_dropoff_datetime - tpep_pickup_datetime <= '3 hours'::interval;

-- Both affect a lot
