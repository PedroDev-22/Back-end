CREATE TABLE earthquakes (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  earthquake jsonb NOT NULL
);

CREATE INDEX idx_earthquakes ON earthquakes USING GIN (earthquake);

--_______________________________________________
SELECT
  id,
  earthquake #>> '{properties, time}' AS time
FROM
  earthquakes
ORDER BY
  id
LIMIT
  5;

SELECT
  id,
  earthquake #>> '{properties, time}' as time,
  to_timestamp(
    (earthquake #>> '{properties, time}')::bigint / 1000
  ) AS time_formatted
FROM
  earthquakes
ORDER BY
  id
LIMIT
  5;

--_________________________________________________________
SELECT
  min(
    to_timestamp(
      (earthquake #>> '{properties, time}')::bigint / 1000
    )
  ) AT TIME ZONE 'UTC' AS min_timestamp,
  max(
    to_timestamp(
      (earthquake #>> '{properties, time}')::bigint / 1000
    )
  ) AT TIME ZONE 'UTC' AS max_timestamp
FROM
  earthquakes;
