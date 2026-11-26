<sub>[← CSU44061 · Machine Learning](README.md) · [Year 4](../README.md)</sub>

# Provenance

**CSU44061 · Machine Learning · Trinity College Dublin · Year 4 · 2024–25**

Where each part of this module's work comes from: my own work, the course's materials, and the open-source code it builds on.

## What's included

The module has four weekly assignments and a final project on Transformer-based music generation. Each has its own [README](README.md#coursework-index) linking to its code, report, questions and data.

| Part | My work | Course or third-party material |
|---|---|---|
| [Week 02](Assignments/Week-02-Classification/README.md) | Logistic regression, SVM and feature-engineering code; report | Course dataset and questions |
| [Week 03](Assignments/Week-03-Regularised-Regression/README.md) | Polynomial Lasso and Ridge experiments; report | Course dataset and questions |
| [Week 04](Assignments/Week-04-Classification-Evaluation/README.md) | Model selection and evaluation code; report | Two course datasets and questions |
| [Week 09](Assignments/Week-09-Transformers/README.md) | Seven Transformer experiment scripts; report | Lecturer's GPT teaching code; course text corpora |
| [Final project](Final-Project-Melody-Generation/README.md) | Two Transformer models, report, generated melodies and MIDI converter | Lecturer's GPT teaching code; course music data |

The assignment questions were written by the teaching staff, and the datasets were provided by the course.

## Third-party code and data

### Transformer code

The GPT teaching code is based on **Andrej Karpathy's** [GPT lecture code](https://github.com/karpathy/ng-video-lecture), adapted for the course by **Giovanni Di Liberto**. It's MIT-licensed, and the licence notice is in the [final project's third-party notices](Final-Project-Melody-Generation/THIRD-PARTY-NOTICES.md). My work is in configuring, training and evaluating it for each question.

### Music data

The [final project's training data](Final-Project-Melody-Generation/data/README.md) was provided by the course: simplified, transposed melodies derived from the **BiMMuDa** dataset. The conversion between music and symbols, and the original MIDI utility, are Giovanni Di Liberto's. The full MIDI collection isn't included; the compact text file needed to rerun the experiments is.

### Text corpora

[Week 09](Assignments/Week-09-Transformers/data/README.md) includes the course's child-speech training and test texts and a Shakespeare sample. The Shakespeare file is identical to **Andrej Karpathy's Tiny Shakespeare** from the [char-rnn repository](https://github.com/karpathy/char-rnn/tree/master/data/tinyshakespeare).

The assignment questions and course data are included so the work can be followed and rerun; they remain the course's material.

---

<sub>[← Back to Machine Learning](README.md) · [Year 4](../README.md)</sub>
