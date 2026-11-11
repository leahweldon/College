# Week 09 - Character-Level Transformer Language Modelling

**CSU44061 - Machine Learning · Trinity College Dublin · Year 4 · 2024–2025**

This assignment investigates a **decoder-only, character-level Transformer** through controlled changes to model capacity and architecture. Starting from a course-provided GPT teaching scaffold, the coursework explores parameter-efficient configurations, next-character prediction, the effects of attention biases and residual connections, and evaluation on text from a different domain.

The archive includes seven experiment scripts, the original written report, the [assignment questions](Week-09-Questions.pdf) and all three text datasets used in the experiments. It preserves the assessed work while making the experimental setup, original results and verification limitations explicit.

> **Reproducibility boundary:** The three input corpora are included, allowing the retained training experiments to be run without separately obtaining datasets.

## Assignment guide

The brief divides the work into model experiments **(i)(a–e)** and out-of-sample evaluation **(ii)(a–b)**. The files retain the original question-based names.

| Question | Focus | Source | Discussion |
|---|---|---|---|
| **(i)(a)** | Inspect the three text datasets and adapt the GPT scaffold to child-speech training data | [`qi-a.py`](qi-a.py) | [Report](Week-09-Report.pdf) |
| **(i)(b)** | Reduce model capacity below one million parameters | [`qi-b.py`](qi-b.py) | [Report](Week-09-Report.pdf) |
| **(i)(c)** | Compare three alternative embedding-width, attention-head and depth configurations | [`qi-c.py`](qi-c.py) | [Report](Week-09-Report.pdf) |
| **(i)(d)** | Investigate optional bias terms in self-attention's key, query and value projections | [`qi-d.py`](qi-d.py) | [Report](Week-09-Report.pdf) |
| **(i)(e)** | Investigate optional Transformer residual/skip connections | [`qi-e.py`](qi-e.py) | [Report](Week-09-Report.pdf) |
| **(ii)(a)** | Explore next-character test-loss evaluation on held-out child-speech text | [`qii-a.py`](qii-a.py) | [Report](Week-09-Report.pdf) · [Limitations](#evaluation-limitations) |
| **(ii)(b)** | Explore evaluation on Shakespearean text, a different language domain | [`qii-b.py`](qii-b.py) | [Report](Week-09-Report.pdf) · [Limitations](#evaluation-limitations) |

## Dataset and experimental design

The original assignment uses three **course-provided text corpora**, retained in [`data/`](data/README.md) with their original names and content:

| Corpus | Role | Characters | Distinct characters |
|---|---|---:|---:|
| [`input_childSpeech_trainingSet.txt`](data/input_childSpeech_trainingSet.txt) | Model training and internal validation | 246,982 | 40 |
| [`input_childSpeech_testSet.txt`](data/input_childSpeech_testSet.txt) | Separate child-speech evaluation set | 24,113 | 40 |
| [`input_shakespeare.txt`](data/input_shakespeare.txt) | Out-of-domain text evaluation | 1,115,394 | 65 |

The child-speech material consists of short, repetitive utterances; the Shakespeare collection uses a larger alphabet and more varied linguistic structures.

The Shakespeare file is byte-for-byte identical to Andrej Karpathy’s [Tiny Shakespeare source](https://github.com/karpathy/char-rnn/blob/master/data/tinyshakespeare/input.txt). The MIT licence covering the Transformer teaching code **does not** automatically apply to the datasets. See [dataset provenance](data/README.md).

The two child-speech corpora are distinct files, but they contain extensive exact-line overlap: **787 of the test corpus’s 801 distinct lines** also occur in the training corpus.

Each training script creates a deterministic **90%/10% sequential split** of the child-speech training corpus for internal training and validation. The model predicts the next character from an autoregressive context, using masked multi-head self-attention, positional embeddings, feed-forward layers and cross-entropy loss. The historical runs use **AdamW**, a learning rate of **3 × 10⁻⁴** and **0.2 dropout**; training length and model dimensions vary by question.

The held-out child-speech and Shakespeare files are distinct from that internal 10% validation split. A low internal validation loss does not by itself establish performance on either external dataset.

## Architecture and reported experiments

### Downsizing the Transformer - Part (i)(b)

The original teaching configuration uses an embedding width of **384**, **six attention heads** and **six Transformer blocks**. The reduced configuration in `qi-b.py` uses:

| Hyperparameter | Reduced configuration |
|---|---:|
| Embedding dimension, `n_embd` | 128 |
| Attention heads, `n_head` | 2 |
| Transformer layers, `n_layer` | 3 |
| Context length, `block_size` | 128 |
| **Trainable parameters** | **620,584** |

The parameter count was checked by instantiating the retained PyTorch model with the original 40-character training vocabulary. The model meets the assignment's requirement to stay below one million parameters.

The [submitted report](Week-09-Report.pdf) records a final training loss of **0.3416** and internal validation loss of **0.3467** after **5,000 iterations**. These are historical reported results, not new benchmark measurements.

### Alternative configurations - Part (i)(c)

The three experiment variants change width and depth while retaining a 128-character context. The table combines **parameter counts verified from the code** with **final validation losses recorded in the original report**.

| Configuration | Embedding width | Heads | Layers | Trainable parameters | Reported validation loss |
|---|---:|---:|---:|---:|---:|
| **1 — Balanced** | 192 | 4 | 4 | 1,817,512 | 0.3520 |
| **2 — Deeper** | 128 | 4 | 6 | 1,214,248 | 0.3533 |
| **3 — Wider** | 256 | 8 | 2 | 1,631,784 | **0.3495** |

The report describes **1,000 training iterations** for each configuration. Among those three runs, Configuration 3 has the lowest reported final internal validation loss. Differences are small and are not sufficient to claim a generally superior architecture; model configurations, random sampling and the training budget all affect the comparison.

These configurations are smaller than the original teaching model, but **none is under one million parameters**. The sub-million requirement is met by the separate Part (i)(b) configuration above.

### Bias and residual-connection experiments - Parts (i)(d–e)

- [`qi-d.py`](qi-d.py) introduces a `use_bias` option for the attention key, query and value projections.
- [`qi-e.py`](qi-e.py) introduces a `use_skip_connections` option to control residual additions within each Transformer block.

Both retained scripts default to their **enabled** configurations. The submitted report records training and internal validation losses for enabled runs and discusses the expected role of these architectural features.


## Evaluation limitations

Part (ii) was intended to evaluate the **trained** Transformer on two external datasets. The two retained evaluation scripts have material limitations:

1. **No trained checkpoint is restored.** Both scripts instantiate a new `GPTLanguageModel`, while the example `load_state_dict(...)` line remains commented out. Their calculated losses therefore come from randomly initialised weights, not the trained model described in Part (i).
2. **The original training tokenizer is not restored.** `qii-a.py` constructs its character-to-index mapping using the two evaluation texts, and `qii-b.py` constructs its mapping from Shakespeare alone. Neither mapping is guaranteed to match the training character indices or output vocabulary. A genuine trained-model evaluation requires a fixed, compatible vocabulary, including an explicit strategy for unseen characters.
3. **The necessary trained weights and tokenizer mapping were not retained.** The report's external test-loss figures cannot be independently validated or interpreted as trained-model generalisation results from the available artifacts.


A valid reproduction would need a saved trained checkpoint, the **same training-time vocabulary**, explicit handling of unseen Shakespeare characters, and a consistent evaluation protocol.

## Running the retained training scripts

From the module root (`CSU44061 - Machine-Learning/`), create a Python environment and install the module's dependencies:

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
```

The Week 9 source uses **PyTorch**. Then change into this assignment directory:

```bash
cd Assignments/Week-09-Transformers
```

The three original corpora are already included in the repository:

```text
Week-09-Transformers/
└── data/                       # retained assignment datasets
    ├── input_childSpeech_trainingSet.txt
    ├── input_childSpeech_testSet.txt
    └── input_shakespeare.txt
```

For example, to run the downsized training experiment:

```bash
python qi-b.py
```

The script trains a model from scratch, logs training and internal validation losses, and samples generated text. **This is a full training run**, not a quick unit test; the retained configurations use up to **5,000 iterations** and can take substantial time, especially on a CPU. The code selects CUDA when available, otherwise CPU; it does not implement a separate Apple Metal/MPS selection path.


## Files and provenance

| File | Description |
|---|---|
| [`qi-a.py`](qi-a.py) | Dataset inspection and adaptation of the original GPT teaching model |
| [`qi-b.py`](qi-b.py) | Under-one-million-parameter downsizing experiment |
| [`qi-c.py`](qi-c.py) | Three model-width/depth configuration experiments |
| [`qi-d.py`](qi-d.py) | Self-attention projection bias experiment |
| [`qi-e.py`](qi-e.py) | Transformer residual/skip-connection experiment |
| [`qii-a.py`](qii-a.py) | Historical child-speech and Shakespeare evaluation attempt; see limitations |
| [`qii-b.py`](qii-b.py) | Historical Shakespeare evaluation attempt; see limitations |
| [`Week-09-Report.pdf`](Week-09-Report.pdf) | 41-page submission, including the code appendix; first-page identification block removed |
| [`Week-09-Questions.pdf`](Week-09-Questions.pdf) | Original two-page course-authored assignment brief, retained for context |
| [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md) | Attribution and MIT licence notice for the GPT teaching-code foundation |
| [`data/README.md`](data/README.md) | Dataset origins, integrity checks and redistribution caveats |
| [`data/input_childSpeech_trainingSet.txt`](data/input_childSpeech_trainingSet.txt) | Original course-provided child-speech training corpus |
| [`data/input_childSpeech_testSet.txt`](data/input_childSpeech_testSet.txt) | Original course-provided child-speech evaluation corpus |
| [`data/input_shakespeare.txt`](data/input_shakespeare.txt) | Tiny Shakespeare sample from the course materials |

### Code origins and archival scope

The assignment began from a **course-provided GPT script**, adapted for teaching by **Giovanni Di Liberto** and based on **Andrej Karpathy's [`ng-video-lecture`](https://github.com/karpathy/ng-video-lecture)** implementation from *Neural Networks: Zero to Hero*. The source teaching project identifies its licence as **MIT**. The architecture and training-loop scaffold in these files are therefore **adapted teaching code**, not an independently designed Transformer implementation. See the [third-party notices](THIRD-PARTY-NOTICES.md).

The question files, original input corpora and teaching starter script are not claimed as student-authored work. This folder contains the seven retained assignment-specific experiment scripts and the submitted report.

The PDF's first-page student-identification image and identifying document title metadata were removed for sharing; its other 40 pages and extracted technical text were left unchanged. The three original course corpora are included; model checkpoints and the unmodified teaching starter script are intentionally excluded.

This is an **academic coursework archive**, not a maintained language-modelling benchmark or a production-ready Transformer library. The assignment questions and the two child-speech corpora are course-provided materials.
