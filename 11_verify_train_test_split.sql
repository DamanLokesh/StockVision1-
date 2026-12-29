SELECT
    dataset_split,
    COUNT(*) AS total_records,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (), 2
    ) AS percentage
FROM stock_analysis.default.stock_ml_split
GROUP BY dataset_split
ORDER BY dataset_split;
