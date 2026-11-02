# Assignment 02 - Q-Learning in a Grid World

**CSU33061 · Artificial Intelligence I · March 2024**

## Overview

This assignment uses **tabular Q-learning** to train an agent in a **5 × 5 grid world**. The agent starts in the top-left area, moves up/down/left/right, avoids two negative-reward holes and attempts to reach a positive-reward goal.

The retained material includes a course-supplied/adapted Python framework, the completed multiple-choice homework response sheet and a figure captured from the coursework submission.

## Files

| File | Description |
|---|---|
| [`hw2.py`](hw2.py) | Historical Python/Tkinter Q-learning exercise file, with the original attribution and licence notice preserved |
| [`Homework-02-Answers-Redacted.pdf`](Homework-02-Answers-Redacted.pdf) | Submitted answer sheet and embedded training chart; name and student number redacted for public sharing |
| [`results/steps-to-success.png`](results/steps-to-success.png) | Crop of the original submitted training figure for easier GitHub viewing |

## Algorithm and exercise

The provided program combines a graphical `Grid` environment with a `QLearningTable` agent. Its update is based on the temporal-difference learning rule:

```text
Q(s,a) <- Q(s,a) + alpha * (r + gamma * max_a' Q(s',a') - Q(s,a))
```

For terminal transitions, the implementation uses the immediate reward as its target. The script declares a 50-episode training loop, with parameters for discounting, learning-rate decay and exploration-rate decay.

**Question 7** explicitly required filling the policy-selection branches of `choose_action`. The retained code uses a maximum-Q choice (randomising ties) in the exploitation branch and samples a random action in the exploration branch.

The original answer sheet also records the other coursework responses. It includes a graph labelled **“Steps needed for win”** across the training episodes.

## Archived training figure

![Historical Q-learning coursework plot of steps per successful episode](results/steps-to-success.png)

## Running the archived program

The original code imports `tkinter`, `numpy`, `pandas` and `matplotlib` and requires a graphical desktop. To inspect it:

```bash
python -m py_compile hw2.py
```

The script **parses successfully**, but full execution has not been validated in a matching historical environment. In particular, it uses the now-removed `DataFrame.append()` method, so recent pandas releases may require changes; Tkinter also needs a functioning desktop display. Those changes are **not** applied to the historical source.

## Authorship and credit

The majority of `hw2.py` is a teaching framework adapted by **Beiran Chen** from a project by **Morvan Zhou**. Its embedded MIT licence statement and both acknowledgements are retained verbatim. The presence of the file does **not** imply independent authorship of the environment or Q-learning implementation. The retained coursework demonstrates completion of designated exercise code and associated responses.

See [the archive provenance statement](../PROVENANCE.md).
