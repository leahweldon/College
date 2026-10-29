# STU22005 - Applied Probability II - Laboratory 3
# Confidence intervals and simulation coverage

observations <- c(13.1, 19.6, 21.3, 11.6, 15.4, 23.7, 18.6,
                  16.1, 19.3, 17.4, 21.5, 16.8, 14.9)
hist(observations, main = "Original observations", xlab = "Value")
print(t.test(observations))
print(t.test(observations, conf.level = 0.90))

CI <- function(x, alpha = 0.05, digits = NULL) {
  n <- length(x)
  stopifnot(n >= 2, alpha > 0, alpha < 1, all(is.finite(x)))
  estimate <- mean(x)
  margin <- qt(1 - alpha / 2, df = n - 1) * sd(x) / sqrt(n)
  limits <- c(lower = estimate - margin, upper = estimate + margin)
  if (!is.null(digits)) limits <- round(limits, digits)
  limits
}

print(CI(observations, alpha = 0.05, digits = 2))
print(CI(observations, alpha = 0.10, digits = 2))
stopifnot(isTRUE(all.equal(as.numeric(CI(observations)), as.numeric(t.test(observations)$conf.int),
                           tolerance = 1e-10)))

# Normal example: 1000 samples of size 15, mean 35, variance 9.
set.seed(2646537)
x_sim <- matrix(rnorm(1000 * 15, mean = 35, sd = 3),
                nrow = 1000, ncol = 15, byrow = TRUE)
print(head(x_sim))

coverage <- function(X, alpha, mu) {
  stopifnot(is.matrix(X), ncol(X) >= 2)
  means <- rowMeans(X)
  sds <- apply(X, 1, sd)
  margins <- qt(1 - alpha / 2, df = ncol(X) - 1) * sds / sqrt(ncol(X))
  mean(means - margins <= mu & mu <= means + margins)
}
print(coverage(x_sim, alpha = 0.05, mu = 35))

# Questions 1-3: intervals for the supplied observations.
question_data <- c(69, 74, 79, 81, 85, 86, 89, 90, 94, 97, 100, 105)
for (level in c(0.99, 0.90)) {
  cat(sprintf("\n%.0f%% confidence interval (t.test):\n", 100 * level))
  print(t.test(question_data, conf.level = level)$conf.int)
  cat("Manual interval:
")
  print(CI(question_data, alpha = 1 - level))
  stopifnot(isTRUE(all.equal(as.numeric(CI(question_data, alpha = 1 - level)),
                             as.numeric(t.test(question_data, conf.level = level)$conf.int),
                             tolerance = 1e-10)))
}

# Question 4: empirical coverage for N(50, variance 16), sample size 20.
# Streaming batches limit memory use for the 1,000,000-sample experiment.
coverage_simulation <- function(replicates, seed = 9498, sample_size = 20,
                                mu = 50, sigma = 4, alpha = 0.05,
                                batch_size = 10000) {
  set.seed(seed)
  covered <- 0L
  completed <- 0L
  critical <- qt(1 - alpha / 2, df = sample_size - 1)
  while (completed < replicates) {
    count <- min(batch_size, replicates - completed)
    samples <- matrix(rnorm(count * sample_size, mean = mu, sd = sigma),
                      nrow = count, ncol = sample_size, byrow = TRUE)
    means <- rowMeans(samples)
    variances <- (rowSums(samples * samples) - sample_size * means * means) /
      (sample_size - 1)
    standard_errors <- sqrt(pmax(variances, 0) / sample_size)
    covered <- covered + sum(abs(means - mu) <= critical * standard_errors)
    completed <- completed + count
  }
  covered / replicates
}

replicate_counts <- c(1000, 10000, 100000, 1000000)
coverage_results <- vapply(replicate_counts, coverage_simulation, numeric(1))
print(data.frame(replicates = replicate_counts, observed_coverage = coverage_results,
                 nominal_coverage = rep(0.95, length(replicate_counts))), row.names = FALSE)
stopifnot(all(coverage_results >= 0 & coverage_results <= 1))

# Question 5: explore a different mean and sample size.
additional_coverage <- coverage_simulation(10000, seed = 9498, sample_size = 40,
                                           mu = 75, sigma = 4)
cat("Additional scenario (mean 75, n = 40):", additional_coverage, "\n")
