SELECT
  regexp_match (original_text, '(?:C0|SO)[0-9]+') AS case_number,
  regexp_match (original_text, '\d{1,2}\/\d{1,2}\/\d{2}') AS date_1,
  regexp_match (original_text, '\n(?:\w+ \w+|\w+)\n(.*):') AS crime_type,
  regexp_match (
    original_text,
    '(?:Sq.|Plz.|Dr.|Ter.|Rd.)\n(\w+ \w+|\w+)\n'
  ) AS city
FROM
  crime_reports
ORDER BY
  crime_id;

SELECT 
    crime_id, 
    (regexp_match(original_text, '(?:C0|SO)[0-9]+'))[1]
        AS case_number 
FROM crime_reports 
ORDER BY crime_id;

UPDATE crime_reports 
SET date_1 = 
( 
    (regexp_match(original_text, '\d{1,2}\/\d{1,2}\/\d{2}'))[1] 
       || ' ' || 
  (regexp_match(original_text, '\/\d{2}\n(\d{4})'))[1] 
       ||' America/New_York' 
 )::timestamptz 
RETURNING crime_id, date_1, original_text;

-- _______________________________________________


UPDATE crime_reports 
SET date_1 = 
    ( 
      (regexp_match(original_text, '\d{1,2}\/\d{1,2}\/\d{2}'))[1] 
          || ' ' || 
      (regexp_match(original_text, '\/\d{2}\n(\d{4})'))[1] 
          ||' America/New_York' 
    )::timestamptz, 
    date_2 = 
    CASE 
        WHEN (SELECT regexp_match(original_text, '-(\d{1,2}\/\d{1,2}\/\d{2})') IS NULL) 
                AND (SELECT regexp_match(original_text, '\/\d{2}\n\d{4}-(\d{4})') IS NOT NULL) 
        THEN
          ((regexp_match(original_text, '\d{1,2}\/\d{1,2}\/\d{2}'))[1] 
              || ' ' || 
          (regexp_match(original_text, '\/\d{2}\n\d{4}-(\d{4})'))[1] 
              ||' America/New_York' 
          )::timestamptz 
        WHEN (SELECT regexp_match(original_text, '-(\d{1,2}\/\d{1,2}\/\d{2})') IS NOT NULL) 
                AND (SELECT regexp_match(original_text, '\/\d{2}\n\d{4}-(\d{4})') IS NOT NULL) 
        THEN 
          ((regexp_match(original_text, '-(\d{1,2}\/\d{1,2}\/\d{1,2})'))[1] 
              || ' ' || 
          (regexp_match(original_text, '\/\d{2}\n\d{4}-(\d{4})'))[1] 
              ||' America/New_York' 
          )::timestamptz 
    END, 
    street = (regexp_match(original_text,
        'hrs.\n(\d+ .+(?:Sq.|Plz.|Dr.|Ter.|Rd.))'))[1], 
    city = (regexp_match(original_text, 
                           '(?:Sq.|Plz.|Dr.|Ter.|Rd.)\n(\w+ \w+|\w+)\n'))[1], 
    crime_type = (regexp_match(original_text, 
        '\n(?:\w+ \w+|\w+)\n(.*):'))[1], 
    description = (regexp_match(original_text, 
        ':\s(.+)(?:C0|SO)'))[1], 
    case_number = (regexp_match(original_text, 
        '(?:C0|SO)[0-9]+'))[1];

-- _________________________

SELECT date_1,
       date_2, 
       street, 
       city, 
       crime_type 
FROM crime_reports 
ORDER BY crime_id;
