# CSU44061 - Machine Learning

**Trinity College Dublin · Computer Science · Year 4 · 2024–2025**  
**Python · scikit-learn · PyTorch · Matplotlib · symbolic music · MIDI**

A curated archive of coursework exploring **classification, regularised regression, model selection, evaluation and neural sequence modelling**. The work progresses from interpreting decision boundaries and controlling model complexity to experimenting with character-level Transformers and generating symbolic melodies.

The repository contains **four assessed weekly assignments and a final music-generation project**, with Python implementations, original reports, assignment-specific datasets and technical documentation.

## Coursework index

| Work | Technical focus | Source and documentation |
|---|---|---|
| **Week 02 — Classification** | Logistic regression, linear SVMs, decision boundaries and squared-feature expansion | [Explore Week 02](Assignments/Week-02-Classification/README.md) |
| **Week 03 — Regularised Regression** | Polynomial regression, Lasso and Ridge, underfitting/overfitting and five-fold cross-validation | [Explore Week 03](Assignments/Week-03-Regularised-Regression/README.md) |
| **Week 04 — Model Evaluation** | Logistic regression, k-nearest neighbours, hyperparameter search, confusion matrices and ROC analysis | [Explore Week 04](Assignments/Week-04-Classification-Evaluation/README.md) |
| **Week 09 — Transformers** | Character-level GPT, model capacity, attention biases, residual connections and cross-domain evaluation | [Explore Week 09](Assignments/Week-09-Transformers/README.md) |
| **Final Project — Melody Generation** | Decoder-only Transformer models, symbolic music, generation and MIDI conversion | **[Explore final project](Final-Project-Melody-Generation/README.md)** |

## Featured project — Transformer-based melody generation

The [final project](Final-Project-Melody-Generation/README.md) adapts a decoder-only GPT teaching model to predict and generate **monophonic melodies represented as character sequences**. Its vocabulary contains twelve pitch-class symbols, a rest token and a melody separator. The project compares a baseline configuration with a wider, deeper model and preserves the written analysis alongside generated music.

| Model | Transformer blocks | Attention heads | Embedding dimension | Trainable parameters | Reported validation cross-entropy |
|---|---:|---:|---:|---:|---:|
| Baseline | 6 | 6 | 384 | 10,749,710 | 1.5578 |
| Extended | 8 | 8 | 512 | 25,353,230 | **1.0093** |

A preserved generated sequence can be inspected in its [original form](Final-Project-Melody-Generation/outputs/myMelody-original.txt) or as [decoded symbolic notation](Final-Project-Melody-Generation/outputs/myMelody-decoded.txt). The corresponding [decoded MIDI rendering](Final-Project-Melody-Generation/outputs/myMelody-decoded.mid) represents **439 notes and 60 rests**.

**Project resources:** [Implementation and methods](Final-Project-Melody-Generation/README.md) · [Academic report](Final-Project-Melody-Generation/Final-Project-Report.pdf) · [MIDI converter](Final-Project-Melody-Generation/text2midi.py) · [Teaching-code attribution](Final-Project-Melody-Generation/THIRD-PARTY-NOTICES.md)

## Practical investigations

### 01 · Classification and nonlinear feature engineering

[Week 02](Assignments/Week-02-Classification/README.md) compares logistic regression and linear support vector machines on a two-feature binary classification problem. It then adds squared input terms to express a curved boundary while keeping logistic regression linear in the transformed feature space.

| Classifier | Training accuracy |
|---|---:|
| Majority-class baseline | 65.8% |
| Logistic regression, original features | 86.8% |
| Logistic regression, squared-feature expansion | **97.1%** |

These are **in-sample accuracies on the same 999 observations used for fitting**, not estimates of unseen-data performance. The assignment includes comparisons with `LinearSVC` across three penalty settings and an analytical construction of the quadratic boundary.

![Logistic regression predictions and decision boundary](assets/week02-logistic-boundary.png)

*Original coursework visualisation; see the [Week 02 report](Assignments/Week-02-Classification/Week-02-Report.pdf) for the complete figures and discussion.*

### 02 · Polynomial regression and regularisation

[Week 03](Assignments/Week-03-Regularised-Regression/README.md) investigates polynomial surfaces fitted with **Lasso (L1)** and **Ridge (L2)** penalties. The experiments compare model coefficients, training error and five-fold cross-validation error to explore the effect of regularisation on model complexity.

In the reproduced cross-validation calculations, the lowest tested mean squared errors occur at **Lasso `C = 100` (0.0532)** and **Ridge `C = 1` (0.0566)**.

![Week 03 regression dataset](assets/week03-regression-data.png)

### 03 · Model selection and evaluation

