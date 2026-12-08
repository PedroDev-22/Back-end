CREATE TABLE president_speeches (
  president text NOT NULL,
  title text NOT NULL,
  speech_date date NOT NULL,
  speech_text text NOT NULL,
  search_speech_text tsvector,
  CONSTRAINT speech_key PRIMARY KEY (president, speech_date)
);

SELECT
  *
FROM
  president_speeches;

UPDATE president_speeches
SET
  search_speech_text = to_tsvector ('english', speech_text);

CREATE INDEX search_idx ON president_speeches USING gin (search_speech_text);

--_______________________________________________________

SELECT president, speech_date 
FROM president_speeches 
WHERE search_speech_text @@ to_tsquery('english', 'Vietnam') 
ORDER BY speech_date;

--________________________

SELECT president, 
       speech_date, 
       ts_headline(speech_text, to_tsquery('english', 'tax'), 
                   'StartSel = <, 
                    StopSel = >, 
                    MinWords=5, 
                    MaxWords=7, 
                    MaxFragments=1') 
FROM president_speeches 
WHERE search_speech_text @@ to_tsquery('english', 'tax') 
ORDER BY speech_date;

--_______________________________________________________

SELECT president, 
       speech_date, 
       ts_headline(speech_text, 
                   to_tsquery('english', 'transportation & !roads'), 
                   'StartSel = {, 
                    StopSel = }, 
                    MinWords=5, 
                    MaxWords=7, 
                    MaxFragments=1') 
FROM president_speeches 
WHERE search_speech_text @@ to_tsquery('english', 'transportation & !roads')
ORDER BY speech_date;

--_______________________________________________________

SELECT president, 
       speech_date, 
       ts_headline(speech_text, 
                   to_tsquery('english', 'military <-> defense'), 
                   'StartSel = {, 
                    StopSel = }, 
                    MinWords=5, 
                    MaxWords=7, 
                    MaxFragments=1') 
FROM president_speeches 
WHERE search_speech_text @@ 
      to_tsquery('english', 'military <-> defense') 
ORDER BY speech_date;

