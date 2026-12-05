START TRANSACTION;

INSERT INTO
  books (
    book_id,
    title,
    author,
    publisher,
    genre,
    publication_year,
    ibsn,
    price,
    stock
  )
VALUES
  (
    7,
    '1984',
    'George Orwell',
    'Companhia das Letras',
    'Ficção Científica',
    2009,
    '9788535914849',
    -44.90,
    -3
  );

SELECT
  *
FROM
  books;

COMMIT;
