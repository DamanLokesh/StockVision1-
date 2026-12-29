SELECT
    symbol,
    date,
    volume,
    ROUND(
        AVG(volume) OVER (
        PARTITION BY symbol
        ORDER BY date
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ), 2
    ) AS avg_volume_7
FROM stock_analysis.default.sp_500_stocks
ORDER BY symbol, date;
