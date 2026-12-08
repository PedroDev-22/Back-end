SELECT
  id,
  film -> 'genre' -> 0 AS genres
FROM
  films
ORDER BY
  id;

SELECT
  id,
  film -> 'genre' -> -1 AS genres
FROM
  films
ORDER BY
  id;

SELECT
  id,
  film -> 'genre' -> 2 AS genres
FROM
  films
ORDER BY
  id;

SELECT
  id,
  film -> 'genre' ->> 0 AS genres
FROM
  films
ORDER BY
  id;
