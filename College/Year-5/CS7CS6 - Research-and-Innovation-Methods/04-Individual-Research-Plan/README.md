<sub>[← CS7CS6 · Research and Innovation Methods](../README.md) · [Year 5](../../README.md)</sub>

# Assignment 04 · Individual research plan

**CS7CS6 · Research and Innovation Methods · Trinity College Dublin · Year 5 · December 2025**
**Fairness and Robustness in Risk Detection Models**

[**Read the 17-page research plan (PDF)**](Fairness-and-Robustness-Research-Plan.pdf)

This plan became my MCS dissertation: see **[CS7092 · Dissertation](../../CS7092%20-%20Dissertation/README.md)**.

## Research focus

Automated toxicity and content-risk classifiers can flag harmless text or miss harmful language, and these mistakes can fall unevenly on different social groups and communities. The plan sets out a study of how fair and robust existing risk detection models are: evaluating them systematically by subgroup, under distribution shift and for calibration, rather than building a new classifier.

### Research question

> How fair and robust are current risk detection models when evaluated across different social groups, linguistic styles, and distribution shifts, and what trade-offs emerge between false positives, false negatives, and calibration under realistic deployment settings?

## Planned method

| Workstream | Evaluation |
|---|---|
| **Baseline** | Precision, recall, F1 and ROC AUC on established risk-detection datasets |
| **Group fairness** | False-positive and false-negative gaps between subgroups, and counterfactual identity-swap tests |
| **Robustness** | Paraphrasing, changes of context, adversarial perturbations and distribution shift |
| **Thresholds** | Threshold sweeps and the trade-off between over-flagging and missed harm |
| **Calibration** | Calibration curves: how well predicted confidence matches outcomes |
| **Responsible evaluation** | Dataset documentation, ethics and careful interpretation of subgroup results |

### Literature search

The plan compares two ways of finding related work:

1. **Keyword search:** targeted, repeatable searches with explicit inclusion and exclusion criteria.
2. **AI-assisted search:** wider discovery of related work, with every source then checked for venue and relevance.

The plan weighs up the two approaches and discloses the tools used.

## Workplan

![The proposed dissertation workplan](assets/research-workplan.png)

The plan also records how the scope narrowed after feedback: from LLM risks in general to fairness and robustness in toxicity detection, with more focus on rigorous evaluation, calibration and false-positive trade-offs.

---

<sub>[← Back to Research and Innovation Methods](../README.md) · [Year 5](../../README.md)</sub>
