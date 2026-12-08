SELECT president, 
       speech_date, 
       ts_rank(search_speech_text, 
               to_tsquery('english', 'war & security & threat & enemy')) 
               AS score 
FROM president_speeches 
  WHERE search_speech_text @@ 
      to_tsquery('english', 'war & security & threat & enemy') 
ORDER BY score DESC 
LIMIT 5;

SELECT president, 
       speech_date, 
       ts_rank(search_speech_text, 
               to_tsquery('english', 'war & security & threat & enemy'), 
2)::numeric 
               AS score 
FROM president_speeches 
WHERE search_speech_text @@ 
      to_tsquery('english', 'war & security & threat & enemy') 
ORDER BY score DESC 
LIMIT 5;