[Week 04](Assignments/Week-04-Classification-Evaluation/README.md) applies **polynomial logistic regression** and **k-nearest neighbours (kNN)** to two separate binary classification datasets. It uses five-fold cross-validation for model selection, then examines a separate 30% evaluation partition with confusion matrices, baselines and ROC curves.

| Dataset | Polynomial logistic regression: mean CV accuracy | kNN: mean CV accuracy |
|---|---:|---:|
| Dataset 1 · 536 observations | 67.2% | 64.4% |
| Dataset 2 · 1,729 observations | **96.6%** | 96.4% |

Dataset 1 is difficult for the tested classifiers: on the script's evaluation partition, logistic regression matches the majority-class baseline's accuracy. Dataset 2 shows substantially stronger classification performance.

| Dataset 1 ROC analysis | Dataset 2 ROC analysis |
|:---:|:---:|
| ![ROC curves for Dataset 1](assets/week04-roc-dataset1.png) | ![ROC curves for Dataset 2](assets/week04-roc-dataset2.png) |

*Figures retained from the submitted coursework. Reproduced numerical results and their conditions are documented separately in [Week 04](Assignments/Week-04-Classification-Evaluation/README.md).*

### 04 · Character-level neural language modelling

[Week 09](Assignments/Week-09-Transformers/README.md) studies a **decoder-only, character-level Transformer** using child-speech text. The questions investigate model-size reduction, embedding widths, attention heads, Transformer depth, projection bias and residual connections.

One retained configuration has **620,584 trainable parameters**—below the one-million-parameter target—while other configurations explore different width/depth trade-offs. The archive includes seven experiment scripts and the input corpora used in the teaching assignment.

## Technical themes

- **Supervised learning:** binary classification, regression, decision functions and feature transformations.
- **Complexity and regularisation:** polynomial features, L1/L2 penalties, model capacity and overfitting.
- **Model evaluation:** training error versus validation error, cross-validation, confusion matrices, ROC curves, ROC AUC and simple baselines.
- **Neural modelling:** embeddings, masked multi-head attention, residual connections, Transformer blocks and autoregressive generation.
- **Symbolic music:** character-level melody encoding, musical data augmentation, sequence generation and MIDI rendering.

## Running the coursework

The assignments are **independent scripts**, not a single application or uniform benchmark suite. Start from this module directory:

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
```

Run individual assignments from their own folders so relative dataset paths resolve. For example:

```bash
cd Assignments/Week-02-Classification
python week2_assignment.py
```

The Week 03 and Week 04 programs likewise run from their own assignment folders. They generate several Matplotlib figures, which may require closing one window to continue. Week 09 trains PyTorch models and can be computationally expensive with the historical iteration settings; see its [execution notes](Assignments/Week-09-Transformers/README.md#running-the-retained-training-scripts).

The final project has an additional `mido` dependency for MIDI conversion. From the module root:

```bash
python -m pip install -r Final-Project-Melody-Generation/requirements.txt
cd Final-Project-Melody-Generation
python text2midi.py
```

The final-project training scripts can also be run from that directory, but the full 5,000-iteration runs have not been reproduced as part of this archive. Dependency versions are not pinned, and numerical or plotting behaviour can vary across environments.

## Repository structure

```text
CSU44061 - Machine-Learning/
├── README.md
├── PROVENANCE.md
├── requirements.txt
├── .gitignore
├── assets/                              # Retained coursework figures
│   ├── week02-logistic-boundary.png
│   ├── week03-regression-data.png
│   ├── week04-roc-dataset1.png
│   └── week04-roc-dataset2.png
├── Assignments/
│   ├── Week-02-Classification/
│   ├── Week-03-Regularised-Regression/
│   ├── Week-04-Classification-Evaluation/
│   └── Week-09-Transformers/
└── Final-Project-Melody-Generation/
    ├── README.md
    ├── Part1Task1.py
    ├── Part1Task2.py
    ├── text2midi.py
    ├── data/
    ├── outputs/
    └── ...
```

Every assessment has its own source files, report and README. The individual folders provide question-by-question navigation, datasets, experiment details and verification notes.

## Academic context and provenance

**University:** Trinity College Dublin  
**Programme:** Computer Science  
**Module:** CSU44061 - Machine Learning  
**Academic year:** 2024–2025  
**Stage:** Year 4

This archive preserves original coursework and experimental evidence alongside retrospective documentation, with source attribution and verification limitations detailed in PROVENANCE.md.

The Transformer implementations derive from a course-adapted version of **Andrej Karpathy's educational GPT code**, and the symbolic-music conversion conventions follow teaching materials provided by **Giovanni Di Liberto**.

Read the [module provenance and verification notes](PROVENANCE.md) and the [final-project third-party notices](Final-Project-Melody-Generation/THIRD-PARTY-NOTICES.md) for more detail.

The repository documents historical academic investigations, not production-ready models or independently validated research benchmarks.
