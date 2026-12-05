START TRANSACTION;

CREATE TABLE teste_ddl (id int);

ROLLBACK;

SELECT
  *
FROM
  teste_ddl;
