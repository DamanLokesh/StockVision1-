CREATE OR REPLACE TABLE stock_analysis.default.stock_ml_features AS

WITH base AS (
    SELECT symbol, date, close, volume,
        LAG(close) OVER (PARTITION BY symbol ORDER BY date) AS previous_close,
        LEAD(close) OVER (PARTITION BY symbol ORDER BY date) AS next_close
    FROM stock_analysis.default.sp_500_stocks
),

features AS (
    SELECT symbol, date, close, volume, previous_close, next_close,
        AVG(close) OVER (
        PARTITION BY symbol
        ORDER BY date
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) AS moving_avg_7,
        STDDEV(close) OVER (
        PARTITION BY symbol
        ORDER BY date
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) AS volatility_7,
        AVG(volume) OVER (
        PARTITION BY symbol
        ORDER BY date
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) AS avg_volume_7,
        COUNT(*) OVER (
        PARTITION BY symbol
        ORDER BY date
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) AS records_7
    FROM base
)

SELECT
    symbol,
    date,
    close,
    ROUND(((close - previous_close) / previous_close) * 100, 2) AS daily_return,
    ROUND(moving_avg_7, 2) AS moving_avg_7,
    ROUND(volatility_7, 2) AS volatility_7,
    ROUND(avg_volume_7, 2) AS avg_volume_7,
    next_close
FROM features
WHERE previous_close IS NOT NULL
  AND next_close IS NOT NULL
  AND records_7 = 7
  AND previous_close != 0;
