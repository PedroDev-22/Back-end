CREATE TABLE profiles (
  profile_id bigint GENERATED ALWAYS AS IDENTITY,
  nickname text UNIQUE,
  CONSTRAINT profile_id_key PRIMARY KEY (profile_id)
);

INSERT INTO
  profiles (nickname)
VALUES
  ('alice');

INSERT INTO
  profiles (nickname)
VALUES
  ('alice');

SELECT
  *
FROM
  profiles;

INSERT INTO
  profiles (nickname)
VALUES
  (NULL);

INSERT INTO
  profiles (nickname)
VALUES
  (NULL);
