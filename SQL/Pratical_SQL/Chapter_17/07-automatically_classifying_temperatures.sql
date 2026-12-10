CREATE TABLE temperature_test (
  station_name text,
  observation_date date,
  max_temp integer,
  min_temp integer,
  max_temp_group text,
  PRIMARY KEY (station_name, observation_date)
);

---=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
CREATE OR REPLACE FUNCTION classify_max_temp () RETURNS trigger AS $$ 
BEGIN 
    CASE 
       WHEN NEW.max_temp >= 90 THEN 
           NEW.max_temp_group := 'Hot'; 
       WHEN NEW.max_temp >= 70 AND NEW.max_temp < 90 THEN 
           NEW.max_temp_group := 'Warm'; 
       WHEN NEW.max_temp >= 50 AND NEW.max_temp < 70 THEN 
           NEW.max_temp_group := 'Pleasant'; 
       WHEN NEW.max_temp >= 33 AND NEW.max_temp < 50 THEN 
           NEW.max_temp_group := 'Cold'; 
       WHEN NEW.max_temp >= 20 AND NEW.max_temp < 33 THEN 
           NEW.max_temp_group := 'Frigid'; 
       WHEN NEW.max_temp < 20 THEN 
           NEW.max_temp_group := 'Inhumane'; 
       ELSE NEW.max_temp_group := 'No reading'; 
    END CASE; 
    RETURN NEW; 
END; 
$$ LANGUAGE plpgsql;

CREATE TRIGGER temperature_insert
BEFORE INSERT ON temperature_test FOR EACH ROW
EXECUTE PROCEDURE classify_max_temp ();

--___________
INSERT INTO
  temperature_test
VALUES
  ('North Station', '1/19/2023', 10, -3),
  ('North Station', '3/20/2023', 28, 19),
  ('North Station', '5/2/2023', 65, 42),
  ('North Station', '8/9/2023', 93, 74),
  ('North Station', '12/14/2023', NULL, NULL);

SELECT
  *
FROM
  temperature_test
ORDER BY
  observation_date;
