# Week 04 - Classification Model Selection and Evaluation

**CSU44061 - Machine Learning · Trinity College Dublin · Year 4 · 2024–2025**

This assignment investigates the full classification workflow on **two distinct binary-labelled datasets**: constructing polynomial features, selecting model hyperparameters through cross-validation, fitting **L2-regularised logistic regression** and **k-nearest neighbours (kNN)**, and assessing their predictions against simple baselines with confusion matrices and ROC curves.

The contrasting datasets are central to the exercise. On the first dataset, sophisticated classifiers provide limited discrimination beyond the majority-class baseline; on the second, polynomial logistic regression and kNN both separate the classes much more effectively. The results illustrate why model selection must be paired with careful evaluation, rather than judged from fitted decision boundaries alone.

## Coursework and question guide

The original [two-page assignment brief](Week-04-Questions.pdf), [submitted report](Week-04-Report.pdf) and [consolidated Python implementation](week4_assignment.py) are provided together. Parts **(i)** and **(ii)** repeat five questions for the first and second datasets respectively. The implementation preserves the original order of experiments, and the written comparisons appear in the report.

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

The retained combined CSV, [`week4.csv`](week4.csv), contains both course-issued datasets, separated by their original identifier headers. The script extracts them to [`dataset1.csv`](dataset1.csv) and [`dataset2.csv`](dataset2.csv). The split files are also retained for inspection and exactly match those generated from the combined source.

## Method and model selection

### Polynomial logistic regression

A polynomial feature transformation expands the two original inputs into interactions and powers up to a selected degree. The classifier remains linear in the transformed feature space, allowing curved decision boundaries in the original plane. The experiments use an **L2 penalty** with inverse regularisation strength `C`:

- Polynomial degrees **1–5**.
- `C` values **0.001, 0.01, 0.1, 1, 10, 100 and 1000**.
- **Five-fold accuracy-based cross-validation** over the 35 parameter combinations.
- A scikit-learn pipeline of `PolynomialFeatures`, `StandardScaler` and `LogisticRegression` for the cross-validation search.

The script subsequently fits separate models for decision-boundary plots and confusion-matrix/ROC evaluation. These blocks do not all use identical preprocessing, so their outputs should not be understood as measurements of one single fitted model.

### k-nearest neighbours

kNN classifies a point using the labels of nearby training observations. The experiments examine **k = 1–20** using five-fold cross-validation and plot the mean accuracy with fold-to-fold variation. Unlike a linear decision rule, kNN can represent nonlinear boundaries without explicit polynomial expansion. Because it is distance-based, feature scaling matters.

### Performance evaluation

For each dataset, the script constructs a **70/30 train/evaluation partition** with `random_state=42`. It compares logistic regression and kNN with majority-class and uniformly random baselines using confusion matrices and ROC curves. The comparison reports **classification accuracy** and **area under the ROC curve (ROC AUC)**, which capture different aspects of predictive performance.

## Reproduced results

The following figures were reproduced from the retained code and datasets using scikit-learn 1.8.0. They document the archived experiments, not a new independently designed benchmark.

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

*Figures retained from the original coursework report. The numerical tables above are from the reproduced source, not extracted from the images.*

## Files

| File | Contents |
|---|---|
| [`week4_assignment.py`](week4_assignment.py) | Consolidated original experiments for both datasets |
| [`week4.csv`](week4.csv) | Combined course-issued data with its original two dataset identifiers |
| [`dataset1.csv`](dataset1.csv) | Deterministically extracted Dataset 1, 536 labelled observations |
| [`dataset2.csv`](dataset2.csv) | Deterministically extracted Dataset 2, 1,729 labelled observations |
| [`Week-04-Report.pdf`](Week-04-Report.pdf) | 26-page original report with explanations, plots and code appendix; first-page identity header redacted |
| [`Week-04-Questions.pdf`](Week-04-Questions.pdf) | Original two-page instructor-authored assignment brief, retained for contextual reference |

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

With newer scikit-learn versions, the historical `penalty='l2'` argument may generate a deprecation warning.

## Academic context, preservation and attribution

This is a curated archive of coursework completed for **CSU44061 - Machine Learning** at **Trinity College Dublin** during **2024–2025**. It preserves the original study and report rather than retroactively replacing the assignment with a redesigned machine-learning pipeline.

The original report remains intact in its technical discussion and appendix; only the personal-identification block at the top right of its first page was removed for sharing. The assignment questions and datasets originate from the teaching staff and are not represented as student-authored work.
