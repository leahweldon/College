# Week 03 - Polynomial Regression and Regularisation

**CSU44061 - Machine Learning · Trinity College Dublin · 2024–2025**

This assignment investigates how polynomial feature expansion and regularisation affect regression models. Using a dataset with two input features and a continuous target, it compares **Lasso (L1)** and **Ridge (L2)** regression, examines their fitted surfaces and coefficients, and uses **five-fold cross-validation** to evaluate the regularisation parameter.

The folder contains the Python implementation, the original assignment-specific dataset, the submitted report and the teaching-staff questions. The source is organised as one script with seven labelled experiment sections rather than separate files for each question. The report contains the explanatory answers, figures, numerical discussion and a code appendix.

## Assignment guide

The assignment has two parts: modelling with polynomial features, followed by cross-validation for model selection.

| Question | Focus | Evidence |
|---|---|---|
| **(i)(a)** | Visualise the data as a three-dimensional scatter plot and assess its shape | [Code, lines 1–22](week3_assignment.py#L1-L22) · [Report](Week-03-Report.pdf) |
| **(i)(b)** | Generate polynomial features up to degree five; fit Lasso over a range of penalty parameters and interpret coefficients | [Code, lines 23–56](week3_assignment.py#L23-L56) · [Report](Week-03-Report.pdf) |
| **(i)(c)** | Predict on a feature grid and compare Lasso regression surfaces | [Code, lines 57–114](week3_assignment.py#L57-L114) · [Report](Week-03-Report.pdf) |
| **(i)(d)** | Explain underfitting and overfitting, using the fitted models and training RMSE | [Code, lines 115–157](week3_assignment.py#L115-L157) · [Report](Week-03-Report.pdf) |
| **(i)(e)** | Repeat the modelling and surface plots with Ridge; compare L1 and L2 regularisation | [Code, lines 158–218](week3_assignment.py#L158-L218) · [Report](Week-03-Report.pdf) |
| **(ii)(a)** | Calculate five-fold cross-validation error for Lasso across values of `C` | [Code, lines 219–266](week3_assignment.py#L219-L266) |
| **(ii)(b)** | Interpret the validation results and recommend a value of `C` | [Report](Week-03-Report.pdf) |
| **(ii)(c)** | Perform the corresponding five-fold cross-validation study for Ridge | [Code, lines 267–312](week3_assignment.py#L267-L312) · [Report](Week-03-Report.pdf) |

[**Read the assignment questions**](Week-03-Questions.pdf) · [**Read the submitted report**](Week-03-Report.pdf) · [**View the source**](week3_assignment.py)

## Dataset and model construction

The retained CSV contains **199 observations** with two numerical predictors and a real-valued target. Its first line is the assignment-specific dataset identifier; the script skips this line when loading the values. The observed point cloud is curved rather than planar, motivating nonlinear feature expansion.

![Three-dimensional scatter plot of the Week 3 regression dataset](../../assets/week03-regression-data.png)

*Retained Week 3 visual in the module-level `assets/` directory; additional figures appear in the report.*

The implementation uses scikit-learn's `PolynomialFeatures(degree=5)` to generate every polynomial term in two variables up to total degree five. This gives **21 columns including the constant term**. The regression estimators fit their own intercept; the feature generator's constant column is therefore redundant for the fitted linear score.

The resulting models take the form

$$
\hat y = \beta_0 + \sum_{1 \leq i+j \leq 5} \beta_{ij} x_1^i x_2^j.
$$

The code uses the course's parameterisation $C$, converted to the scikit-learn regularisation coefficient

$$
\alpha = \frac{1}{2C}.
$$

A **smaller $C$ means stronger regularisation**. Lasso uses an L1 penalty, which can set feature coefficients exactly to zero; Ridge uses an L2 penalty, which generally shrinks coefficients without imposing the same sparsity. Both methods still fit linear coefficients in the transformed feature space, while their predictions form curved surfaces in the original two-dimensional feature space.

## Experiments and results

### Model behaviour

For Lasso, the script evaluates $C \in \{0.1, 1, 10, 100, 1000\}$. With the two strongest penalties ($C=0.1$ and $C=1$), all nonconstant coefficients are zero and the model predicts the target mean. At $C=10$, a small set of polynomial terms becomes active. More terms enter the fitted model at $C=100$ and $C=1000$.

The original regression-surface plots focus on $C=10$, $100$ and $1000$. The companion Ridge experiment uses the same three values, illustrating how L2 shrinkage produces denser coefficient vectors. The report discusses the implications for model flexibility, underfitting and overfitting.

The script also calculates **training RMSE** for three Lasso fits. Because these errors are measured on the fitted observations, they describe training fit rather than an independent estimate of predictive performance.

### Five-fold cross-validation

The source uses `KFold(n_splits=5, shuffle=True, random_state=42)` and evaluates held-out mean squared error (MSE) for each value of $C$. The following numbers were recomputed by executing the retained modelling procedure on the included CSV; the `±` values are **standard deviations across the five fold errors**, not confidence intervals.

| $C$ | Lasso mean MSE ± fold SD | Ridge mean MSE ± fold SD |
|---:|---:|---:|
| 0.1 | 0.7364 ± 0.1725 | 0.0748 ± 0.0216 |
| 1 | 0.7364 ± 0.1725 | **0.0566 ± 0.0169** |
| 10 | 0.0906 ± 0.0260 | 0.0570 ± 0.0137 |
| 100 | **0.0532 ± 0.0140** | 0.0581 ± 0.0141 |
| 1000 | 0.0557 ± 0.0137 | 0.0583 ± 0.0142 |

Within this **discrete tested grid**, the lowest reproduced mean validation MSE is obtained at **$C=100$ for Lasso** and **$C=1$ for Ridge**. These are comparative cross-validation measurements, not results on a separate final test set; they do not establish a globally optimal hyperparameter.

## Repository files

| File | Description |
|---|---|
| [`week3_assignment.py`](week3_assignment.py) | Consolidated Lasso/Ridge modelling, visualisation, RMSE and cross-validation code |
| [`week3.csv`](week3.csv) | Original assignment-specific dataset, including its course-generated identifier header |
| [`Week-03-Report.pdf`](Week-03-Report.pdf) | Submitted 18-page report, including code appendix, with its first-page personal identification removed |
| [`Week-03-Questions.pdf`](Week-03-Questions.pdf) | Original two-page, teaching-staff-authored assignment questions; not student work |

## Run the coursework

From the **Machine Learning module root**, create an environment and install the shared module dependencies:

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt

cd Assignments/Week-03-Regularised-Regression
python week3_assignment.py
```

For this assignment alone, the imports require **NumPy, Matplotlib and scikit-learn**. The module's shared requirements file also supports other coursework. Run the script from its own folder because it loads `week3.csv` via a relative path. Plots open sequentially in an interactive Matplotlib environment; close each figure to continue. The script does not accept command-line arguments or require checkpoints or network access.

The complete script was executed successfully for this archive using **Python 3.13, NumPy 2.3.5, Matplotlib 3.10.8 and scikit-learn 1.8.0**. Dependencies in the module requirements file are not pinned, so numerical details and plotting behaviour can vary with software versions.

## Academic provenance and preservation

This folder preserves work completed for **CSU44061 - Machine Learning**, Year 4 Computer Science, Trinity College Dublin, during **2024–2025**. It separates original assessed material from teaching resources and retrospective documentation:

- **Implementation:** The original Python source is retained.
- **Dataset:** The original course-issued, assignment-specific CSV is included without modification. It is not represented as a dataset independently collected or created.
- **Report:** The 18-page submission is retained, including its original interpretation and source-code appendix. Only the personal-identification header on the first page has been redacted.
- **Questions:** The included brief is teaching-staff material, not student-authored content.

The report is a historical assessment document rather than an independently peer-reviewed analysis, and the cross-validation results are not evidence of final test-set performance. Unrelated lecture notes, and operating-system metadata are intentionally excluded.
