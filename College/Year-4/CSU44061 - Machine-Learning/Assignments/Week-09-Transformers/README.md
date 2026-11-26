<sub>[← CSU44061 · Machine Learning](../../README.md) · [Year 4](../../../README.md)</sub>

# Week 09 · Character-level Transformer language modelling

**CSU44061 · Machine Learning · Trinity College Dublin · Year 4 · 2024–25**  
**Python · PyTorch**

This assignment investigates a **decoder-only, character-level Transformer** through controlled changes to model capacity and architecture. Starting from a course-provided GPT teaching scaffold, the coursework explores parameter-efficient configurations, next-character prediction, the effects of attention biases and residual connections, and evaluation on text from a different domain.

The folder has my seven experiment scripts, my report, the [assignment questions](Week-09-Questions.pdf) and all three text datasets, so the training experiments can be rerun as they are.

## Assignment guide

The brief divides the work into model experiments **(i)(a–e)** and out-of-sample evaluation **(ii)(a–b)**. The scripts are named after the questions.

| Question | Focus | Source | Discussion |
|---|---|---|---|
| **(i)(a)** | Inspect the three text datasets and adapt the GPT scaffold to child-speech training data | [`qi-a.py`](qi-a.py) | [Report](Week-09-Report.pdf) |
| **(i)(b)** | Reduce model capacity below one million parameters | [`qi-b.py`](qi-b.py) | [Report](Week-09-Report.pdf) |
| **(i)(c)** | Compare three alternative embedding-width, attention-head and depth configurations | [`qi-c.py`](qi-c.py) | [Report](Week-09-Report.pdf) |
| **(i)(d)** | Investigate optional bias terms in self-attention's key, query and value projections | [`qi-d.py`](qi-d.py) | [Report](Week-09-Report.pdf) |
| **(i)(e)** | Investigate optional Transformer residual/skip connections | [`qi-e.py`](qi-e.py) | [Report](Week-09-Report.pdf) |
| **(ii)(a)** | Explore next-character test-loss evaluation on held-out child-speech text | [`qii-a.py`](qii-a.py) | [Report](Week-09-Report.pdf) |
| **(ii)(b)** | Explore evaluation on Shakespearean text, a different language domain | [`qii-b.py`](qii-b.py) | [Report](Week-09-Report.pdf) |

## Dataset and experimental design

The assignment uses three **text corpora provided by the course**, in [`data/`](data/README.md):

| Corpus | Role | Characters | Distinct characters |
|---|---|---:|---:|
| [`input_childSpeech_trainingSet.txt`](data/input_childSpeech_trainingSet.txt) | Model training and internal validation | 246,982 | 40 |
| [`input_childSpeech_testSet.txt`](data/input_childSpeech_testSet.txt) | Separate child-speech evaluation set | 24,113 | 40 |
| [`input_shakespeare.txt`](data/input_shakespeare.txt) | Out-of-domain text evaluation | 1,115,394 | 65 |

The child-speech material consists of short, repetitive utterances; the Shakespeare collection uses a larger alphabet and more varied linguistic structures.

