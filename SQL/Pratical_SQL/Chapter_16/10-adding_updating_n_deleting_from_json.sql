UPDATE films
SET
  film = film || '{"studio": "Pixar"}'::jsonb
WHERE
  film @> '{"title": "The Incredibles"}'::jsonb;

UPDATE films
SET
  film = film || jsonb_build_object('studio', 'Pixar')
WHERE
  film @> '{"title": "The Incredibles"}'::jsonb;

SELECT
  *
FROM
  films;

--______________________________________________________
UPDATE films
SET
  film = jsonb_set(
    film,
    '{genre}',
    film #> '{genre}' || '["World War II"]',
    true
  )
WHERE
  film @> '{"title": "Cinema Paradiso"}'::jsonb;

SELECT
  *
FROM
  films
WHERE
  film @> '{"title": "Cinema Paradiso"}'::jsonb;

--______________________________________________________
UPDATE films
SET
  film = film - 'studio'
WHERE
  film @> '{"title": "The Incredibles"}'::jsonb;

UPDATE films
SET
  film = film #- '{genre, 2}'
WHERE
  film @> '{"title": "Cinema Paradiso"}'::jsonb;
