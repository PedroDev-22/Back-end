CREATE TABLE retirees (id int, first_name text, last_name text);

INSERT INTO
  retirees
VALUES
  (2, 'Janet', 'King'),
  (4, 'Michael', 'Taylor');

SELECT
  *
FROM
  retirees;

-- _________________________________________
SELECT
  first_name,
  last_name
FROM
  employees
WHERE
  emp_id IN (
    SELECT
      id
    FROM
      retirees
  )
ORDER BY
  emp_id;

-- _________________________________________
SELECT
  first_name,
  last_name
FROM
  employees
WHERE
  EXISTS (
    SELECT
      id
    FROM
      retirees
    WHERE
      id = employees.emp_id
  );

SELECT
  first_name,
  last_name
FROM
  employees
WHERE
  NOT EXISTS (
    SELECT
      id
    FROM
      retirees
    WHERE
      id = employees.emp_id
  );
