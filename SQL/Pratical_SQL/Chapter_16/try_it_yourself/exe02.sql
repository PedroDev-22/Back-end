CREATE TABLE earthquakes_from_json (
  id text PRIMARY KEY,
  title text,
  type text,
  quake_date timestamp with time zone,
  mag numeric,
  place text,
  url text
);

INSERT INTO
  earthquakes_from_json (id, title, type, quake_date, mag, place, url)
SELECT
  earthquake ->> 'id' AS id,
  earthquake -> 'properties' ->> 'title' AS title,
  earthquake -> 'properties' ->> 'type' AS type,
  to_timestamp(
    (earthquake -> 'properties' -> 'time')::bigint / 1000
  ) AT TIME ZONE 'UTC' AS quake_date,
  (earthquake -> 'properties' -> 'mag')::numeric(4, 2) AS mag,
  earthquake -> 'properties' ->> 'place' AS place,
  earthquake -> 'properties' ->> 'url' AS url
FROM
  earthquakes;

SELECT
  *
FROM
  earthquakes_from_js
ORDER BY
  mag DESC NULLS LAST;
