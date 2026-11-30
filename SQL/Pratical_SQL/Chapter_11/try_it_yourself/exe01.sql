-- In Listing 11-2, the correlation coefficient, or r value, of the variables
-- pct_bachelors_higher and median_hh_income was about 0.70. Write a query using the
-- same dataset to show the correlation between pct_masters_higher and
-- median_hh_income. Is the r value higher or lower? What might explain the difference?

SELECT 
    round(
        (corr(pct_masters_higher, median_hh_income))::numeric, 1) AS corr_master_income 
FROM acs_2014_2018_stats

-- Lower
-- Because the first have more impact on the income value than the second.