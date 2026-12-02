-- Revise the ice cream survey crosstab in Listing 13-17 to flip the table.In other words,
-- make flavor the rows and office the columns. Which elements of the query do you need to change?
-- Are the counts different?
SELECT
  *
FROM
  crosstab (
    'SELECT flavor, 
            office, 
            count(*) 
    FROM ice_cream_survey 
    GROUP BY flavor, office 
    ORDER BY flavor',
    'SELECT office
     FROM ice_cream_survey 
     GROUP BY office 
     ORDER BY office'
  ) AS (
    flavor text,
    downtown bigint,
    midtown bigint,
    uptown bigint
  );

-- Switch all the cases of office by flavor and all flavor's cases by office and, on the AS, put the flavor (types) on the 
-- start and all the offices' name on the other side.
-- No.
