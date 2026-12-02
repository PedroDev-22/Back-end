-- Revise the code in Listing 13-21 to dig deeper into the nuances of Waikiki’s high
-- temperatures. Limit the temps_collapsed table to the Waikiki maximum daily
-- temperature observations. Then use the WHEN clauses in the CASE statement to
-- reclassify the temperatures into seven groups that would result in the following text
-- output:
-- '90 or more' 
-- '88-89' 
-- '86-87' 
-- '84-85' 
-- '82-83' 
-- '80-81' 
-- '79 or less'
-- In which of those groups does Waikiki’s daily maximum temperature fall most often?
WITH
  temps_collapsed (max_temperature_group) AS (
    SELECT
      CASE
        WHEN max_temp >= 90 THEN '90 or more'
        WHEN max_temp >= 88
        AND max_temp < 90 THEN '88-89'
        WHEN max_temp >= 86
        AND max_temp < 88 THEN '86-87'
        WHEN max_temp >= 84
        AND max_temp < 86 THEN '84-85'
        WHEN max_temp >= 82
        AND max_temp < 84 THEN '82-83'
        WHEN max_temp >= 80
        AND max_temp < 82 THEN '80-81'
        ELSE '79 or less'
      END
    FROM
      temperature_readings
    WHERE
      station_name = 'WAIKIKI 717.2 HI US'
  )
SELECT
  max_temperature_group,
  count(*)
FROM
  temps_collapsed
GROUP BY
  max_temperature_group
ORDER BY
  count(*) DESC;

-- Most often: '86-87'.
