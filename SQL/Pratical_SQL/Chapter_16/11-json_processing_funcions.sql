SELECT
  id,
  film ->> 'title' AS title,
  jsonb_array_length(film -> 'characters') AS num_characters
FROM
  films
ORDER BY
  id;

SELECT
  *
FROM
  films;

--_____________________________________
SELECT
  id,
  jsonb_array_elements(film -> 'genre') AS genre_jsonb,
  jsonb_array_elements_text(film -> 'genre') AS genre_text
FROM
  films
ORDER BY
  id;

--_____________________________________
SELECT
  id,
  jsonb_array_elements(film -> 'characters')
FROM
  films
ORDER BY
  id;

WITH
  characters (id, json) AS (
    SELECT
      id,
      jsonb_array_elements(film -> 'characters')
    FROM
      films
  )
SELECT
  id,
  json ->> 'name' AS name,
  json ->> 'actor' AS actor
FROM
  characters
ORDER BY
  id;
