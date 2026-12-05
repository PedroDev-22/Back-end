START TRANSACTION;

UPDATE members
SET
  status = 'active'
WHERE
  member_id = 1;

SELECT
  *
FROM
  members
WHERE
  member_id = 1;

ROLLBACK;
