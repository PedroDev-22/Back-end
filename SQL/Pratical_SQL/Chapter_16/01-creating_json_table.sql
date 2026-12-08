CREATE TABLE films (
  id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  film jsonb NOT NULL
);

CREATE INDEX idx_film ON films USING GIN (film);

SELECT
  *
FROM
  films;
