CREATE DATABASE hormuz;
CREATE SCHEMA hormuz.stocks;
CREATE TABLE hormuz.stocks.prices (
    date        DATE,
    open        FLOAT,
    high        FLOAT,
    low         FLOAT,
    close       FLOAT,
    volume      BIGINT,
    ticker      VARCHAR(10)
);


SELECT // Top stocks by average trading volume
    ticker,
    ROUND(AVG(volume), 0) AS avg_daily_volume
FROM hormuz.stocks.prices
GROUP BY ticker
ORDER BY avg_daily_volume DESC; 


SELECT // Monthly average closing price per stock:
    ticker,
    DATE_TRUNC('month', date) AS month,
    ROUND(AVG(close), 2) AS avg_close_price
FROM hormuz.stocks.prices
GROUP BY ticker, DATE_TRUNC('month', date)
ORDER BY ticker, month;
// Surprisingly calm market

SELECT // daily swings to scope in on the most volatile days
    ticker,
    date,
    ROUND(high - low, 2) AS daily_swing,
    ROUND(((high - low) / low) * 100, 2) AS swing_pct
FROM hormuz.stocks.prices
ORDER BY swing_pct DESC
LIMIT 10;
// Based on the results generated, airlines seemed to have the biggest panic inducing moments

// best and worst performing stocks measuring total % gain or loss
SELECT
    ticker,
    ROUND(MIN(close), 2) AS start_price,
    ROUND(MAX(close), 2) AS end_price,
    ROUND(((MAX(close) - MIN(close)) / MIN(close)) * 100, 2) AS pct_change
FROM hormuz.stocks.prices
WHERE date = (SELECT MIN(date) FROM hormuz.stocks.prices)
   OR date = (SELECT MAX(date) FROM hormuz.stocks.prices)
GROUP BY ticker
ORDER BY pct_change DESC;
// War tension = defense spending expectations
// Airlines were the most volatile but still ended up overall
// second defense stock also rallied, confirms the defense sector thesis


// Finally, we have a 30-day rolling average closing price to filter the noise and show the real trend
// also known as a window function; traders use this a lot
SELECT
    ticker,
    date,
    ROUND(close, 2) AS close_price,
    ROUND(AVG(close) OVER (
        PARTITION BY ticker
        ORDER BY date
        ROWS BETWEEN 29 PRECEDING AND CURRENT ROW
    ), 2) AS rolling_30d_avg
FROM hormuz.stocks.prices
ORDER BY ticker, date;
// Complete

