<sub>[← CSU33061 · Artificial Intelligence I](../../README.md) · [Year 3](../../../README.md)</sub>

# Assignment 02 · Q-learning in a grid world

**CSU33061 · Artificial Intelligence I · Trinity College Dublin · Year 3 · March 2024**
**Python · Tkinter · NumPy · pandas · Matplotlib**

This assignment trains an agent with **tabular Q-learning** in a **5 × 5 grid world**. The agent starts near the top-left corner, moves up, down, left or right, avoids two holes with negative reward, and tries to reach a goal with positive reward.

The folder contains the course's Python framework with my completed exercise code, my submitted answer sheet and the training figure from the submission.

## Files

| File | Description |
|---|---|
| [`hw2.py`](hw2.py) | The Python/Tkinter Q-learning program, with the starter code's original licence notice |
| [`Homework-02-Answers-Redacted.pdf`](Homework-02-Answers-Redacted.pdf) | My submitted answer sheet with the training chart; name and student number redacted |
| [`results/steps-to-success.png`](results/steps-to-success.png) | The training figure from the submission, cropped for viewing on GitHub |

## Algorithm

The program combines a graphical `Grid` environment with a `QLearningTable` agent, which learns with the temporal-difference update:

```text
Q(s,a) <- Q(s,a) + alpha * (r + gamma * max_a' Q(s',a') - Q(s,a))
```

For terminal transitions, the target is the immediate reward. Training runs for 50 episodes, with parameters for discounting, learning-rate decay and exploration-rate decay.

**Question 7** asked for the policy-selection branches of `choose_action`. My solution picks the action with the highest Q-value (breaking ties at random) when exploiting, and a random action when exploring. The answer sheet covers the remaining questions.

## Training results

![Steps needed to win in each training episode](results/steps-to-success.png)

The number of steps the agent needs to reach the goal falls sharply over the early episodes as it learns an efficient route, then stays low.

## Running the program

The program uses `tkinter`, `numpy`, `pandas` and `matplotlib`, and needs a graphical desktop for its Tkinter window. To check that it compiles:

```bash
python -m py_compile hw2.py
```

## Authorship and credit

Most of `hw2.py` is starter code provided by the course, adapted from an open-source tutorial and credited in the file. My work is the `choose_action` exercise code and the written answers. See the [provenance notes](../PROVENANCE.md).

---

<sub>[← Back to Artificial Intelligence I](../../README.md) · [Year 3](../../../README.md)</sub>
