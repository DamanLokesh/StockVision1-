SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN daily_return IS NULL THEN 1 ELSE 0 END) AS missing_daily_return,
    SUM(CASE WHEN moving_avg_7 IS NULL THEN 1 ELSE 0 END) AS missing_moving_avg,
    SUM(CASE WHEN volatility_7 IS NULL THEN 1 ELSE 0 END) AS missing_volatility,
    SUM(CASE WHEN avg_volume_7 IS NULL THEN 1 ELSE 0 END) AS missing_avg_volume,
    SUM(CASE WHEN next_close IS NULL THEN 1 ELSE 0 END) AS missing_target
FROM stock_analysis.default.stock_ml_features;
