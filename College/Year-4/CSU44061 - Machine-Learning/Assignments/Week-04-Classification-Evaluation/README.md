<sub>[← CSU44061 · Machine Learning](../../README.md) · [Year 4](../../../README.md)</sub>

# Week 04 · Classification model selection and evaluation

**CSU44061 · Machine Learning · Trinity College Dublin · Year 4 · 2024–25**  
**Python · scikit-learn · NumPy · pandas · Matplotlib**

This assignment investigates the full classification workflow on **two distinct binary-labelled datasets**: constructing polynomial features, selecting model hyperparameters through cross-validation, fitting **L2-regularised logistic regression** and **k-nearest neighbours (kNN)**, and assessing their predictions against simple baselines with confusion matrices and ROC curves.

The contrasting datasets are central to the exercise. On the first dataset, sophisticated classifiers provide limited discrimination beyond the majority-class baseline; on the second, polynomial logistic regression and kNN both separate the classes much more effectively. The results illustrate why model selection must be paired with careful evaluation, rather than judged from fitted decision boundaries alone.

## Coursework and question guide

The [assignment questions](Week-04-Questions.pdf), my [report](Week-04-Report.pdf) and my [Python script](week4_assignment.py) are all included. Parts **(i)** and **(ii)** repeat five questions for the first and second datasets respectively. The script runs the experiments in question order, and the report has the written comparisons.

