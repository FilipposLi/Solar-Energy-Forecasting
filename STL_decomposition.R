# 7.STL Decomposition 
decomp <- stl(
  energy_ts,
  s.window = "periodic",
  robust = TRUE
)

autoplot(decomp) +
  labs(
    title = "STL Decomposition of Daily Energy Production",
    x = "Time",
    y = "Energy (MWh)"
  ) +
  theme_bw()

fc_stl <- stlf(
  energy_ts,
  h = nrow(d_forec),
  method = "arima"
)
