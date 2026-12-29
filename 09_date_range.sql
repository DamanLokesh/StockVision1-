SELECT
    MIN(date) AS first_date,
    MAX(date) AS last_date
FROM stock_analysis.default.stock_ml_features;
