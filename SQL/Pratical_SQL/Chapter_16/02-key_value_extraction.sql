SELECT
  id,
  film - > 'title' AS title
FROM
  films
ORDER BY
  id;

SELECT
  id,
  film - > > 'title' AS title
FROM
  films
ORDER BY
  id;

SELECT
  id,
  film - > 'genre' AS genre
FROM
  films
ORDER BY
  id;