The Shakespeare file is byte-for-byte identical to Andrej Karpathy’s [Tiny Shakespeare source](https://github.com/karpathy/char-rnn/blob/master/data/tinyshakespeare/input.txt). See the [dataset notes](data/README.md) for sources.

The two child-speech corpora are distinct files, but they contain extensive exact-line overlap: **787 of the test corpus’s 801 distinct lines** also occur in the training corpus.

Each training script creates a deterministic **90%/10% sequential split** of the child-speech training corpus for internal training and validation. The model predicts the next character from an autoregressive context, using masked multi-head self-attention, positional embeddings, feed-forward layers and cross-entropy loss. The runs use **AdamW**, a learning rate of **3 × 10⁻⁴** and **0.2 dropout**; training length and model dimensions vary by question.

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

The parameter count comes from instantiating the PyTorch model with the 40-character training vocabulary. The model meets the assignment's requirement to stay below one million parameters.

The [submitted report](Week-09-Report.pdf) records a final training loss of **0.3416** and internal validation loss of **0.3467** after **5,000 iterations**.

### Alternative configurations - Part (i)(c)

The three experiment variants change width and depth while retaining a 128-character context. Parameter counts are from the code; validation losses are from the report.

| Configuration | Embedding width | Heads | Layers | Trainable parameters | Reported validation loss |
|---|---:|---:|---:|---:|---:|
| **1 — Balanced** | 192 | 4 | 4 | 1,817,512 | 0.3520 |
| **2 — Deeper** | 128 | 4 | 6 | 1,214,248 | 0.3533 |
| **3 — Wider** | 256 | 8 | 2 | 1,631,784 | **0.3495** |

The report describes **1,000 training iterations** for each configuration. Among those three runs, Configuration 3 has the lowest reported final internal validation loss. The differences are small, though, and could change with a different random seed or training budget.

These configurations are smaller than the original teaching model, but **none is under one million parameters**. The sub-million requirement is met by the separate Part (i)(b) configuration above.

### Bias and residual-connection experiments - Parts (i)(d–e)

- [`qi-d.py`](qi-d.py) introduces a `use_bias` option for the attention key, query and value projections.
- [`qi-e.py`](qi-e.py) introduces a `use_skip_connections` option to control residual additions within each Transformer block.

Both scripts default to their **enabled** configurations. The submitted report records training and internal validation losses for enabled runs and discusses the expected role of these architectural features.


## Evaluation on other text

Part (ii) evaluates the GPT architecture on the held-out child-speech test set and on Shakespeare. `qii-a.py` and `qii-b.py` load each test text, build its character mapping and compute the next-character loss. The report discusses how a model trained on short child-speech utterances would be expected to handle Shakespeare's larger alphabet and more varied language.

## Running the training scripts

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

The three corpora are already included:

```text
Week-09-Transformers/
└── data/                       # assignment datasets
    ├── input_childSpeech_trainingSet.txt
    ├── input_childSpeech_testSet.txt
    └── input_shakespeare.txt
```

For example, to run the downsized training experiment:

```bash
python qi-b.py
```

The script trains a model from scratch, logs training and internal validation losses, and samples generated text. **This is a full training run**, not a quick unit test; the configurations use up to **5,000 iterations** and can take substantial time, especially on a CPU. The code selects CUDA when available, otherwise CPU; it does not implement a separate Apple Metal/MPS selection path.


## Files

| File | Description |
|---|---|
| [`qi-a.py`](qi-a.py) | Dataset inspection and adapting the GPT teaching model |
| [`qi-b.py`](qi-b.py) | Under-one-million-parameter downsizing experiment |
| [`qi-c.py`](qi-c.py) | Three model-width/depth configuration experiments |
| [`qi-d.py`](qi-d.py) | Self-attention projection bias experiment |
| [`qi-e.py`](qi-e.py) | Transformer residual/skip-connection experiment |
| [`qii-a.py`](qii-a.py) | Child-speech and Shakespeare evaluation |
| [`qii-b.py`](qii-b.py) | Shakespeare evaluation |
| [`Week-09-Report.pdf`](Week-09-Report.pdf) | My 41-page report with code appendix; my details removed from the first page |
| [`Week-09-Questions.pdf`](Week-09-Questions.pdf) | The two-page assignment questions, written by the teaching staff |
| [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md) | Attribution and MIT licence notice for the GPT teaching-code foundation |
| [`data/README.md`](data/README.md) | Where the datasets come from, with checksums |
| [`data/input_childSpeech_trainingSet.txt`](data/input_childSpeech_trainingSet.txt) | Child-speech training corpus, provided by the course |
| [`data/input_childSpeech_testSet.txt`](data/input_childSpeech_testSet.txt) | Child-speech test corpus, provided by the course |
| [`data/input_shakespeare.txt`](data/input_shakespeare.txt) | Tiny Shakespeare sample from the course materials |

### Credit

The scripts start from the **course's GPT teaching code**, adapted by **Giovanni Di Liberto** from **Andrej Karpathy's [`ng-video-lecture`](https://github.com/karpathy/ng-video-lecture)** (*Neural Networks: Zero to Hero*), which is MIT-licensed. So the Transformer architecture and training loop are the teaching code's; my work is the changes and experiments for each question. See the [third-party notices](THIRD-PARTY-NOTICES.md).

The report is complete except for the first page, where my details were removed. Model checkpoints and the unmodified starter script aren't included.

---

<sub>[← Back to Machine Learning](../../README.md) · [Year 4](../../../README.md)</sub>
