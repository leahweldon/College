<sub>[← Year 5](../README.md) · [All years](../../../README.md)</sub>

# CS7092 · MCS Dissertation

**Trinity College Dublin · Year 5 · 2025–26**  

**Fairness · Adversarial Robustness · Mechanistic Interpretability · Calibration · Toxicity Detection · Python · Hugging Face**

## Fairness and Robustness in Risk Detection Models

**Supervisor:** Associate Professor Eoin Delaney · **Submitted:** April 2026

**[Read the dissertation (PDF)](Fairness-and-Robustness-in-Risk-Detection-Models.pdf)** · **[Source code and experiments](https://github.com/leahweldon/mscs-dissertation-fairness-robustness)** · **[Presentation slides](Dissertation-Presentation.pdf)**

![Counterfactual swap test: directional score gap per identity group and model](assets/swap-test-heatmap.png)

*Swap one identity term in an otherwise identical sentence and see how each model's toxicity score moves. Red means content mentioning that group is scored as more toxic, blue less. All four models over-flag content about Black people; three of the four under-detect harmful content about disabled people.*

Toxicity classifiers act as guardrails in LLM safety pipelines and social-media moderation, but their fairness and their adversarial robustness are almost always tested separately. This dissertation asks whether the two failure modes are connected, and whether attacks succeed more easily against some groups than others.

It evaluates four open-source classifiers (Granite Guardian HAP-38M, RoBERTa-Toxicity, Detoxify-Unbiased and Toxic-BERT) across six benchmark datasets, covering group fairness, adversarial robustness, mechanistic interpretability, calibration and post-hoc mitigation within a single reproducible pipeline.

## Key findings

| Area | Finding |
|---|---|
| **Group fairness** | 26 of 40 counterfactual comparisons significant after Benjamini–Hochberg correction; all four models over-flag content mentioning Black people |
| **Mechanism** | Group identity is linearly decodable from every model's internal representations (probe AUC 0.86–0.98), and masking identity terms corrects 45–50% of false positives |
| **Mitigation** | Post-hoc threshold calibration cuts false-positive-rate disparity by up to 63.8% at negligible performance cost; the default 0.5 threshold is Pareto-dominated for every model |
| **Calibration** | Calibration error and fairness disparity are statistically independent, so they need separate fixes |
| **Paraphrase robustness** | Flip rates exceed 40% under LLM-generated paraphrase; a human annotation study confirms this is genuine model instability, not poor paraphrases |
| **Adversarial attacks** | Semantic attacks bypass detection 56.7–71.7% of the time, and bypass rates differ systematically by target group |
| **Scope** | On SORRY-Bench, detection rates are only 6.6–17.3%, with an 80% universal bypass rate |

**The central finding:** adversarial bypass rates differ by target group and share a mechanistic origin with group-level fairness disparities. Fixing both means changing what models learn at training time, not just adjusting their outputs afterwards.

## Contributions

1. **A joint fairness–robustness evaluation framework.** Evaluating both on the same models in one pipeline revealed links that neither evaluation could show alone.
2. **Evidence that adversarial vulnerability is unequal across groups.** This reframes evasion from a uniform reliability problem as an equity issue.
3. **A human-validated paraphrase robustness analysis**, resolving whether flip rates reflect classifier brittleness or genuine changes in meaning.
4. **A mechanistic account of fairness gaps**, using converging evidence from probing classifiers, SHAP attribution and causal token masking.
5. **A Pareto-frontier characterisation of the fairness–utility trade-off**, giving practitioners concrete operating points.

## Methods

Counterfactual identity swap tests (including intersectional and dialect variants) · slice-based subgroup analysis · paraphrase robustness across rule-based, T5 and LLM backends · semantic, jailbreak, character-level and multi-attack adversarial benchmarks · human annotation study · SHAP, probing classifiers and causal token masking · expected calibration error and temperature scaling · threshold sweeps, Pareto frontiers, equalised-odds post-processing and ensembles · non-parametric testing with multiple-comparison correction, power analysis and effect sizes.

## Related work

- **[CS7CS6 research plan](../CS7CS6%20-%20Research-and-Innovation-Methods/04-Individual-Research-Plan/README.md):** the original proposal for this dissertation
- **[CS7NS5 security and privacy assessment](../CS7NS5%20-%20Security-and-Privacy/README.md):** a threat model and privacy analysis of this research

## Folder structure

```text
CS7092 - Dissertation/
├── README.md
├── PROVENANCE.md
├── assets/
│   └── swap-test-heatmap.png
├── Fairness-and-Robustness-in-Risk-Detection-Models.pdf
└── Dissertation-Presentation.pdf
```

---

## Academic context

**Module:** CS7092 · Dissertation  
**Institution:** Trinity College Dublin  
**Programme:** Integrated Master's in Computer Science  
**Academic Year:** 2025–2026  
**Level:** Year 5

Individual research, supervised by Associate Professor Eoin Delaney. Benchmark datasets and model weights are not redistributed here; the [source repository](https://github.com/leahweldon/mscs-dissertation-fairness-robustness) documents how to obtain them.

For further details, see [Provenance and attribution](PROVENANCE.md).

---

<sub>[← Back to Year 5](../README.md) · [All years](../../../README.md)</sub>
