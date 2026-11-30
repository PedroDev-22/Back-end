CREATE TABLE acs_2014_2018_stats ( 
    geoid text CONSTRAINT geoid_key PRIMARY KEY, 
    county text NOT NULL, 
    st text NOT NULL, 
    pct_travel_60_min numeric(5,2), 
    pct_bachelors_higher numeric(5,2), 
    pct_masters_higher numeric(5,2), 
    median_hh_income integer, 
  CHECK (pct_masters_higher <= pct_bachelors_higher) 
); 

SELECT * FROM acs_2014_2018_stats;