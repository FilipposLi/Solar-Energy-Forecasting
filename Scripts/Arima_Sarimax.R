# 5. ARIMA 
model_arima <- auto.arima(
  energy_ts,
  seasonal = FALSE,
  stepwise = FALSE,
  approximation = FALSE
)

summary(model_arima)
checkresiduals(model_arima)

# 6. SARIMAX
model_arimax <- auto.arima(
  energy_ts,
  xreg = as.matrix(d_train[, c("temp", "clouds_all", "dayLength")]),
  seasonal = FALSE,
  stepwise = TRUE,
  approximation = TRUE
)

summary(model_arimax)
checkresiduals(model_arimax)

# 7. SARIMAX
model_sarimax <- auto.arima(
  energy_ts,
  xreg = as.matrix(d_train[, c("temp", "clouds_all", "dayLength")]),
  seasonal = TRUE,
  stepwise = TRUE,
  approximation = TRUE
)

summary(model_sarimax)
heckresiduals(model_sarimax)
