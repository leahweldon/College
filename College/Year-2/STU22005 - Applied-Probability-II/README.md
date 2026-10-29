
# STU22005 – Applied Probability II

Coursework completed for **STU22005 – Applied Probability II** during Year 2 of Computer Science at **Trinity College Dublin**.

## Overview

This module developed an understanding of statistical inference and probability distributions, building on the foundations established in Applied Probability I. The coursework explored sampling distributions, statistical estimation, the Central Limit Theorem and confidence intervals, with practical exercises applying these concepts through computational analysis and simulation in R.

The laboratory work investigates how samples drawn from different probability distributions behave, how sample statistics vary across repeated experiments, and how confidence intervals can be used to quantify uncertainty when estimating population parameters.

The repository contains three R laboratory exercises, including the datasets used in Lab 1 and accompanying written solutions for Labs 2 and 3. The exercises progress from descriptive statistical analysis to Monte Carlo investigations of sampling distributions and confidence interval coverage.

## Topics Covered

- Probability theory and statistical inference
- Discrete and continuous random variables
- Probability distributions and their statistical properties
- Normal and exponential distributions
- Population parameters and sample statistics
- Descriptive statistics, including means, variances and standard deviations
- Random sampling and simulation using R
- Sampling distributions of the sample mean
- Expected values and variance of sample estimators
- The Central Limit Theorem and its applications
- Effects of sample size on sampling variability
- Histograms and graphical analysis of simulated distributions
- Statistical estimation and uncertainty quantification
- Confidence intervals for population means
- Student's t-distribution and confidence interval construction
- Confidence levels, coverage probabilities and interpretation
- Monte Carlo simulation and repeated sampling experiments
- Empirical verification of theoretical statistical properties

## Technology

- **Language:** R
- **Development Environment:** R and RStudio
- **Data Formats:** CSV
- **Visualisation:** Base R graphics and histograms
- **Statistical Methods:** Descriptive statistics, random sampling, sampling distributions, confidence intervals and Monte Carlo simulation
- **Techniques:** Reproducible random-number generation, statistical estimation, numerical experimentation and graphical interpretation

## Repository Contents

### Laboratory Exercises

The laboratory exercises investigate fundamental statistical concepts using R, combining mathematical reasoning with numerical analysis and computational simulation.

| Lab | Source and supporting files | Focus |
|---|---|---|
| **1 – Statistical Analysis in R** | [`Lab-01.R`](Labs/Lab-01/Lab-01.R) · [`Lab1a.csv`](Labs/Lab-01/Lab1a.csv) · [`Lab1b.csv`](Labs/Lab-01/Lab1b.csv) | Data exploration, descriptive statistical calculations and analysis of supplied datasets using R |
| **2 – Sampling Distributions** | [`Lab-02.R`](Labs/Lab-02/Lab-02.R) · [`Lab-02-Solutions.md`](Labs/Lab-02/Lab-02-Solutions.md) | Simulating samples from normal and exponential distributions, investigating sample means and comparing sampling distributions across different sample sizes |
| **3 – Confidence Intervals** | [`Lab-03.R`](Labs/Lab-03/Lab-03.R) · [`Lab-03-Solutions.md`](Labs/Lab-03/Lab-03-Solutions.md) | Constructing confidence intervals, comparing manual calculations with R functions and evaluating empirical coverage through repeated simulation |

### Lab 1 – Statistical Analysis in R

Lab 1 introduces practical statistical analysis using R and two supplied CSV datasets.

The exercise focuses on importing and examining structured data, applying statistical functions and interpreting numerical results.

Key concepts and operations include:

- Loading CSV datasets into R.
- Inspecting the structure and contents of data frames.
- Accessing variables and observations within datasets.
- Applying descriptive statistical functions.
- Investigating numerical characteristics of sample data.
- Using R as a computational environment for statistical analysis.

The laboratory provides the foundation for the simulation-based exercises in subsequent labs.

**Files:**

- [`Lab-01.R`](Labs/Lab-01/Lab-01.R) — R script containing the laboratory analysis.
- [`Lab1a.csv`](Labs/Lab-01/Lab1a.csv) — First supplied dataset.
- [`Lab1b.csv`](Labs/Lab-01/Lab1b.csv) — Second supplied dataset.

### Lab 2 – Sampling Distributions

Lab 2 investigates the statistical properties of sample means through repeated random sampling from different probability distributions.

The exercise uses R to generate samples from normal and exponential distributions and examines how the sampling distribution changes with sample size.

