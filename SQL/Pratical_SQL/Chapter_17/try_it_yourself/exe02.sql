CREATE OR REPLACE FUNCTION rate_per_thousand (
  observed_number numeric,
  base_number numeric,
  decimal_places integer DEFAULT 1
) RETURNS numeric AS 'SELECT round((observed_number / base_number) * 1000, decimal_places);' LANGUAGE SQL IMMUTABLE RETURNS NULL ON NULL INPUT;

SELECT
  rate_per_thousand (925, 92446);
