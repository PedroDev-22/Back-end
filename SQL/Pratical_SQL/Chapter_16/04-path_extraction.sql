SELECT
  id,
  film #> '{rating, MPAA}' AS mpaa_rating
FROM
  films
ORDER BY
  id;

SELECT
  id,
  film #> '{characters, 0, name}' AS name
FROM
  films
ORDER BY
  id;

SELECT
  id,
  film #>> '{characters, 0, name}' AS name
FROM
  films
ORDER BY
  id;
