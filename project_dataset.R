# For this daily analysis we will use only mean daily cloud coverage, max
# temperature and day length
# Calculate daily statistics
daily_data <- dt1 %>%
  mutate(Date = as.Date(Time)) %>%
  group_by(Date) %>%
  summarise(
    Energy_MWh = sum(Energy_Wh, na.rm = TRUE)/(10^6),
    temp = max(temp, na.rm = TRUE),
    clouds_all = mean(clouds_all, na.rm = TRUE),
    dayLength = first(dayLength)
  ) %>%
  ungroup()
daily_data <- daily_data[-1,]
# Split dataset
split_date <- as.Date("2022-01-01")
d_train <- daily_data[daily_data$Date < split_date, ]
d_forec <- daily_data[daily_data$Date >= split_date, ]
#Prepare
d_train <- d_train %>%
  arrange(Date)
# Ensure chronological order
d_train <- d_train %>% arrange(Date)
d_forec <- d_forec %>% arrange(Date)
# Check for duplicate dates
sum(duplicated(d_train$Date))
# Check for missing values
colSums(is.na(d_train))
#Convert to time series
energy_ts <- ts(
  d_train$Energy_MWh,
  frequency = 365,
  start = 2017
)
# Plot timeseries
autoplot(energy_ts) + 
  xlab("Year") + ylab("Energy produced/MWh") +
  ggtitle("Produced Energy in MWh")
# Decompose to investigate seasonality and trend
decomposed <- stl(
  energy_ts,
  s.window = "periodic"
)
plot(decomposed)

# Check stationarity
adf.test(energy_ts) # Evidence that daily energy prod series is stationary at the 5% significance level
# Examine autocorrelation (ACF)
acf(
  d_train$Energy_MWh,
  lag.max = 60,
  main = "ACF - Daily Energy Production",
  col = "#F28C28",
  lwd = 2
)

