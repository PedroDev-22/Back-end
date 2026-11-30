SELECT
    year,
    month,
    soybeans_export_value,
    round(
        sum(soybeans_export_value) OVER (
            ORDER BY
                year,
                month ROWS BETWEEN 11 PRECEDING
                AND CURRENT ROW
        ),
        0
    ) AS twelve_month_sum
FROM
    us_exports;


-- Trend: They maximized in 2016