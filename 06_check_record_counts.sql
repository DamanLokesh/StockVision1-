SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT symbol) AS total_companies
FROM stock_analysis.default.stock_ml_features;
