SELECT
  earthquake #>> '{properties, place}' AS place,
  to_timestamp(
    (earthquake #>> '{properties, time}')::bigint / 1000
  ) AT TIME ZONE 'UTC' AS time,
  (earthquake #>> '{properties, mag}')::numeric AS magnitude
FROM
  earthquakes
ORDER BY
  (earthquake #>> '{properties, mag}')::numeric DESC NULLS LAST
LIMIT
  5;

--___________________________________
SELECT
  earthquake #>> '{properties, place}' AS place,
  to_timestamp(
    (earthquake #>> '{properties, time}')::bigint / 1000
  ) AT TIME ZONE 'UTC' AS time,
  (earthquake #>> '{properties, mag}')::numeric AS magnitude,
  (earthquake #>> '{properties, felt}')::integer AS felt
FROM
  earthquakes
ORDER BY
  (earthquake #>> '{properties, felt}')::integer DESC NULLS LAST
LIMIT
  5;
