x0 <- rnorm(4000,4,5)   #Creating a population of 4,000 with a variable from a Normal(4,5) distribution 
N0 <- length(x0)        #Recording the size, mean and sd of x0
mean0 <- mean(x0)
sd0 <- sd(x0)
x1 <- sample(x0,50)     #Drawing sample of size 50 from x0
x2 <- sample(x0,100)    #Drawing sample of size 100 from x0

x3 <- rexp(4000,2.1)    #Creating a population of 4,000 with a variable from an Exponential distribution with lambda = rate = 2.1
N3 <- length(x3)        #Recording the size, mean and sd of x3
mean3 <- mean(x3)
sd3 <- sd(x3)
x4 <- sample(x3,50)     #Drawing sample of size 50 from x3
x5 <- sample(x3,100)    #Drawing sample of size 100 from x3

n1 <- length(x1)        #Recording the size, mean and sd of x1
mean1 <- mean(x1)
sd1 <- sd(x1)
n2 <- length(x2)        #Recording the size, mean and sd of x2
mean2 <- mean(x2)
sd2 <- sd(x2)

n4 <- length(x4)        #Recording the size, mean and sd of x4
mean4 <- mean(x4)
sd4 <- sd(x4)
n5 <- length(x5)        #Recording the size, mean and sd of x5
mean5 <- mean(x5)
sd5 <- sd(x5)

# Known population SD: 5 for Normal(4,5), 1 / 2.1 for Exponential(rate=2.1).
# 95% confidence intervals for the sample means using a z-score or a t critical value.
confidence_intervals <- function(sample, known_sd) {
  n <- length(sample)
  estimate <- mean(sample)
  se_known <- known_sd / sqrt(n)
  se_sample <- sd(sample) / sqrt(n)
  z <- qnorm(0.975)
  t_critical <- qt(0.975, df = n - 1)
  data.frame(method = c("z, known SD", "t, sample SD"),
             lower = c(estimate - z * se_known, estimate - t_critical * se_sample),
             upper = c(estimate + z * se_known, estimate + t_critical * se_sample))
}
print(confidence_intervals(x1, 5))
print(confidence_intervals(x4, 1 / 2.1))

#make a qqplot and a histogram with normal density curve for x0
qqnorm(x0)
qqline(x0)
hist(x0, freq = FALSE)
xfit <- seq(min(x0), max(x0), length = 40) 
yfit <- dnorm(xfit, mean = mean(x0), sd = sd(x0))
lines(xfit, yfit)

#make a qqplot and a histogram with normal density curve for x1
qqnorm(x1)
qqline(x1)
hist(x1, freq = FALSE)
xfit <- seq(min(x1), max(x1), length = 40) 
yfit <- dnorm(xfit, mean = mean(x1), sd = sd(x1))
lines(xfit, yfit)

#make a qqplot and a histogram with normal density curve for x3
qqnorm(x3)
qqline(x3)
hist(x3, freq = FALSE)
xfit <- seq(min(x3), max(x3), length = 40) 
yfit <- dnorm(xfit, mean = mean(x3), sd = sd(x3))
lines(xfit, yfit)

#make a qqplot and a histogram with normal density curve for x4
qqnorm(x4)
qqline(x4)
hist(x4, freq = FALSE)
xfit <- seq(min(x4), max(x4), length = 40) 
yfit <- dnorm(xfit, mean = mean(x4), sd = sd(x4))
lines(xfit, yfit)


# A 95% confidence procedure covers the fixed population mean in 95% of repeated samples,
# provided the assumptions are met. For n=50, the CLT helps with a skewed exponential population;
# inspect the QQ plots rather than treating 95% as a probability for this particular interval.




