head(pressure)     # inspecting the start of the pressure dataset 
cor(pressure$temperature, pressure$pressure) # checking the correlation between the variables temperature and pressure
plot(pressure$temperature, pressure$pressure) # creating ascatter plot of the data that shows both the points
scatter.smooth(x=pressure$pressure, y=pressure$temperature, main="Temperature ~ Pressure")  # scatterplot with a smoothed line of the points 

par(mfrow=c(1, 2))  # divide graph area in 2 columns
boxplot(pressure$temperature, main="Temperature") # box plot for 'temperature'
which(pressure$temperature %in% boxplot.stats(pressure$temperature)$out) # displaying the outliers
boxplot(pressure$pressure, main="Pressure")  # box plot for 'pressure'
which(pressure$pressure %in% boxplot.stats(pressure$pressure)$out) # displaying the outliers

par(mfrow=c(1, 2))
plot(density(pressure$temperature), main="Density Plot: Temperature")
plot(density(pressure$pressure), main="Density Plot: Pressure")
par(mfrow=c(1, 1))  # back to 1 plot

pressure.lm <- lm(temperature ~ pressure, data=pressure)  # building a linear regression model on full data
print(pressure.lm)
summary(pressure.lm)

plot(pressure$pressure, pressure$temperature)   # visualizing the regression line on a scatterplot of our data
abline(pressure.lm)

pressure.res <- resid(pressure.lm)   # computing the residuals
plot(fitted(pressure.lm), pressure.res, ylab="Residuals", xlab="Fitted temperature", main="Pressure Linear Model") # plotting the residuals against the observed values
abline(0, 0) # the horizon
plot(density(pressure.res), main="Density Plot: residuals") #inspecting the residuals density

plot(pressure.lm) # each plot individually
par(mfrow=c(2,2)) # 2x2 grid of plots
plot(pressure.lm)
par(mfrow=c(1, 1))  # back to 1 plot
pressure.stdres = rstandard(pressure.lm)
qqnorm(pressure.stdres, ylab="Standardized Residuals", xlab="Normal Scores", main="Pressure dataset") # creating the standardised residuals and creating a normal probability plot (Q-Q plot)
qqline(pressure.stdres)

# Inspect exact coefficients rather than relying on a hard-coded equation.
print(coef(pressure.lm))
# With one predictor, the overall F test is equivalent to the square of the slope t test.
# Diagnostics (residual patterns, nonconstant variance, normality) determine suitability;
# a high correlation alone does not establish that a linear model is appropriate.
