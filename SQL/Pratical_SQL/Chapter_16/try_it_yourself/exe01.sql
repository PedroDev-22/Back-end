SELECT
  earthquake #>> '{properties, place}' AS location,
  to_timestamp(
    (earthquake #>> '{properties, time}')::bigint / 1000
  ) AT TIME ZONE 'UTC' AS time,
  earthquake #>> '{properties, mag}' AS magnitude
FROM
  earthquakes
WHERE
  (earthquake #>> '{properties, tsunami}')::integer = 1
