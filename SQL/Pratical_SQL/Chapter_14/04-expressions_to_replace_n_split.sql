SELECT
  regexp_replace ('05/12/2024', '\d{4}', '2023');

SELECT
  regexp_split_to_table ('Four,score,and,seven,years,ago', ',');

SELECT
  regexp_split_to_array ('Phil Mike Tony Steve', ' ');

SELECT
  array_length (
    regexp_split_to_array ('Phil Mike Tony Steve', ' '),
    1
  );
