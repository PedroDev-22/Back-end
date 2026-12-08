SELECT
  to_json(employees) AS json_rows
FROM
  employees;

SELECT
  to_json(row (emp_id, last_name)) AS json_rows
FROM
  employees;

SELECT
  to_json(employees) AS json_rows
FROM
  (
    SELECT
      emp_id,
      last_name AS ln
    FROM
      employees
  ) AS employees;

SELECT
  json_agg(to_json(employees)) AS json
FROM
  (
    SELECT
      emp_id,
      last_name AS ln
    FROM
      employees
  ) AS employees;
