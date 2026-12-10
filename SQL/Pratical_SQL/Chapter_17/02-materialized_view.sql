DROP VIEW nevada_counties_pop_2019;

--________________
CREATE MATERIALIZED VIEW nevada_counties_pop_2019 AS
SELECT
  county_name,
  state_fips,
  county_fips,
  pop_est_2019
FROM
  us_counties_pop_est_2019
WHERE
  state_name = 'Nevada';

REFRESH MATERIALIZED VIEW nevada_counties_pop_2019;
