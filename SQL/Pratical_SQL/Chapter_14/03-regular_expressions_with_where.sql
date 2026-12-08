SELECT county_name 
FROM us_counties_pop_est_2019 
WHERE county_name ~* '(lade|lare)' 
ORDER BY county_name; 
 
SELECT county_name 
FROM us_counties_pop_est_2019 
WHERE county_name ~* 'ash'AND county_name !~ 'Wash' 
ORDER BY county_name;
