SELECT
    stabr,
    city,
    libname,
    visits,
    popu_lsa,
    round((visits::numeric / popu_lsa) * 1000, 1) AS rate_visits,
    rank() OVER (
        ORDER BY
            (visits::numeric / popu_lsa) DESC
    )
FROM
    pls_fy2018_libraries
WHERE
    popu_lsa >= 250000;

-- No.1 = PINELLAS PUBLIC LIBRARY COOPERATIVE