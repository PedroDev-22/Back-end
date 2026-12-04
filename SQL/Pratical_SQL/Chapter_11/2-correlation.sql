SELECT corr(median_hh_income, pct_bachelors_higher) 
    AS bachelors_income_r 
FROM acs_2014_2018_stats;

SELECT 
  round( 
      corr(median_hh_income, pct_bachelors_higher)::numeric, 2
      ) AS bachelors_income_r, 
    round( 
      corr(pct_travel_60_min, median_hh_income)::numeric, 2 
      ) AS income_travel_r, 
    round( 
      corr(pct_travel_60_min, pct_bachelors_higher)::numeric, 2
      ) AS bachelors_travel_r 
FROM acs_2014_2018_stats;
