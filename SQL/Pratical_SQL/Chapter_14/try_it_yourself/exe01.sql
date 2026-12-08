--The style guide of a publishing company you’re writing for wants you to avoid commas before suffixes in
--names. But there are several names like Alvarez, Jr. and Williams, Sr. in your database. Which
--functions can you use to remove the comma? Would a regular expression function help? 
-- How would you capture just the suffixes to place them into a separate column?
SELECT
  replace ('Alvarez, Jr.', ',', '');

SELECT
  regexp_replace ('Williams, Jr.', ',', '');

SELECT
  (regexp_match ('Williams, Jr.', '.*, (.*)'))[1];
