# Week 02 - Logistic Regression, Linear SVMs and Feature Engineering

**CSU44061 - Machine Learning · Trinity College Dublin · 2024–2025**

This assignment investigates binary classification using **logistic regression** and **linear support vector machines (SVMs)**. It compares linear decision boundaries, studies the effect of the SVM penalty parameter, and introduces squared features to model a nonlinear class boundary.

This folder brings together the original Python implementation, the assignment dataset and the submitted report. The source is a single script with clearly labelled question sections; the report contains the written analysis, figures and code appendix. The navigation below connects the questions to both files.

## Assignment brief and question mapping

The coursework is organised into three parts: **(a) logistic regression**, **(b) linear support vector machines**, and **(c) feature expansion**. The table paraphrases the assigned questions and links to the corresponding implementation or written discussion. The original three-page [course-provided questions PDF](Week-02-Questions.pdf) is retained separately from the [submitted report](Week-02-Report.pdf) for archival context.

| Question | Task | Where to look |
|---|---|---|
| **(a)(i)** | Visualise labelled observations using the two original features | [Python, lines 1–38](week2_assignment.py#L1-L38) |
| **(a)(ii)** | Fit logistic regression and interpret its coefficients | [Python, lines 39–60](week2_assignment.py#L39-L60) · [Report](Week-02-Report.pdf) |
| **(a)(iii)** | Compare fitted predictions with labels and derive the linear boundary | [Python, lines 61–111](week2_assignment.py#L61-L111) · [Report](Week-02-Report.pdf) |
| **(a)(iv)** | Discuss agreement between the original data and predictions | [Report](Week-02-Report.pdf) |
| **(b)(i)** | Train `LinearSVC` models with different values of $C$ | [Python, lines 112–138](week2_assignment.py#L112-L138) |
| **(b)(ii)** | Plot the SVM predictions and decision boundaries | [Python, lines 139–187](week2_assignment.py#L139-L187) |
| **(b)(iii)** | Explain the effects of varying $C$ on model parameters and predictions | [Report](Week-02-Report.pdf) |
| **(b)(iv)** | Compare linear SVMs with logistic regression | [Report](Week-02-Report.pdf) |
| **(c)(i)** | Add both squared features and retrain logistic regression | [Python, lines 188–217](week2_assignment.py#L188-L217) |
| **(c)(ii)** | Plot and compare predictions of the expanded-feature model | [Python, lines 218–257](week2_assignment.py#L218-L257) · [Report](Week-02-Report.pdf) |
| **(c)(iii)** | Evaluate against a majority-class prediction baseline | [Python, lines 258–311](week2_assignment.py#L258-L311) · [Report](Week-02-Report.pdf) |
| **(c)(iv), bonus** | Derive and plot the nonlinear boundary in the original feature space | [Python, lines 312–393](week2_assignment.py#L312-L393) |

The dataset contains **999 observations**, each with numerical features $x_1$, $x_2$ and a label in $\{-1,+1\}$. The observed class pattern has a curved separation, making this a useful test of how a feature transformation changes a linear classifier’s expressiveness.

## Model implementation

### 1. Logistic regression on the original features

A scikit-learn `LogisticRegression` classifier uses the linear score

$$
z = \theta_0 + \theta_1 x_1 + \theta_2 x_2
$$

and the logistic function to estimate the probability of the positive class. Its decision boundary is the line $z=0$.

Training the retained code on the retained dataset yields these fitted parameters (rounded to three decimal places):

| Parameter | Value |
|---|---:|
| Intercept $\theta_0$ | −1.767 |
| Feature $x_1$ | 0.029 |
| Feature $x_2$ | 5.157 |

The substantially larger positive coefficient on $x_2$ means that the second feature has a stronger influence on the model's linear score at the dataset's original feature scale. The boundary does not reproduce the dataset's curved class separation.

![Original logistic-regression predictions and linear decision boundary](../../assets/week02-logistic-boundary.png)

*Logistic-regression classification plot retained in the module's `assets/` directory. The complete original set of figures appears in the report.*

### 2. Linear SVM and the penalty parameter

The assignment fits three `LinearSVC` classifiers with **$C=0.001$**, **$C=1$** and **$C=100$**. Each model uses a linear decision function; changing $C$ changes the trade-off between regularisation and the penalty for classification errors.

On the retained dataset, increasing $C$ from 0.001 to 1 noticeably changes the fitted coefficients. The results for $C=1$ and $C=100$ are much closer. Despite these parameter differences, all three models are restricted to straight-line boundaries in the original feature space.

The report contains the fitted parameters, prediction plots and discussion of their relationship to logistic regression.

### 3. Nonlinear feature expansion

Two additional features are constructed from the squares of the original inputs:

$$
\phi(x_1,x_2) = [x_1,\;x_2,\;x_1^2,\;x_2^2].
$$

Logistic regression remains linear in these *four transformed features*, but the resulting decision boundary is quadratic in the original two-dimensional plane:

$$
\theta_0 + \theta_1 x_1 + \theta_2 x_2 + \theta_3 x_1^2 + \theta_4 x_2^2 = 0.
$$

The original implementation also completes the optional boundary-plotting task by solving the resulting quadratic equation for $x_2$, plotting real-valued branches where the discriminant is nonnegative.

## Results

The table reports results from a fresh execution of the retained source on its corresponding dataset. **All accuracies are in-sample:** each classifier was evaluated on the observations used to train it.

| Classifier | Correct / 999 | Training accuracy |
|---|---:|---:|
| Majority-class baseline (always predict −1) | 657 | 65.8% |
| Logistic regression — original features | 867 | 86.8% |
| Linear SVM — $C=0.001$ | 863 | 86.4% |
| Linear SVM — $C=1$ | 869 | 87.0% |
| Linear SVM — $C=100$ | 869 | 87.0% |
| **Logistic regression — squared-feature expansion** | **970** | **97.1%** |

On these training observations, the model using squared features correctly classifies 103 more examples than the original-feature logistic regression model. This illustrates the potential of feature engineering when the class boundary is nonlinear, but does **not** establish better generalisation to unseen data.

## Files

| File | Purpose |
|---|---|
| [`Week-02-Questions.pdf`](Week-02-Questions.pdf) | Original three-page teaching-staff assignment brief, included for task context; not student-authored |
| [`week2_assignment.py`](week2_assignment.py) | Original consolidated Python implementation, covering the nine coded question sections |
| [`week2_dataset.csv`](week2_dataset.csv) | Original two-feature dataset and binary labels used for the submission |
| [`Week-02-Report.pdf`](Week-02-Report.pdf) | Original assignment discussion, plots and appendix, with identifying information removed from the first-page header for public sharing |

## Running the assignment

From the **module root** (`CSU44061 - Machine-Learning/`), create a virtual environment and install the module dependencies:

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
```

Then run the Week 2 script from its own directory so the relative CSV path resolves correctly:

```bash
cd Assignments/Week-02-Classification
python week2_assignment.py
```

The program executes its sections **sequentially** and displays Matplotlib figures; close a figure window to continue. It accepts no command-line arguments and requires no saved model checkpoints. Package versions are not pinned, so small numerical differences are possible across environments.

The assignment itself uses **NumPy, pandas, Matplotlib and scikit-learn**. The module-level `requirements.txt` also lists dependencies for other assessments.

## Academic provenance and verification

This is an archive of coursework completed for **CSU44061 — Machine Learning** at Trinity College Dublin in **2024–2025**. It distinguishes the submitted work from supporting course materials and later documentation.

- **Python implementation:** The original consolidated source is preserved unchanged.
- **Input dataset:** The original assignment-specific dataset is preserved unchanged. It was supplied through the course and is not claimed as an independently created dataset.
- **Submitted report:** The 19-page report retains its technical discussion, figures and code appendix. The first-page student-identification block has been removed from this copy.
- **Assignment questions:** The separate PDF was authored by Trinity teaching staff and is included as reference material, not student-authored work.

Lecture notes, unrelated teaching resources, generated model files and additional course materials are not included.
