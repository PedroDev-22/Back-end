SELECT
  id,
  film ->> 'title' AS title,
  film @> '{"title": "The Incredibles"}'::jsonb AS is_incredible
FROM
  films
ORDER BY
  id
SELECT
  film ->> 'title' AS title,
  film ->> 'year' AS year
FROM
  films
WHERE
  film @> '{"title": "The Incredibles"}'::jsonb;

SELECT
  film ->> 'title' AS title,
  film ->> 'year' AS year
FROM
  films
WHERE
  '{"title": "The Incredibles"}'::jsonb <@ film;
