# Run with Rscript Labs/Lab-01/Lab-01.R from the module root.
# No extra R packages are required. Plots are interactive on a desktop.

# Store the data values in a vector x
x <- c(4.5, 6.5, 6.4, 8.9, 4.1, 6.4, 6.3, 9.1, 12.1, 1.4, 1.4, 4.6, 1.6, 9.8, 7.2, 6.5,
       4.1, 6.5, 11.6, 2.9)

# View x
x

# Find the average
mean(x)

# Find the standard deviation
sd(x)

# Find the number of observations
length(x)

# Find various summary statistics
summary(x)

# Generate a histogram of x
hist(x)

# Set a seed for reproducibility
set.seed(6124)
# Store the value of a scalar in n
n <- 100
# Generate a vector of independent standard normal variables.
x <- rnorm(n)

# Generate a histogram of x
hist(x)

# Consult ?rnorm interactively if desired.

#---------------------------------------------------------
  

# Read the data into R
data1 <- read.csv("Labs/Lab-01/Lab1a.csv")
data1

# mean
mean(data1$var1)

#Question 1
# Store the data values in a vector x
x <- c(1.1, 1.8, 2, 2.4, 2.5, 2.8, 2.9, 3, 3.4, 3.4, 4)
# Generate a histogram of x
hist(x)
# Find various summary statistics
summary(x)

#Question 2
# Set a seed for reproducibility
set.seed(4002)
# Store the value of a scalar in n
n <- 1000
# Generate a vector of independent standard normal variables.
x <- rnorm(n)
# Generate a histogram of x
hist(x)

#Question 3
# Set a seed for reproducibility
set.seed(1783)
# Store the value of a scalar in n
n <- 200
# Generate a vector of independent standard normal variables.
x <- rnorm(n, 30, 9)

#Question 4
# Set a seed for reproducibility
set.seed(1783)
# Store the value of a scalar in n
n <- 20000
# Generate a vector of independent standard normal variables.
x <- rnorm(n, 30, 9)
# Generate a histogram of x
hist(x)

#Question 5
# Read the data into R
data2 <- read.csv("Labs/Lab-01/Lab1b.csv")
data2
head(data2)
# Generate a histogram of x
hist(data2$x1)
hist(data2$x2)
hist(data2$x3)
# Find various summary statistics
summary(data2$x1)
summary(data2$x2)
summary(data2$x3)

#Question 6
# Consult ?hist interactively if desired.
