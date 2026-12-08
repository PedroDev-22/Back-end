-- Using any one of the presidents’ speeches, count the number of unique words that are five characters or
-- more. (Hint: You can use regexp_split_to_table() in a subquery to create a table of words to count.)
-- Bonus: Remove commas and periods at the end of each word.
WITH
  word_list (word) AS (
    SELECT
      regexp_split_to_table (
        replace (
          replace (replace (speech_text, ',', ''), '.', ''),
          ':',
          ''
        ),
        '\s'
      ) AS word
    FROM
      president_speeches
    WHERE
      speech_date = '1946-01-21'
  )
SELECT
  lower(word) AS cleaned_word,
  count(*)
FROM
  word_list
WHERE
  length (word) >= 5
GROUP BY
  cleaned_word
ORDER BY
  count(*) DESC;
