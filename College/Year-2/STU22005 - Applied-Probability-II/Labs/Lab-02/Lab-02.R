# STU22005 - Applied Probability II - Laboratory 2
# Sampling distributions of sample means

sampling_means <- function(generator, seed, replicates, sample_size, ...) {
  set.seed(seed)
  observations <- generator(replicates * sample_size, ...)
  samples <- matrix(observations, nrow = replicates, ncol = sample_size)
  rowMeans(samples)
}

# Normal population: mean 100, variance 16; 1000 samples of size 10.
set.seed(8423)
normal_samples <- matrix(rnorm(10000, mean = 100, sd = 4), nrow = 1000, ncol = 10)
normal_means <- rowMeans(normal_samples)
print(head(normal_means))

old_par <- par(no.readonly = TRUE)
par(mfrow = c(3, 2), mar = c(4, 4, 4, 1))
for (i in 1:6) {
  hist(normal_samples[i, ], main = paste("Normal sample", i), xlab = "Value",
       xlim = c(85, 115))
}
par(old_par)
hist(normal_means, main = "Means of normal samples (n = 10)",
     xlab = "Sample mean", xlim = c(85, 115))

# Exponential population: rate 0.5, mean 2, variance 4.
set.seed(96358285)
exponential_samples <- matrix(rexp(10000, rate = 0.5), nrow = 1000, ncol = 10)
exponential_means <- rowMeans(exponential_samples)
print(head(exponential_means))

old_par <- par(no.readonly = TRUE)
par(mfrow = c(3, 2), mar = c(4, 4, 4, 1))
for (i in 1:6) {
  hist(exponential_samples[i, ], main = paste("Exponential sample", i),
       xlab = "Value", xlim = c(0, 10))
}
par(old_par)
hist(exponential_means, main = "Means of exponential samples (n = 10)",
     xlab = "Sample mean", xlim = c(0, 10))

# Questions 1-4: 1000 independently generated samples in each experiment.
normal_n5 <- sampling_means(rnorm, 6594, 1000, 5, mean = 50, sd = 3)
normal_n30 <- sampling_means(rnorm, 9278, 1000, 30, mean = 50, sd = 3)
exponential_n5 <- sampling_means(rexp, 3845, 1000, 5, rate = 0.4)
exponential_n30 <- sampling_means(rexp, 8651, 1000, 30, rate = 0.4)

normal_xlim <- range(c(normal_n5, normal_n30))
exponential_xlim <- c(0, max(exponential_n5, exponential_n30))

# Question 5: four-panel histogram comparison on matched x-axis scales.
old_par <- par(no.readonly = TRUE)
par(mfrow = c(2, 2), mar = c(4, 4, 3, 1))
hist(normal_n5, xlim = normal_xlim, main = "Normal: n = 5", xlab = "Sample mean")
hist(normal_n30, xlim = normal_xlim, main = "Normal: n = 30", xlab = "Sample mean")
hist(exponential_n5, xlim = exponential_xlim, main = "Exponential: n = 5", xlab = "Sample mean")
hist(exponential_n30, xlim = exponential_xlim, main = "Exponential: n = 30", xlab = "Sample mean")
par(old_par)

summary_table <- data.frame(
  population = c("Normal", "Normal", "Exponential", "Exponential"),
  sample_size = c(5, 30, 5, 30),
  theoretical_mean = c(50, 50, 2.5, 2.5),
  theoretical_sd_of_mean = c(3 / sqrt(5), 3 / sqrt(30), 2.5 / sqrt(5), 2.5 / sqrt(30)),
  observed_mean = vapply(list(normal_n5, normal_n30, exponential_n5, exponential_n30), mean, numeric(1)),
  observed_sd = vapply(list(normal_n5, normal_n30, exponential_n5, exponential_n30), sd, numeric(1))
)
print(summary_table, row.names = FALSE)
stopifnot(length(normal_n5) == 1000, length(normal_n30) == 1000,
          length(exponential_n5) == 1000, length(exponential_n30) == 1000)