The simulations consider samples of sizes **5 and 30**, allowing the behaviour of smaller and larger samples to be compared.

Key investigations include:

- Generating independent random samples from normal distributions.
- Simulating observations from exponential distributions.
- Calculating sample means across repeated experiments.
- Comparing empirical sampling distributions with theoretical expectations.
- Investigating the relationship between sample size and sampling variability.
- Examining the influence of the underlying population distribution.
- Visualising simulation results using histograms.
- Interpreting the Central Limit Theorem through computational experiments.

For independent, identically distributed observations with finite variance, the sample mean has expected value and variance:

\[
E(\bar{X}) = \mu
\]

\[
\operatorname{Var}(\bar{X}) = \frac{\sigma^2}{n}
\]

These relationships explain why increasing the sample size reduces the variance of the sample mean.

The laboratory demonstrates how repeated sampling can be used to investigate theoretical statistical properties and compare the sampling behaviour of symmetric and skewed distributions.

**Files:**

- [`Lab-02.R`](Labs/Lab-02/Lab-02.R) — R implementation of the sampling distribution simulations and visualisations.
- [`Lab-02-Solutions.md`](Labs/Lab-02/Lab-02-Solutions.md) — Written solutions, mathematical explanations and interpretations of the experimental results.

### Lab 3 – Confidence Intervals

Lab 3 explores statistical estimation through the construction and evaluation of confidence intervals for population means.

The exercise combines analytical calculations with computational methods, including R's built-in `t.test()` function.

A central objective is to investigate how frequently confidence intervals constructed from repeated random samples contain the true population mean.

Key investigations include:

- Constructing confidence intervals for population means.
- Calculating confidence interval bounds manually.
- Using Student's t-distribution when estimating a mean with unknown population variance.
- Comparing manual confidence interval calculations with `t.test()`.
- Interpreting confidence levels and interval widths.
- Investigating the effect of repeated sampling on interval estimates.
- Estimating empirical confidence interval coverage using Monte Carlo simulation.
- Comparing simulated coverage probabilities with nominal confidence levels.

For a sample of size \(n\), a two-sided t-based confidence interval for a population mean is given by:

\[
\bar{x} \pm t_{1-\alpha/2,\;n-1}\frac{s}{\sqrt{n}}
\]

where:

- \(\bar{x}\) is the sample mean.
- \(s\) is the sample standard deviation.
- \(n\) is the sample size.
- \(t_{1-\alpha/2,\;n-1}\) is the appropriate Student's t-distribution quantile.
- \(1-\alpha\) is the nominal confidence level.

The simulation investigates confidence interval coverage using **1,000, 10,000, 100,000 and 1,000,000 repeated samples**.

By evaluating whether each generated interval contains the known population mean, the experiment estimates the long-run coverage probability of the confidence interval procedure.

The exercise illustrates the frequentist interpretation of confidence intervals: the nominal confidence level describes the long-run success rate of the interval construction method under its assumptions, rather than the probability that a fixed population parameter lies within a particular observed interval.

**Files:**

- [`Lab-03.R`](Labs/Lab-03/Lab-03.R) — R implementation of confidence interval calculations and simulation-based coverage experiments.
- [`Lab-03-Solutions.md`](Labs/Lab-03/Lab-03-Solutions.md) — Written mathematical solutions and explanations of confidence interval behaviour.

## Running the Laboratory Exercises

The scripts use base R and do not require additional R package dependencies.

Install R and run the scripts from their corresponding laboratory directories.

### Lab 1

```bash
cd Labs/Lab-01
Rscript Lab-01.R
```

The accompanying CSV datasets should remain in the same directory as the script.

### Lab 2

```bash
cd Labs/Lab-02
Rscript Lab-02.R
```

The script generates simulated samples, calculates summary statistics and produces graphical comparisons of sampling distributions.

### Lab 3

```bash
cd Labs/Lab-03
Rscript Lab-03.R
```

The script performs confidence interval calculations and repeated-sampling experiments.

The largest coverage experiment involves one million simulated samples and may require additional execution time depending on the machine.

## Academic Context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** STU22005 – Applied Probability II  
**Academic Year:** 2022–2023  
**Year:** 2  
**Semester:** 2

## Archive Note

The numerical experiments use random sampling and simulation to illustrate statistical concepts. Their conclusions depend on the assumptions of the underlying probability models, and simulation-based estimates are subject to sampling variability.

---

> This repository is maintained as a personal academic archive. The coursework reflects the concepts studied and computational methods explored during the module.
