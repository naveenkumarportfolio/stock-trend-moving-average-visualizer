# Project: Stock Trend Visualizer

# 1. Load package
library(quantmod)

# 2. Select stock
stock_symbol <- "RELIANCE.NS"

# 3. Download historical data
stock_data <- getSymbols(
  stock_symbol,
  src = "yahoo",
  from = "2024-01-01",
  to = Sys.Date(),
  auto.assign = FALSE
)

# 4. Display first 6 rows
head(stock_data)

# 5. Display last 6 rows
tail(stock_data)
# Calculate moving averages

stock_data$SMA_50 <- SMA(
  Cl(stock_data),
  n = 50
)

stock_data$SMA_200 <- SMA(
  Cl(stock_data),
  n = 200
)

# Display results
tail(stock_data)
# Convert stock data into a dataframe

stock_df <- data.frame(
  Date = index(stock_data),
  Close = as.numeric(Cl(stock_data)),
  SMA_50 = as.numeric(stock_data$SMA_50),
  SMA_200 = as.numeric(stock_data$SMA_200)
)

# Create stock chart

ggplot(stock_df, aes(x = Date)) +
  
  geom_line(
    aes(y = Close, color = "Stock Price")
  ) +
  
  geom_line(
    aes(y = SMA_50, color = "50 Day SMA")
  ) +
  
  geom_line(
    aes(y = SMA_200, color = "200 Day SMA")
  ) +
  
  labs(
    title = "Reliance Industries - Stock Trend Analysis",
    subtitle = "Closing Price vs 50-Day and 200-Day Moving Averages",
    x = "Date",
    y = "Price (INR)",
    color = "Indicators"
  ) +
  
  theme_minimal()
# Generate crossover signals

stock_df <- stock_df %>%
  
  mutate(
    Signal = case_when(
      
      SMA_50 > SMA_200 ~ "Bullish",
      
      SMA_50 < SMA_200 ~ "Bearish",
      
      TRUE ~ "Neutral"
    )
  )

# Display latest signal

tail(stock_df, 10)
