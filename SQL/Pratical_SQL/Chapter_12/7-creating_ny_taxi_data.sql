CREATE TABLE nyc_yellow_taxi_trips (
  trip_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  vendor_id text NOT NULL,
  tpep_pickup_datetime timestamptz NOT NULL,
  tpep_dropoff_datetime timestamptz NOT NULL,
  passenger_count integer NOT NULL,
  trip_distance numeric(8, 2) NOT NULL,
  pickup_longitude numeric(18, 15) NOT NULL,
  pickup_latitude numeric(18, 15) NOT NULL,
  rate_code_id text NOT NULL,
  store_and_fwd_flag text NOT NULL,
  dropoff_longitude numeric(18, 15) NOT NULL,
  dropoff_latitude numeric(18, 15) NOT NULL,
  payment_type text NOT NULL,
  fare_amount numeric(9, 2) NOT NULL,
  extra numeric(9, 2) NOT NULL,
  mta_tax numeric(5, 2) NOT NULL,
  tip_amount numeric(9, 2) NOT NULL,
  tolls_amount numeric(9, 2) NOT NULL,
  improvement_surcharge numeric(9, 2) NOT NULL,
  total_amount numeric(9, 2) NOT NULL
);

CREATE INDEX tpep_pickup_idx ON nyc_yellow_taxi_trips (tpep_pickup_datetime);

SELECT
  *
FROM
  nyc_yellow_taxi_trips;

SELECT
  count(*)
FROM
  nyc_yellow_taxi_trips;

SET
  TIME ZONE 'America/New_York';