| Question | Task | Implementation / discussion |
|---|---|---|
| **(i)(a)** | Polynomial features, L2 logistic regression, five-fold CV over degree and `C`; decision boundaries | [Dataset 1 logistic regression](week4_assignment.py#L1-L145) · [Report](Week-04-Report.pdf) |
| **(i)(b)** | kNN with cross-validation over the neighbour count `k` | [Dataset 1 kNN](week4_assignment.py#L146-L227) · [Report](Week-04-Report.pdf) |
| **(i)(c)** | Confusion matrices against majority-class and random baselines | [Dataset 1 confusion matrices](week4_assignment.py#L228-L286) · [Report](Week-04-Report.pdf) |
| **(i)(d)** | ROC curves and baseline operating points | [Dataset 1 ROC analysis](week4_assignment.py#L287-L364) · [Report](Week-04-Report.pdf) |
| **(i)(e)** | Compare classifiers and recommend an approach | [Report — Dataset 1 evaluation](Week-04-Report.pdf) |
| **(ii)(a)** | Repeat polynomial logistic-regression model selection on Dataset 2 | [Dataset 2 logistic regression](week4_assignment.py#L365-L489) · [Report](Week-04-Report.pdf) |
| **(ii)(b)** | Repeat kNN neighbour selection | [Dataset 2 kNN](week4_assignment.py#L490-L533) · [Report](Week-04-Report.pdf) |
| **(ii)(c)** | Compare Dataset 2 confusion matrices with baselines | [Dataset 2 confusion matrices](week4_assignment.py#L534-L595) · [Report](Week-04-Report.pdf) |
| **(ii)(d)** | Evaluate Dataset 2 ROC curves and baseline points | [Dataset 2 ROC analysis](week4_assignment.py#L596-L669) · [Report](Week-04-Report.pdf) |
| **(ii)(e)** | Interpret relative performance on Dataset 2 | [Report — Dataset 2 evaluation](Week-04-Report.pdf) |

[`week4.csv`](week4.csv) holds both course datasets, each starting with its identifier line. The script splits it into [`dataset1.csv`](dataset1.csv) and [`dataset2.csv`](dataset2.csv); both are included too.

## Method and model selection

### Polynomial logistic regression

A polynomial feature transformation expands the two original inputs into interactions and powers up to a selected degree. The classifier remains linear in the transformed feature space, allowing curved decision boundaries in the original plane. The experiments use an **L2 penalty** with inverse regularisation strength `C`:

- Polynomial degrees **1–5**.
- `C` values **0.001, 0.01, 0.1, 1, 10, 100 and 1000**.
- **Five-fold accuracy-based cross-validation** over the 35 parameter combinations.
- A scikit-learn pipeline of `PolynomialFeatures`, `StandardScaler` and `LogisticRegression` for the cross-validation search.

The script subsequently fits separate models for decision-boundary plots and confusion-matrix/ROC evaluation. These don't all use the same preprocessing, so their outputs come from separately fitted models.

### k-nearest neighbours

kNN classifies a point using the labels of nearby training observations. The experiments examine **k = 1–20** using five-fold cross-validation and plot the mean accuracy with fold-to-fold variation. Unlike a linear decision rule, kNN can represent nonlinear boundaries without explicit polynomial expansion. Because it is distance-based, feature scaling matters.

### Performance evaluation

For each dataset, the script constructs a **70/30 train/evaluation partition** with `random_state=42`. It compares logistic regression and kNN with majority-class and uniformly random baselines using confusion matrices and ROC curves. The comparison reports **classification accuracy** and **area under the ROC curve (ROC AUC)**, which capture different aspects of predictive performance.

## Results

These figures are from rerunning the script on the included datasets with scikit-learn 1.8.0.

### Five-fold cross-validation

| Dataset | Classifier | Best searched settings | Mean CV accuracy |
|---|---|---|---:|
| **1** (536 rows) | Polynomial logistic regression | Degree **1**, `C = 0.001` | **67.2%** |
| **1** | kNN | **k = 17** | **64.4%** |
| **2** (1,729 rows) | Polynomial logistic regression | Degree **5**, `C = 1` | **96.6%** |
| **2** | kNN | **k = 19** | **96.4%** |

These are cross-validation accuracies on the complete corresponding datasets.
### The script's 30% evaluation partition

| Dataset | Classifier | Partition accuracy | ROC AUC |
|---|---|---:|---:|
| **1** | Logistic regression | **67.7%** | **0.479** |
| **1** | kNN (`k = 17`) | **63.4%** | **0.533** |
| **1** | Majority-class baseline | **67.7%** | **0.500** |
| **2** | Logistic regression | **97.5%** | **0.998** |
| **2** | kNN (`k = 17`) | **97.3%** | **0.997** |
| **2** | Majority-class baseline | **66.3%** | **0.500** |

The first dataset's logistic regression predicts the majority class for every observation in this evaluation partition, matching the majority-class baseline's accuracy. The ROC AUC values are therefore more informative than accuracy alone. Dataset 2 exhibits much stronger separation, although its ROC AUC values are **close to, not exactly, 1**.

| Dataset 1 ROC | Dataset 2 ROC |
|:---:|:---:|
| ![Dataset 1 ROC comparisons](../../assets/week04-roc-dataset1.png) | ![Dataset 2 ROC comparisons](../../assets/week04-roc-dataset2.png) |

*ROC curves from the submitted report. The tables above are from the rerun.*

## Files

| File | Contents |
|---|---|
| [`week4_assignment.py`](week4_assignment.py) | My experiments for both datasets |
| [`week4.csv`](week4.csv) | Both course datasets in one file, with their identifier lines |
| [`dataset1.csv`](dataset1.csv) | Dataset 1, split out by the script: 536 labelled observations |
| [`dataset2.csv`](dataset2.csv) | Dataset 2, split out by the script: 1,729 labelled observations |
| [`Week-04-Report.pdf`](Week-04-Report.pdf) | My 26-page report with explanations, plots and code appendix; my details removed from the first page |
| [`Week-04-Questions.pdf`](Week-04-Questions.pdf) | The two-page assignment questions, written by the teaching staff |

## Running the coursework

From the module root (`CSU44061 - Machine-Learning/`), install dependencies in a virtual environment:

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
```

Then run the assignment from its directory:

```bash
cd Assignments/Week-04-Classification-Evaluation
python week4_assignment.py
```

The script executes the two datasets' experiments sequentially, printing selected hyperparameters and confusion matrices and opening Matplotlib plots. **Close each plot window to continue.** The first section regenerates `dataset1.csv` and `dataset2.csv` from `week4.csv`; the pre-generated files are provided as a convenience.

Newer versions of scikit-learn may show a deprecation warning for the `penalty='l2'` argument.

---

<sub>[← Back to Machine Learning](../../README.md) · [Year 4](../../../README.md)</sub>
