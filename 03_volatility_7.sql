SELECT
    symbol,
    date,
    close,
    ROUND(
        STDDEV(close) OVER (
        PARTITION BY symbol
        ORDER BY date
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ), 2
    ) AS volatility_7
FROM stock_analysis.default.sp_500_stocks
ORDER BY symbol, date;
