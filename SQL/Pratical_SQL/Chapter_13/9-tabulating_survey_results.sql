CREATE EXTENSION tablefunc;

CREATE TABLE ice_cream_survey (
  response_id integer PRIMARY KEY,
  office text,
  flavor text
);

SELECT
  *
FROM
  ice_cream_survey
ORDER BY
  response_id
LIMIT
  5;

SELECT
  *
FROM
  crosstab (
    'SELECT office, 
            flavor, 
            count(*) 
               FROM ice_cream_survey 
               GROUP BY office, flavor 
               ORDER BY office',
    'SELECT flavor 
               FROM ice_cream_survey 
               GROUP BY flavor 
               ORDER BY flavor'
  ) AS (
    office text,
    chocolate bigint,
    strawberry bigint,
    vanilla bigint
  );

SELECT
  *
FROM
  ice_cream_survey;

CREATE TABLE temperature_readings (
  station_name text,
  observation_date date,
  max_temp integer,
  min_temp integer,
  CONSTRAINT temp_key PRIMARY KEY (station_name, observation_date)
);

SELECT
  *
FROM
  crosstab (
    'SELECT 
      station_name, 
      date_part(''month'', observation_date), 
      percentile_cont(.5) 
          WITHIN GROUP (ORDER BY max_temp) 
    FROM temperature_readings 
    GROUP BY station_name, 
             date_part(''month'', observation_date) 
    ORDER BY station_name',
    'SELECT month 
     FROM generate_series(1,12) month'
  ) AS (
    station text,
    jan numeric(3, 0),
    feb numeric(3, 0),
    mar numeric(3, 0),
    apr numeric(3, 0),
    may numeric(3, 0),
    jun numeric(3, 0),
    jul numeric(3, 0),
    aug numeric(3, 0),
    sep numeric(3, 0),
    oct numeric(3, 0),
    nov numeric(3, 0),
    dec numeric(3, 0)
  );
