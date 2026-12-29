SELECT
    symbol,
    date,
    close,
    LAG(close, 1) OVER (PARTITION BY symbol ORDER BY date) AS previous_close,
    ROUND(
        (
            (close - LAG(close, 1) OVER (PARTITION BY symbol ORDER BY date)) /
            LAG(close, 1) OVER (PARTITION BY symbol ORDER BY date)
        ) * 100, 2
    ) AS daily_return
FROM stock_analysis.default.sp_500_stocks
ORDER BY symbol, date;
