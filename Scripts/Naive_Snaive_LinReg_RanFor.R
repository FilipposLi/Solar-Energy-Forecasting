# First establish most basic models for comparison
# 1. Naive model
fc_naive <- naive(energy_ts, h = 365)
# 2. Seasonal naive model
fc_snaive <- snaive(energy_ts, h = 365)
# Compare
accuracy(fc_naive)
accuracy(fc_snaive)
# Extract residuals
res_naive <- residuals(fc_naive)
res_snaive <- residuals(fc_snaive)

# 3. Multiple Linear Regression Fit
model_lm <- lm(
  Energy_MWh ~ temp + clouds_all + dayLength,
  data = d_train
)

# Extract residuals
res_lm <- residuals(model_lm)
summary(model_lm)   #All variables are statistically significant
checkresiduals(model_lm)

# 4. Random Forest
set.seed(4)

model_rf <- randomForest(
  Energy_MWh ~ temp + clouds_all + dayLength,
  data = d_train,
  ntree = 500,
  importance = TRUE
)

print(model_rf)
# Calculate RF training residuals
rf_residuals <- na.omit(
  model_rf$y - model_rf$predicted
)
