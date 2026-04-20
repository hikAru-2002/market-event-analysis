## Overview
SQL analysis of how a major 2026 geopolitical event impacted stocks 
across energy, defense, airline, and shipping sectors.
Data covers March 2 – April 20, 2026.

## The following tools used:
- Python (yfinance) — data extraction
- Snowflake — cloud data warehouse
- SQL — analysis
- VSCode — development environment

## Stocks Analyzed
| Ticker | Company | Sector |
|--------|---------|--------|
| XOM | ExxonMobil | Oil |
| CVX | Chevron | Oil |
| LMT | Lockheed Martin | Defense |
| RTX | Raytheon | Defense |
| DAL | Delta Airlines | Airline |
| UAL | United Airlines | Airline |
| ZIM | ZIM Shipping | Shipping |

## Key Findings
1. Defense stocks were the biggest winners — LMT gained 14.3% and RTX 
   gained 8%, suggesting markets priced in military escalation
2. Oil stocks barely moved despite the event directly threatening a major 
   oil chokepoint — XOM +5.3%, CVX +3%
3. Airlines were the most volatile sector — UAL swung nearly 12% 
   in a single day on March 9
4. Despite high daily volatility, UAL was the worst overall performer 
   at only +1.4% net gain

## Queries
1. Top stocks by average daily trading volume
2. Monthly average closing price per stock
3. Biggest single day price swings
4. Best and worst performing stocks overall
5. 30-day rolling average closing price (window function)