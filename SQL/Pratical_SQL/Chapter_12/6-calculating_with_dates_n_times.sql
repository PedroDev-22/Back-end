SELECT '1929-09-30'::date - '1929-09-27'::date;

SELECT '1929-09-30'::date + '5 years'::interval;

SELECT '1945-07-12'::date - '1918-03-04'::date;

SELECT EXTRACT(YEAR FROM AGE('1945-07-12'::date, '1918-03-04'::date));
