# CSU44061 - Coursework provenance and verification

**Trinity College Dublin · Computer Science · 2024–2025**

This document explains the origin, preservation and verification status of materials in the **CSU44061 - Machine Learning** coursework archive. Its purpose is to distinguish assessed student work, teaching resources, third-party foundations and later repository preparation without overstating the results or authorship of the original submissions.

## Scope of the archive

The module contains four weekly assignments and a final Transformer-based music-generation project. Each includes a dedicated [technical README](README.md#coursework-index), with links to retained source, accompanying reports, assessment questions and relevant input data.

| Component | Work retained | Source and attribution |
|---|---|---|
| [Week 02](Assignments/Week-02-Classification/README.md) | Logistic regression, SVM and feature-engineering implementation; assignment report | Student coursework using a course-issued dataset and instructor-authored questions |
| [Week 03](Assignments/Week-03-Regularised-Regression/README.md) | Polynomial Lasso/Ridge experiments and report | Student coursework using a course-issued dataset and instructor-authored questions |
| [Week 04](Assignments/Week-04-Classification-Evaluation/README.md) | Classification model selection, evaluation and report | Student coursework using two course-issued datasets and instructor-authored questions |
| [Week 09](Assignments/Week-09-Transformers/README.md) | Seven Transformer experiment scripts and report | Student experiments adapted from a lecturer-supplied GPT teaching scaffold; corpora supplied with the assignment |
| [Final project](Final-Project-Melody-Generation/README.md) | Two Transformer models, written report, melody output and conversion utility | Student experimentation built on a teaching-code foundation and course-prepared symbolic-music data |

The separate assignment briefs are **teaching-staff-authored source documents**, not original student writing. Course-provided datasets likewise are not presented as independently collected data.

## Third-party foundations

### Transformer implementation

The original GPT/Transformer teaching scaffold is based on **Andrej Karpathy's** [GPT lecture source](https://github.com/karpathy/ng-video-lecture), adapted in course materials by **Giovanni Di Liberto**. The upstream teaching-code foundation is MIT-licensed; its licence notice is retained in [the final project's third-party notices](Final-Project-Melody-Generation/THIRD-PARTY-NOTICES.md).

The coursework investigates configurations, training and evaluation questions using this scaffold. It does not claim independent invention of the Transformer architecture, the original training loop or the underlying teaching code.

### Symbolic-music dataset and tools

The [final-project training data](Final-Project-Melody-Generation/data/README.md) was supplied through the module as simplified, pitch-transposed symbolic melodies derived from **BiMMuDa** material. The original music-to-symbol conversion conventions and MIDI utility were part of the teaching resources associated with the project and are credited to Giovanni Di Liberto.

The large source MIDI collection and intermediate teaching utilities are not republished here. The final-project archive includes the compact input text necessary to inspect and rerun the retained model experiments, along with attribution and provenance notes.

### Character-level text corpora

[Week 09](Assignments/Week-09-Transformers/data/README.md) retains the supplied child-speech training/test texts and Shakespeare sample. The Shakespeare file matches **Andrej Karpathy's Tiny Shakespeare** text as published in the [char-rnn repository](https://github.com/karpathy/char-rnn/tree/master/data/tinyshakespeare).

## Public-sharing considerations

This archive includes **instructor-authored assignment questions and course-distributed data** for educational context and reproducibility. Their presence in the repository does **not** establish an open licence or permission for unrestricted public redistribution.

This project is an **academic archive**, not a maintained package, a formally reproduced benchmark or an assertion of production readiness.
