--Rewrite the query in Listing 14 -25 using the ts_rank_cd () function instead of ts_rank ().According to the PostgreSQL documentation,
--ts_rank_cd () computes cover density,
--which takes into account how close the lexeme search terms are to each other.
-- Does using the ts_rank_cd () function significantly change the results?

SELECT president, 
       speech_date, 
       ts_rank_cd(search_speech_text, 
               to_tsquery('english', 'war & security & threat & enemy'), 1) 
               AS score 
FROM president_speeches 
WHERE search_speech_text @@ 
      to_tsquery('english', 'war & security & threat & enemy') 
ORDER BY score DESC 
LIMIT 5;

-- It change the result.
