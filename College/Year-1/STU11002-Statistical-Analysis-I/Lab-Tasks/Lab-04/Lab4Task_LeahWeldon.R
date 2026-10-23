set.seed(11002)
VectorOne <- rnorm(100, mean = 6, sd = 4)
VectorTwo <- rnorm(80, mean = 7, sd = 2)

# Two-sided independent two-sample pooled-variance t-test: H0 mu1 = mu2.
n1 <- length(VectorOne); n2 <- length(VectorTwo)
pooled_variance <- ((n1 - 1) * var(VectorOne) + (n2 - 1) * var(VectorTwo)) / (n1 + n2 - 2)
t_stat <- (mean(VectorOne) - mean(VectorTwo)) / sqrt(pooled_variance * (1/n1 + 1/n2))
df <- n1 + n2 - 2
p_manual <- 2 * pt(abs(t_stat), df = df, lower.tail = FALSE)
print(c(t_statistic = t_stat, degrees_freedom = df, p_value = p_manual))
result <- t.test(VectorOne, VectorTwo, var.equal = TRUE)
print(result)
cat(if (result$p.value < 0.01) "Reject H0 at alpha = 0.01\n" else "Fail to reject H0 at alpha = 0.01\n")

# The survey.csv dataset is required for Part B.
# Place survey.csv in this folder before running Part B.
if (file.exists("survey.csv")) {
  survey <- read.csv("survey.csv")
  if (!all(c("Smoke", "Exer") %in% names(survey))) stop("survey.csv needs Smoke and Exer columns")
  tab <- table(survey$Smoke, survey$Exer)
  print(tab)
  chi <- suppressWarnings(chisq.test(tab))
  print(chi)
  print(chi$expected)
  cat(if (chi$p.value < 0.05) "Reject independence at alpha = 0.05\n" else "Fail to reject independence at alpha = 0.05\n")
  # Small expected cell frequencies can invalidate the asymptotic chi-square approximation.
  # If appropriate for the observed table, compare with fisher.test(tab).
} else {
  message("Part B requires survey.csv in the current working directory.")
}
