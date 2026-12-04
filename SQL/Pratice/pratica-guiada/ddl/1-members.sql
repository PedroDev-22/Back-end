CREATE TABLE members (
  member_id bigint GENERATED ALWAYS AS IDENTITY,
  name text,
  email text NOT NULL,
  cadastred_date date DEFAULT CURRENT_DATE,
  status text,
  CONSTRAINT email_uniq UNIQUE (email),
  CONSTRAINT status_check CHECK (
    status = 'active'
    OR status = 'inactive'
  ),
  CONSTRAINT member_id_key PRIMARY KEY (member_id)
);

SELECT
  *
FROM
  members;

DROP TABLE members;
