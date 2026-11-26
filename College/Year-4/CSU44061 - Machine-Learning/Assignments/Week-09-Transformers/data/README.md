<sub>[← Week 09](../README.md) · [CSU44061 · Machine Learning](../../../README.md) · [Year 4](../../../../README.md)</sub>

# Week 09 datasets

The three text files provided with the Week 9 assignment, included so the experiments can be rerun.

| File | Purpose | UTF-8 characters | SHA-256 |
|---|---|---:|---|
| `input_childSpeech_trainingSet.txt` | Training and internal validation | 246,982 | `66b7b3b28757ecfb64d38efac722092b9cf1fd2c5778928b73218f74c7f3451d` |
| `input_childSpeech_testSet.txt` | Held-out child-speech evaluation | 24,113 | `d450b6ae27ef32a41624986cf9466cc13486a16dbcaa69ae21df61cfd1c818fd` |
| `input_shakespeare.txt` | Out-of-domain evaluation | 1,115,394 | `86c4e6aa9db7c042ec79f339dcb96d42b0075e16b8fc2e86bf0ca57e2dc565ed` |

## Provenance

- **Tiny Shakespeare:** `input_shakespeare.txt` has the same SHA-256 digest as the Tiny Shakespeare dataset published in [Andrej Karpathy's `char-rnn` repository](https://github.com/karpathy/char-rnn/blob/master/data/tinyshakespeare/input.txt). It consists of excerpts from Shakespeare's plays; this file was supplied in the university assignment materials.
- **Child-speech training and test corpora:** Both files came with the assignment. Their text contains short, repeated child-like utterances.

The training and test files are separate, but they overlap substantially: the training set has **10,000 lines** (2,453 distinct), the test set has **1,000 lines** (801 distinct), and **787 distinct test lines** also occur in training. That overlap comes from the course's files.

## Notes

The MIT licence on the Transformer code doesn't cover these datasets. The accompanying scripts use relative `data/` file paths. Do not rename the inputs unless you also update the scripts.

---

<sub>[← Back to Week 09](../README.md) · [Machine Learning](../../../README.md) · [Year 4](../../../../README.md)</sub>
