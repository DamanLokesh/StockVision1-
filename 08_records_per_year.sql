SELECT
    YEAR(date) AS trading_year,
    COUNT(*) AS total_records
FROM stock_analysis.default.stock_ml_features
GROUP BY YEAR(date)
ORDER BY trading_year;
