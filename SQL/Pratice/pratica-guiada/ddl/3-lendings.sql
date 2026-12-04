CREATE TABLE lendings (
  lending_id bigint GENERATED ALWAYS AS IDENTITY,
  member_id bigint NOT NULL,
  book_id bigint NOT NULL,
  lending_date date NOT NULL,
  CONSTRAINT leding_id_key PRIMARY KEY (lending_id),
  CONSTRAINT fk_member FOREIGN KEY (member_id) REFERENCES members (member_id),
  CONSTRAINT fk_book FOREIGN KEY (book_id) REFERENCES books (book_id)
);

SELECT
  *
FROM
  lendings;
