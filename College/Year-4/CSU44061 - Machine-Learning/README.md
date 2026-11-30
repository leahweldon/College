<sub>[← Year 4](../README.md) · [All years](../../../README.md)</sub>

# CSU44061 · Machine Learning

**Trinity College Dublin · Year 4 · 2024–25**  
**Python · scikit-learn · PyTorch · Matplotlib · symbolic music · MIDI**

Coursework exploring **classification, regularised regression, model selection, evaluation and neural sequence modelling**. The work progresses from interpreting decision boundaries and controlling model complexity to experimenting with character-level Transformers and generating symbolic melodies.

The module includes **four assessed weekly assignments and a final music-generation project**, with Python implementations, original reports, assignment-specific datasets and technical documentation.

## Coursework index

| Work | Technical focus | Source and documentation |
|---|---|---|
| **Week 02 — Classification** | Logistic regression, linear SVMs, decision boundaries and squared-feature expansion | [Explore Week 02](Assignments/Week-02-Classification/README.md) |
| **Week 03 — Regularised Regression** | Polynomial regression, Lasso and Ridge, underfitting/overfitting and five-fold cross-validation | [Explore Week 03](Assignments/Week-03-Regularised-Regression/README.md) |
| **Week 04 — Model Evaluation** | Logistic regression, k-nearest neighbours, hyperparameter search, confusion matrices and ROC analysis | [Explore Week 04](Assignments/Week-04-Classification-Evaluation/README.md) |
| **Week 09 — Transformers** | Character-level GPT, model capacity, attention biases, residual connections and cross-domain evaluation | [Explore Week 09](Assignments/Week-09-Transformers/README.md) |
| **Final Project — Melody Generation** | Decoder-only Transformer models, symbolic music, generation and MIDI conversion | **[Explore final project](Final-Project-Melody-Generation/README.md)** |

## Featured project: Transformer-based melody generation

The [final project](Final-Project-Melody-Generation/README.md) adapts a decoder-only GPT teaching model to predict and generate **monophonic melodies represented as character sequences**. Its vocabulary contains twelve pitch-class symbols, a rest token and a melody separator. The project compares a baseline configuration with a wider, deeper model and includes the written analysis alongside generated music.

| Model | Transformer blocks | Attention heads | Embedding dimension | Trainable parameters | Reported validation cross-entropy |
|---|---:|---:|---:|---:|---:|
| Baseline | 6 | 6 | 384 | 10,749,710 | 1.5578 |
| Extended | 8 | 8 | 512 | 25,353,230 | **1.0093** |

A generated sequence can be inspected in its [original form](Final-Project-Melody-Generation/outputs/myMelody-original.txt) or as [decoded symbolic notation](Final-Project-Melody-Generation/outputs/myMelody-decoded.txt). The corresponding [decoded MIDI rendering](Final-Project-Melody-Generation/outputs/myMelody-decoded.mid) represents **439 notes and 60 rests**.

In 2026 I retrained both models on Kaggle and evaluated them on tunes held out from training, in a [standalone repository](https://github.com/leahweldon/melody-transformer) with tests and a [listening page](https://leahweldon.github.io/melody-transformer/). On held-out tunes, transposing every training tune into all 12 keys lowers the best validation loss to 1.077 and stops the models overfitting.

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

*Figure from the original coursework; see the [Week 02 report](Assignments/Week-02-Classification/Week-02-Report.pdf) for the complete figures and discussion.*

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

*Figures from the submitted coursework. See [Week 04](Assignments/Week-04-Classification-Evaluation/README.md) for the full results.*

### 04 · Character-level neural language modelling

[Week 09](Assignments/Week-09-Transformers/README.md) studies a **decoder-only, character-level Transformer** using child-speech text. The questions investigate model-size reduction, embedding widths, attention heads, Transformer depth, projection bias and residual connections.

One configuration has **620,584 trainable parameters**—below the one-million-parameter target—while other configurations explore different width/depth trade-offs. The folder includes seven experiment scripts and the input corpora used in the teaching assignment.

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

The Week 03 and Week 04 programs likewise run from their own assignment folders. They open several Matplotlib figures in turn; close each window to continue. Week 09 trains PyTorch models and is slow at the original iteration counts; see its [execution notes](Assignments/Week-09-Transformers/README.md#running-the-training-scripts).

The final project has an additional `mido` dependency for MIDI conversion. From the module root:

```bash
python -m pip install -r Final-Project-Melody-Generation/requirements.txt
cd Final-Project-Melody-Generation
python text2midi.py
```

The final-project training scripts also run from that directory. Each full run trains for 5,000 iterations.

## Repository structure

```text
CSU44061 - Machine-Learning/
├── README.md
├── PROVENANCE.md
├── requirements.txt
├── .gitignore
├── assets/                              # Coursework figures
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

The Transformer implementations derive from a course-adapted version of **Andrej Karpathy's educational GPT code**, and the symbolic-music conversion conventions follow teaching materials provided by **Giovanni Di Liberto**.

Read the [module provenance notes](PROVENANCE.md) and the [final-project third-party notices](Final-Project-Melody-Generation/THIRD-PARTY-NOTICES.md) for more detail.

---

<sub>[← Back to Year 4](../README.md) · [All years](../../../README.md)</sub>
