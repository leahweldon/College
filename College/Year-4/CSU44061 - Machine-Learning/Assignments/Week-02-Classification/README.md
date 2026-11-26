<sub>[← CSU44061 · Machine Learning](../../README.md) · [Year 4](../../../README.md)</sub>

# Week 02 · Logistic regression, linear SVMs and feature engineering

**CSU44061 · Machine Learning · Trinity College Dublin · Year 4 · 2024–25**  
**Python · scikit-learn · NumPy · pandas · Matplotlib**

This assignment investigates binary classification using **logistic regression** and **linear support vector machines (SVMs)**. It compares linear decision boundaries, studies the effect of the SVM penalty parameter, and introduces squared features to model a nonlinear class boundary.

The folder has my Python script, the assignment dataset and my submitted report. The script is divided into labelled sections, one per question, and the table below links each question to the code and the report.

## Assignment brief and question mapping

The coursework is organised into three parts: **(a) logistic regression**, **(b) linear support vector machines**, and **(c) feature expansion**. The table paraphrases the assigned questions and links to the corresponding implementation or written discussion. The three-page [assignment questions](Week-02-Questions.pdf) and my [report](Week-02-Report.pdf) are both included.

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

Running the script on the dataset gives these fitted parameters (rounded to three decimal places):

| Parameter | Value |
|---|---:|
| Intercept $\theta_0$ | −1.767 |
| Feature $x_1$ | 0.029 |
| Feature $x_2$ | 5.157 |

The substantially larger positive coefficient on $x_2$ means that the second feature has a stronger influence on the model's linear score at the dataset's original feature scale. The boundary does not reproduce the dataset's curved class separation.

![Original logistic-regression predictions and linear decision boundary](../../assets/week02-logistic-boundary.png)

*Logistic-regression predictions and decision boundary. The report has the full set of figures.*

### 2. Linear SVM and the penalty parameter

The assignment fits three `LinearSVC` classifiers with **$C=0.001$**, **$C=1$** and **$C=100$**. Each model uses a linear decision function; changing $C$ changes the trade-off between regularisation and the penalty for classification errors.

On this dataset, increasing $C$ from 0.001 to 1 noticeably changes the fitted coefficients. The results for $C=1$ and $C=100$ are much closer. Despite these parameter differences, all three models are restricted to straight-line boundaries in the original feature space.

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

The script also completes the optional boundary-plotting task by solving the resulting quadratic equation for $x_2$, plotting real-valued branches where the discriminant is nonnegative.

## Results

These results are from rerunning the script on its dataset in 2026. **All accuracies are in-sample:** each classifier was evaluated on the observations used to train it.

| Classifier | Correct / 999 | Training accuracy |
|---|---:|---:|
| Majority-class baseline (always predict −1) | 657 | 65.8% |
| Logistic regression — original features | 867 | 86.8% |
| Linear SVM — $C=0.001$ | 863 | 86.4% |
| Linear SVM — $C=1$ | 869 | 87.0% |
| Linear SVM — $C=100$ | 869 | 87.0% |
| **Logistic regression — squared-feature expansion** | **970** | **97.1%** |

On these training observations, the model using squared features correctly classifies 103 more examples than the original-feature logistic regression model. This shows how much feature engineering helps when the class boundary is curved; since these are training accuracies, a held-out test set would be needed to measure generalisation.

## Files

| File | Purpose |
|---|---|
| [`Week-02-Questions.pdf`](Week-02-Questions.pdf) | The three-page assignment questions, written by the teaching staff |
| [`week2_assignment.py`](week2_assignment.py) | My Python script, covering the nine coded questions |
| [`week2_dataset.csv`](week2_dataset.csv) | The two-feature dataset with binary labels, provided by the course |
| [`Week-02-Report.pdf`](Week-02-Report.pdf) | My 19-page report with discussion, plots and code appendix; my details removed from the first page |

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

---

<sub>[← Back to Machine Learning](../../README.md) · [Year 4](../../../README.md)</sub>
