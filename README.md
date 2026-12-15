# 📈 Stock Trend & Moving Average Visualizer

A financial data analytics project built using **R** to analyse historical stock market prices, calculate 50-day and 200-day Simple Moving Averages (SMA), and visualize stock market trends.

The project uses real historical stock market data from Yahoo Finance and applies basic technical analysis concepts to identify potential bullish and bearish market trends.

## 🎯 Project Objectives

- Retrieve historical stock market data using R.
- Analyse daily stock closing prices.
- Calculate 50-day and 200-day Simple Moving Averages.
- Visualize stock price movements using financial charts.
- Understand Golden Cross and Death Cross indicators.
- Apply R programming to practical financial market analysis.

## 🛠️ Technologies & Packages

| Technology | Purpose |
|---|---|
| R | Programming language |
| RStudio | Development environment |
| quantmod | Historical stock data retrieval |
| TTR | Technical indicator calculations |
| ggplot2 | Data visualization |
| dplyr | Data manipulation |
| tidyr | Data organization |
| lubridate | Date handling |

## 📊 Key Financial Concepts

### 1. Simple Moving Average (SMA)

A Simple Moving Average calculates the average closing price of a stock over a specified number of trading days.

**50-Day SMA**

Average closing price over the previous 50 trading sessions.

**200-Day SMA**

Average closing price over the previous 200 trading sessions.

### 2. Golden Cross

A bullish technical indicator that occurs when the 50-day SMA crosses above the 200-day SMA.

### 3. Death Cross

A bearish technical indicator that occurs when the 50-day SMA crosses below the 200-day SMA.

*Note: These indicators are commonly used in technical analysis but do not guarantee future market movements.*

## ⚙️ Project Workflow

1. Import required R packages.
2. Select a stock market ticker.
3. Retrieve historical stock data from Yahoo Finance.
4. Extract daily closing prices.
5. Calculate 50-day and 200-day SMAs.
6. Convert financial data into a structured dataframe.
7. Visualize stock prices and moving averages.
8. Analyse bullish and bearish trends.

## 💻 Installation & Execution

### Step 1: Install Required Packages

```r
install.packages(c(
  "quantmod",
  "ggplot2",
  "dplyr",
  "TTR",
  "tidyr",
  "lubridate"
))
```

### Step 2: Load Libraries

```r
library(quantmod)
library(ggplot2)
library(dplyr)
library(TTR)
library(tidyr)
library(lubridate)
```

### Step 3: Download Historical Stock Data

```r
stock_symbol <- "RELIANCE.NS"

stock_data <- getSymbols(
  stock_symbol,
  src = "yahoo",
  from = "2024-01-01",
  to = Sys.Date(),
  auto.assign = FALSE
)
```

### Step 4: Calculate Moving Averages

```r
stock_data$SMA_50 <- SMA(Cl(stock_data), n = 50)

stock_data$SMA_200 <- SMA(Cl(stock_data), n = 200)
```

### Step 5: Generate Visualization

The project uses ggplot2 to display:

- Historical closing prices
- 50-day moving average
- 200-day moving average

## 📈 Expected Output

The final visualization displays stock price movements alongside the two moving averages, helping users understand longer-term market trends and possible crossover signals.

## 🎓 Learning Outcomes

Through this project, I developed practical experience in:

- R programming fundamentals.
- Financial data retrieval and processing.
- Working with date-based datasets.
- Technical analysis and moving averages.
- Data visualization using ggplot2.
- Applying quantitative concepts to real-world financial markets.

## 🔮 Future Improvements

- Add automatic Golden Cross and Death Cross date detection.
- Include candlestick charts.
- Compare multiple stocks.
- Build an interactive Shiny dashboard.
- Add RSI and MACD technical indicators.
- Include stock performance and volatility analysis.

## ⚠️ Disclaimer

This project is developed for educational and analytical purposes only. The technical indicators generated are not investment recommendations or guarantees of future stock performance.

## 👨‍💻 Author

**Naveen Rajput**

BBA – Finance & Marketing Analytics

Interested in Financial Analytics, Investment Research, Quantitative Finance and Data Visualization.

---

⭐ If you find this project useful, feel free to explore and learn from the code.
