SELECT
  film ->> 'title' AS title
FROM
  films
WHERE
  film ? 'rating';

SELECT
  film ->> 'title' AS title,
  film ->> 'rating' AS rating,
  film ->> 'genre' AS genre
FROM
  films
WHERE
  film ?| '{rating, genre}';

SELECT
  film ->> 'title' AS title,
  film ->> 'rating' AS rating,
  film ->> 'genre' AS genre
FROM
  films
WHERE
  film ?& '{rating, genre}';
