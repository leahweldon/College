# Week 09 datasets - source and integrity

These input files accompanied the original **CSU44061 Machine Learning** Week 9 assignment. They are **supporting datasets**, not student-authored coursework, and are included to preserve the experimental inputs.

| File | Purpose | UTF-8 characters | SHA-256 |
|---|---|---:|---|
| `input_childSpeech_trainingSet.txt` | Training and internal validation | 246,982 | `66b7b3b28757ecfb64d38efac722092b9cf1fd2c5778928b73218f74c7f3451d` |
| `input_childSpeech_testSet.txt` | Held-out child-speech evaluation | 24,113 | `d450b6ae27ef32a41624986cf9466cc13486a16dbcaa69ae21df61cfd1c818fd` |
| `input_shakespeare.txt` | Out-of-domain evaluation | 1,115,394 | `86c4e6aa9db7c042ec79f339dcb96d42b0075e16b8fc2e86bf0ca57e2dc565ed` |

## Provenance

- **Tiny Shakespeare:** The original `input_shakespeare.txt` has the same SHA-256 digest as the Tiny Shakespeare dataset published in [Andrej Karpathy's `char-rnn` repository](https://github.com/karpathy/char-rnn/blob/master/data/tinyshakespeare/input.txt). It consists of excerpts from Shakespeare's plays; this file was supplied in the university assignment materials.
- **Child-speech training and test corpora:** The two files came from the original course assignment package. Their text contains short, repeated child-like utterances.

The training and test files are separate, but they overlap substantially: the training set has **10,000 lines** (2,453 distinct), the test set has **1,000 lines** (801 distinct), and **787 distinct test lines** also occur in training. This is a property of the retained corpus, not a newly created split.

## Redistribution scope

These files are included as original educational inputs, **not** as original student-authored data. The MIT licence for the Transformer source code does not apply to these datasets.

The accompanying scripts use relative `data/` file paths. Do not rename the inputs unless you also update the scripts.
