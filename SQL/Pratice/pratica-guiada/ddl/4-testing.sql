SELECT
  *
FROM
  members;

INSERT INTO
  members (name, email, status)
VALUES
  (
    'João Barros da Silva',
    'ana.silva@email.com',
    'active'
  );

-- Já existe, ok
-- _______________________________
SELECT
  *
FROM
  lendings;

INSERT INTO
  lendings (member_id, book_id, lending_date)
VALUES
  (3, 7, '2026-10-17');

-- Não existe, ok
--_______________________________
SELECT
  *
FROM
  books;

INSERT INTO
  books
VALUES
  (
    6,
    '1984',
    'George Orwel',
    'Principis',
    'Romance',
    '2021',
    '9786555522266',
    -2.30,
    11
  )
  -- Erro por causa do ckech de preço negativo, ok.
