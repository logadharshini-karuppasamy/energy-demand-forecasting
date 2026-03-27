###############################################################
# Assignment 1: Time Series Analysis of Energy Demand in Victoria
# Student Name : Logadharshini Karuppasamy
# Student ID   : S4148604
# Date         : 15 March 2026
#
# Objective:
# To identify the best fitting trend model among the linear,
# quadratic, cosine, and cyclical trend models, and to forecast
# the next 15 minutes of energy demand.
###############################################################

# Step 1:  Loading the dataset
energy_data <- read.csv(file.choose())

# Step 2: Inspecting the dataset
head(energy_data)
tail(energy_data)
str(energy_data)

# Step 3: Extract variables
minute <- energy_data$Minute
demand <- energy_data$Demand..GW.100.

# Step 4: Descriptive statistics for demand
summary(demand)

# Step 5: Time series plot
plot(minute, demand,
     type = "l",
     col = "red",
     lwd = 3,
     main = "Energy Demand in Victoria",
     xlab = "Minute",
     ylab = "Demand (GW/100)")
grid()

# Step 6: Histogram of demand
hist(demand,
     col = "yellow",
     border = "black",
     main = "Distribution of Energy Demand",
     xlab = "Demand (GW/100)")

# Step 7: Linear trend model
linear_model <- lm(demand ~ minute)
summary(linear_model)

# Plot fitted vs observed values for linear model
plot(minute, demand,
     type = "l",
     col = "orange",
     lwd = 3,
     main = "Linear Model Fit",
     xlab = "Minute",
     ylab = "Demand (GW/100)")

abline(linear_model,
       col = "blue",
       lwd = 2)

legend("topright",
       legend = c("Observed", "Linear Fit"),
       col = c("black", "blue"),
       lwd = 2)

# Step 8: Quadratic trend model
quadratic_model <- lm(demand ~ minute + I(minute^2))
summary(quadratic_model)

# Plot fitted vs observed values for quadratic model
plot(minute, demand,
     type = "l",
     col = "black",
     lwd = 3,
     main = "Quadratic Model Fit",
     xlab = "Minute",
     ylab = "Demand (GW/100)")

lines(minute, fitted(quadratic_model),
      col = "blue",
      lwd = 2)

legend("topright",
       legend = c("Observed", "Quadratic Fit"),
       col = c("black", "blue"),
       lwd = 2)


# Step 9: Cosine model
cosine_model <- lm(demand ~ minute + I(minute^2) + cos(minute))
summary(cosine_model)

# Plot fitted vs observed values for cosine model
plot(minute, demand,
     type = "l",
     col = "lightblue",
     lwd = 3,
     main = "Cosine Model Fit",
     xlab = "Minute",
     ylab = "Demand (GW/100)")

lines(minute, fitted(cosine_model),
      col = "red",
      lwd = 2)

legend("topright",
       legend = c("Observed", "Cosine Fit"),
       col = c("black", "blue"),
       lwd = 2)

# Step 10: Cyclical model
cyclical_model <- lm(demand ~ minute + I(minute^2) + sin(minute) + cos(minute))
summary(cyclical_model)

# Plot fitted vs observed values for cyclical model
plot(minute, demand,
     type = "l",
     col = "blue",
     lwd = 3,
     main = "Cyclical Model Fit",
     xlab = "Minute",
     ylab = "Demand (GW/100)")

lines(minute, fitted(cyclical_model),
      col = "black",
      lwd = 2)

legend("topright",
       legend = c("Observed", "Cyclical Fit"),
       col = c("black", "blue"),
       lwd = 2)

# Step 11: Compare fitted models
model_comparison <- data.frame(
  Model = c("Linear", "Quadratic", "Cosine", "Cyclical"),
  R_squared = c(summary(linear_model)$r.squared,
                summary(quadratic_model)$r.squared,
                summary(cosine_model)$r.squared,
                summary(cyclical_model)$r.squared),
  Adjusted_R_squared = c(summary(linear_model)$adj.r.squared,
                         summary(quadratic_model)$adj.r.squared,
                         summary(cosine_model)$adj.r.squared,
                         summary(cyclical_model)$adj.r.squared),
  Residual_SE = c(summary(linear_model)$sigma,
                  summary(quadratic_model)$sigma,
                  summary(cosine_model)$sigma,
                  summary(cyclical_model)$sigma),
  AIC = c(AIC(linear_model),
          AIC(quadratic_model),
          AIC(cosine_model),
          AIC(cyclical_model))
)

model_comparison

# Step 12: Combined comparison of all models
plot(minute, demand,
     type = "l",
     col = "black",   
     lwd = 3,
     main = "Comparison of Model Fits",
     xlab = "Minute",
     ylab = "Demand (GW/100)")

grid()

lines(minute, fitted(linear_model), col = "red", lwd = 2)
lines(minute, fitted(quadratic_model), col = "blue", lwd = 5)   # Best model highlighted
lines(minute, fitted(cosine_model), col = "green", lwd = 2)
lines(minute, fitted(cyclical_model), col = "orange", lwd = 2)

legend("topright",
       legend = c("Observed", "Linear", "Quadratic", "Cosine", "Cyclical"),
       col = c("black", "red", "blue", "green", "orange"),
       lwd = c(3,2,3,2,2))

# Step 12: Diagnostic plots for quadratic model
# Diagnostic plots to assess model assumptions
par(mfrow = c(2,2))
plot(quadratic_model)
par(mfrow = c(1,1))

# Step 13: Autocorrelation checks
acf(demand, main = "ACF of Observed Demand")
acf(residuals(quadratic_model), main = "ACF of Quadratic Model Residuals")

# Step 14: Select best model
# The quadratic model is selected as the best model because it has
# the highest adjusted R-squared and the lowest AIC among the models.
best_model <- quadratic_model

# Step 15: Forecast next 15 minutes
future_minutes <- data.frame(
  minute = 153:167
)

predicted_demand <- predict(best_model, newdata = future_minutes)

forecast <- data.frame(
  minute = 153:167,
  predicted_demand = predicted_demand
)

forecast

# Step 16: Plot forecast with original data
plot(minute, demand,
     type = "l",
     col = "red",
     lwd = 3,
     xlim = c(1,167),
     main = "Energy Demand Forecast",
     xlab = "Minute",
     ylab = "Demand (GW/100)")
grid()

lines(forecast$minute, forecast$predicted_demand,
      col = "blue",
      lwd = 4,
      lty = 2)

legend("topright",
       legend = c("Observed Demand", "Forecast Demand"),
       col = c("red", "blue"),
       lwd = c(3,4),
       lty = c(1,2))
