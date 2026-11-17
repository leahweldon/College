# Assignment 04 · Individual Research Plan

**Fairness and Robustness in Risk Detection Models**  
**Individual coursework · CS7CS6 · 2025–2026**

[**Read the 17-page research plan (PDF)**](Fairness-and-Robustness-Research-Plan.pdf)

## Research focus


Automated toxicity and content-risk classifiers can misidentify benign text or fail to recognise harmful language, with potential consequences for different social groups and linguistic communities.

For this individual assignment, I developed a research proposal investigating the fairness and robustness of existing risk detection models. The proposed study focuses on systematic evaluation, subgroup performance, distribution shifts and calibration rather than developing a new classification model.

### Research question

> How fair and robust are current risk detection models when evaluated across different social groups, linguistic styles, and distribution shifts, and what trade-offs emerge between false positives, false negatives, and calibration under realistic deployment settings?

The question is taken from the original submitted research plan.

## Proposed methodology

| Workstream | Planned evaluation |
|---|---|
| **Baseline assessment** | Precision, recall, F1 and area under the ROC curve on established risk-detection datasets |
| **Group fairness** | Subgroup false-positive/false-negative differences and counterfactual group-swapping tests |
| **Robustness** | Paraphrasing, contextual variation, adversarial perturbation and distribution-shift assessments |
| **Threshold selection** | Decision-threshold sweeps and the trade-off between over-flagging and missed harms |
| **Calibration** | Calibration curves and how predicted confidence relates to observed outcomes |
| **Responsible evaluation** | Dataset documentation, ethical limitations and careful interpretation of subgroup results |

### Literature review strategy

The plan compares two approaches to finding and selecting relevant research:

1. **Keyword-based discovery:** More targeted, reproducible searches shaped by explicit inclusion and exclusion criteria.
2. **AI-assisted discovery:** Wider identification of related work, followed by independent verification of sources, venues and relevance.

The source document reports the strengths and limitations of each method and retains the academic disclosure of the tools used during literature discovery.

## Research planning

![Proposed dissertation workplan](assets/research-workplan.png)

The submission includes an original workplan and records how the proposed research scope changed after feedback: from a broad investigation of LLM risks to fairness and robustness in toxicity-oriented detection, with greater emphasis on rigorous evaluation, calibration and false-positive trade-offs.

## Scope and status

This is an **individual, 17-page academic research proposal submitted in December 2025**, not the finished dissertation. No model weights, research datasets or experimental results are included in this module folder.

[Back to the module](../README.md) · [Provenance and attribution](../PROVENANCE.md)
