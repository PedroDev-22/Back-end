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
    6,
    'O Hobbit',
    'J.R.R. Tolkien',
    'Harper Collins',
    'Romance',
    2019,
    '9788595084742',
    54.90,
    22
  );

SELECT
  *
FROM
  books;

SAVEPOINT depois_de_inserir_hobbit;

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
    8,
    'Guerra e paz',
    'Dhoiostoieviesquy',
    'Penguim',
    'Infantil',
    2019,
    '1234567890123',
    407.90,
    1
  );

SELECT
  *
FROM
  books;

ROLLBACK TO SAVEPOINT depois_de_inserir_hobbit;

SELECT
  *
FROM
  books;

COMMIT;
