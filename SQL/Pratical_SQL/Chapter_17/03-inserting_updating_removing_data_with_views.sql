CREATE OR REPLACE VIEW employees_tax_dept
WITH
  (security_barrier) AS
SELECT
  emp_id,
  first_name,
  last_name,
  dept_id
FROM
  employees
WHERE
  dept_id = 1
WITH
  LOCAL CHECK OPTION;

SELECT
  *
FROM
  employees_tax_dept
ORDER BY
  emp_id;

--____________________________________________________
INSERT INTO
  employees_tax_dept (emp_id, first_name, last_name, dept_id)
VALUES
  (5, 'Suzanne', 'Legere', 1);

INSERT INTO
  employees_tax_dept (emp_id, first_name, last_name, dept_id)
VALUES
  (6, 'Jamil', 'White', 2);

SELECT
  *
FROM
  employees_tax_dept
ORDER BY
  emp_id;

SELECT
  *
FROM
  employees
ORDER BY
  emp_id;

--____________________________________________________
UPDATE employees_tax_dept
SET
  last_name = 'Le Gere'
WHERE
  emp_id = 5;

SELECT
  *
FROM
  employees_tax_dept
ORDER BY
  emp_id;

SELECT
  *
FROM
  employees_tax_dept
ORDER BY
  emp_id;

--____________________________________________________
DELETE FROM employees_tax_dept
WHERE
  emp_id = 5;

SELECT
  *
FROM
  employees_tax_dept
ORDER BY
  emp_id;
