SELECT
  *
FROM
  meat_poultry_egg_establishments
LIMIT
  1;

-- Creating the function to give value to inspection_deadline
CREATE OR REPLACE FUNCTION inspect_deadline_timestamp () RETURNS trigger AS $$
BEGIN
  NEW.inspection_deadline = now() + '6 months'::interval;
RETURN NULL;
END;
$$ LANGUAGE plpgsql;

-- Creating the trigger and when he will be called
CREATE TRIGGER inspect_deadline_update
BEFORE INSERT ON meat_poultry_egg_establishments FOR EACH ROW
EXECUTE PROCEDURE inspect_deadline_timestamp ();

-- Testing the trigger
INSERT INTO
  meat_poultry_egg_establishments (establishment_number, company)
VALUES
  ('t135281', 'testcompany');

SELECT
  *
FROM
  meat_poultry_egg_establishments
WHERE
  establishment_number = 't135281';
