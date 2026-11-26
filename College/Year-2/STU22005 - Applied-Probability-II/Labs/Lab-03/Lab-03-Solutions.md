<sub>[← STU22005 · Applied Probability II](../../README.md) · [Year 2](../../../README.md)</sub>

# Laboratory 3 · Confidence Intervals: Answers

The sample histogram supports a broadly unimodal, roughly symmetric description, though a sample of only 13 observations cannot establish normality. `t.test()` uses a Student t confidence interval because the population variance is unknown.

For the first 13 observations, the lab sheet reports a 95% interval of **(15.53576, 19.74116)** and a 90% interval of **(15.91844, 19.35849)**. The 90% interval is narrower because it uses a smaller critical value. The test printed by the default `t.test()` is H₀: μ = 0 against a two-sided alternative, which is not necessarily meaningful without a substantive research question.

For Questions 1–3, `Lab-03.R` computes 99% and 90% t intervals for the specified 12 observations both with `t.test()` and an independently written formula. The script asserts that the unrounded bounds agree numerically. The 99% interval is wider than the 90% interval.

For Question 4, independent normal samples of size 20 are drawn from N(50, 16), and a two-sided 95% t interval is evaluated for each sample. The script uses seed 9498 separately for each requested simulation length (1,000; 10,000; 100,000; and 1,000,000), allowing each run to be reproducible. As the number of repetitions increases, observed coverage generally stabilises near the theoretical 95% value; it need not approach 95% monotonically. Under the model assumptions, using a t critical value gives exact 95% theoretical coverage.

The optional fifth question explores another normal population mean and a larger sample size. Changing the mean does not change theoretical coverage under the correctly specified normal model. A larger sample size narrows the expected interval width.

---

<sub>[← Back to Applied Probability II](../../README.md) · [Year 2](../../../README.md)</sub>
