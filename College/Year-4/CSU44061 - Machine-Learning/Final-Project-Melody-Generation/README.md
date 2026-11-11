# Final Project — Transformer-Based Melody Generation

**CSU44061 — Machine Learning · Trinity College Dublin · Year 4 · 2024–2025**  
**Python · PyTorch · decoder-only Transformer · symbolic music · MIDI**

This final assignment adapts a character-level GPT teaching model to **generate monophonic symbolic melodies**. It begins with a baseline Transformer trained on a simplified musical alphabet, then explores a larger architecture, different optimisation settings and melody-data augmentation. The project also includes a written discussion of four broader machine-learning topics: ROC analysis, regression limitations, SVM/CNN kernels and cross-validation.

The repository brings together the two model implementations, the original academic report, the course-specific training text and retained musical output. The model architecture derives from teaching code; the assessed contribution is in its application, experimentation and analysis, not a claim to have invented the Transformer.

## Project at a glance

| | Baseline — Task 1 | Extended model — Task 2 |
|---|---:|---:|
| Embedding dimension | 384 | 512 |
| Attention heads | 6 | 8 |
| Transformer blocks | 6 | 8 |
| Activation | ReLU | GELU |
| Dropout | 0.2 | 0.3 |
| Learning rate | 3 × 10⁻⁴ | 2 × 10⁻⁴ |
| Batch size / context length | 64 / 256 | 64 / 256 |
| Trainable parameters | 10,749,710 | 25,353,230 |
| Training iterations | 5,000 | 5,000 |
| **Validation cross-entropy in the submitted report** | **1.5578** | **1.0093** |

The parameter counts were calculated by instantiating the retained PyTorch architectures with the 14-character source alphabet. The loss values are **historical results recorded in the submitted report**, not results independently reproduced by this archive. They are not a controlled comparison because the recorded experiments used different data preprocessing and evaluation distributions.

## Symbolic music representation

The course supplied `inputMelodiesAugmented.txt`, created from the **BiMMuDa** MIDI collection through simplification and pitch-transposition preprocessing. Each character represents a note in one octave or a rest; a newline separates melody sequences.

| Token | Musical event |
|---|---|
| `C c D d E F f G g A a B` | Twelve semitone pitch classes, from C to B |
| `R` | Rest |
| Newline | Melody separator |

The resulting training alphabet has **14 unique characters**: twelve note tokens, a rest and a newline. Musical durations and instruments are not encoded as expressive MIDI performances, and all pitch classes are mapped to a single octave on export.

The training programs map characters to integer IDs, learn next-token probabilities from fixed-length contexts and sample tokens autoregressively. Both models use masked self-attention, positional embeddings, feed-forward blocks, residual connections, layer normalisation and AdamW optimisation.

### Data and validation considerations

The provided dataset had already undergone musical pitch-transposition augmentation. Both runnable scripts read that course-issued file directly; the extended model does **not** apply additional ASCII-character shifts to notes. This keeps the training vocabulary within the intended musical token representation.

The retained experiments use a 90/10 **sequential character-level** training/validation split. Because the source includes augmented and related melodies, this split should not be interpreted as a rigorous song-disjoint generalisation benchmark. A stronger follow-up experiment would group related melodies before splitting, apply training-only augmentation and reserve held-out songs for final evaluation.

## Experiments and results

### Task 1 — Repurposing a GPT model

[`Part1Task1.py`](Part1Task1.py) retains the original 6-layer Transformer configuration. Its only data-specific architectural requirement is a vocabulary sized for the melody corpus rather than natural-language text. The submitted report records an initial train/validation loss of **2.6962 / 2.6865** and final values of **0.4624 / 1.5578**. The gap suggests memorisation or overfitting, although a song-disjoint test was not performed.

### Task 2 — Extending the model

[`Part1Task2.py`](Part1Task2.py) increases depth and model width, uses eight attention heads, introduces GELU activations and increases dropout while lowering the learning rate. The report records an initial train/validation loss of **3.1883 / 3.1878** and final values of **0.9644 / 1.0093**.

