SET
  TIME ZONE 'America/El_Salvador';

CREATE TABLE time_zone_test (test_date timestamptz);

INSERT INTO
  time_zone_test
VALUES
  ('2023-01-01 4:00');

SELECT
  test_date
FROM
  time_zone_test;

SET
  TIME ZONE 'Asia/Seoul';

SELECT
  test_date
FROM
  time_zone_test;

SELECT
  test_date AT TIME ZONE 'Asia/Seoul'
FROM
  time_zone_test;
