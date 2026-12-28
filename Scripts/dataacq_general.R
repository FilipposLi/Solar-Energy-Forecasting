library(dplyr)
library(ggplot2)
library(forecast)
library(tseries)
#  install.packages("randomForest")  # Run only if not already installed
library(randomForest)
# Import dataset
dt1<- read.csv("solar_weather.csv")
#Convert date column to Date format
dt1$Time <- as.POSIXct(dt1$Time, format = "%Y-%m-%d %H:%M:%S")
colnames(dt1)[2] <- "Energy_Wh"
#Split data
split_date <- as.POSIXct("2022-01-01 00:00:00")
dt_train <- dt1[dt1$Time < split_date, ]
dt_forec <- dt1[dt1$Time >= split_date, ]