The submitted report also describes an extra character-shifting augmentation step. Literal character-code shifts are not valid musical transposition and can introduce symbols outside the note vocabulary. The runnable extended script therefore uses the original course-prepared, musically augmented input directly. **The historical loss figures should not be attributed to the revised input pipeline without rerunning the training experiments.** No trained model checkpoints or logs were retained that would independently establish the originally reported result.

### Retained melody and MIDI output

The submission includes a generated 500-character sample, [`myMelody-original.txt`](outputs/myMelody-original.txt), and the historical MIDI rendering [`myConvertedMelody-original.mid`](outputs/myConvertedMelody-original.mid). The text sample has two nonempty lines affected by the character-offset augmentation described in the report.

The conversion utility [`text2midi.py`](text2midi.py) recognises the two offsets, restores a valid sequence and exports the result without silently dropping unrecognised note symbols. The resulting [decoded text](outputs/myMelody-decoded.txt) contains **499 note/rest tokens** (439 sounded notes and 60 rests), plus a melody separator, and is also provided as a [playable MIDI file](outputs/myMelody-decoded.mid).

These rendered outputs derive from the **retained historical sample**, not a newly trained model or a claim of newly measured musical quality. A pitch-class-only sequence also does not express timing, note length, velocity or harmonic context beyond the fixed playback conventions used by the converter.

## Written machine-learning analysis

The original 19-page [final-project report](Final-Project-Report.pdf) contains the project discussion and answers to the theory portion of the assessment:

| Part | Subject |
|---|---|
| **2(i)** | ROC curves, chance baselines and limitations of classification accuracy |
| **2(ii)** | Situations where linear regression can make inaccurate predictions |
| **2(iii)** | Kernel functions in SVMs versus convolution kernels in CNNs |
| **2(iv)** | Cross-validation, resampling, generalisation and when ordinary k-fold validation is unsuitable |

The original [assignment questions](Final-Project-Questions.pdf) are retained separately as instructor-authored course material.

## Running the project

Python 3.10+ is recommended. Install the dependencies from this directory:

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
```

Run either full experiment from the project folder:

```bash
python Part1Task1.py
python Part1Task2.py
```

Both scripts train a model from scratch, print periodic losses and generate a text sequence. **Their default settings are computationally expensive:** the extended model has more than 25 million parameters, and the original scripts select CUDA where available or fall back to CPU. Full 5,000-iteration training has not been rerun for this archive.

To regenerate the playable MIDI from the retained sample:

```bash
python text2midi.py
```

For another input file, use:

```bash
python text2midi.py path/to/melody.txt --output path/to/melody.mid --decoded-text path/to/decoded.txt
```

The converter requires tokens from the specified symbolic alphabet. It can reverse the unique one- or two-character offsets found in the archived generated sample; it rejects lines that cannot be decoded unambiguously. It is not a general-purpose MIDI transcriber.

## Repository contents

```text
Final-Project-Melody-Generation/
├── README.md
├── Part1Task1.py
├── Part1Task2.py
├── text2midi.py
├── requirements.txt
├── Final-Project-Report.pdf
├── Final-Project-Questions.pdf
├── THIRD-PARTY-NOTICES.md
├── data/
│   ├── README.md
│   └── inputMelodiesAugmented.txt
└── outputs/
    ├── myMelody-original.txt
    ├── myConvertedMelody-original.mid
    ├── myMelody-decoded.txt
    └── myMelody-decoded.mid
```

## Source and academic context

The base GPT implementation is adapted from **Andrej Karpathy's** educational [`ng-video-lecture`](https://github.com/karpathy/ng-video-lecture) code, via the teaching materials provided by **Giovanni Di Liberto** for Trinity College Dublin. The melody processing and MIDI conventions originate in the associated course utilities. Attribution and the upstream MIT licence notice are provided in [`THIRD-PARTY-NOTICES.md`](THIRD-PARTY-NOTICES.md).

The input text and assignment brief were distributed through the course and are not claimed as original student-created resources; their separate public redistribution status has not been established. The large underlying third-party MIDI collection, submission declarations and unrelated instructional materials are not included. The report is retained as historical assessment evidence, with its first-page identifying header omitted from the publication copy.

The source files are arranged for inspection and runnable from this directory. The archive documents an educational experiment and does not represent a trained-model release or a fully reproduced comparison of musical generalisation.
