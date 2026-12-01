-- Using the AT TIME ZONE keywords, write a query that displays the date and time for
-- London, Johannesburg, Moscow, and Melbourne the moment January 1, 2100, arrives
-- in New York City. Use the code in Listing 12-5 to find time zone names.
SELECT
  *
FROM
  pg_timezone_names
WHERE
  name ILIKE '%Melbourne'
  OR name ILIKE '%Johannesburg';

SELECT
  '2100-01-01 00:00:00 EST' AT TIME ZONE 'Europe/London',
  '2100-01-01 00:00:00 EST' AT TIME ZONE 'Africa/Johannesburg',
  '2100-01-01 00:00:00 EST' AT TIME ZONE 'Europe/Moscow',
  '2100-01-01 00:00:00 EST' AT TIME ZONE 'Australia/Melbourne'
FROM
  time_zone_test;
