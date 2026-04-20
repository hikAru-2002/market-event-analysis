import yfinance as yf
import pandas as pd

tickers = ["XOM", "CVX", "LMT", "RTX", "DAL", "UAL", "ZIM"] # Stocks
 
df = yf.download(
    tickers,
    start="2026-02-28",
    end="2026-04-20",
    group_by="ticker"
)

all_data = []

for ticker in tickers:
    temp = df[ticker].copy()
    temp["Ticker"] = ticker
    temp = temp.reset_index()
    all_data.append(temp)

final = pd.concat(all_data)
final.columns = [c.upper() for c in final.columns]
final.to_csv("hormuz_stocks.csv", index=False)

print("Done! hormuz_stocks.csv created.")