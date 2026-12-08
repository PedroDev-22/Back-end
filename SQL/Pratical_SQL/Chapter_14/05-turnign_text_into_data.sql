CREATE TABLE crime_reports (
  crime_id integer PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
  case_number text,
  date_1 timestamptz,
  date_2 timestamptz,
  street text,
  city text,
  crime_type text,
  description text,
  original_text text NOT NULL
);

SELECT
  *
FROM
  crime_reports;

SELECT
  crime_id,
  regexp_match (original_text, '\d{1,2}\/\d{1,2}\/\d{2}')
FROM
  crime_reports
ORDER BY
  crime_id;

SELECT
  crime_id,
  regexp_matches (original_text, '\d{1,2}\/\d{1,2}\/\d{2}', 'g')
FROM
  crime_reports
ORDER BY
  crime_id;

SELECT
  crime_id,
  regexp_match (original_text, '-(\d{1,2}/\d{1,2}/\d{1,2})')
FROM
  crime_reports
ORDER BY
  crime_id;
