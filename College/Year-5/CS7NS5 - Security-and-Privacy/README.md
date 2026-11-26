<sub>[← Year 5](../README.md) · [All years](../../../README.md)</sub>

# CS7NS5 · Security and Privacy

**Trinity College Dublin · Year 5 · 2025–26**  

**Threat Modelling · Adversarial ML · Supply-Chain Security · Privacy Engineering · GDPR · EU AI Act**

What happens to an AI safety model when someone is actively trying to break it, and what privacy risks come with checking whether it's fair?

For this module's assignment, I turned a security and privacy lens on my own master's dissertation, [*Fairness and Robustness in Risk Detection Models*](https://github.com/leahweldon/mscs-dissertation-fairness-robustness). The result is a 15-page assessment covering threat modelling, adversarial machine learning, supply-chain risk, privacy, EU regulation and responsible disclosure.

**[Read the assessment (PDF)](01-Dissertation-Security-Privacy-Assessment/Fairness-and-Robustness-Security-and-Privacy-Assessment.pdf)** · **[Assignment overview](01-Dissertation-Security-Privacy-Assessment/README.md)** · **[Dissertation repository](https://github.com/leahweldon/mscs-dissertation-fairness-robustness)**

---

## The system under assessment

The dissertation evaluates four transformer-based toxicity classifiers (Granite Guardian HAP-38M, RoBERTa-toxicity, Detoxify-Unbiased and Toxic-BERT) across six public benchmark datasets, testing them for fairness across identity groups, robustness to paraphrase and semantic attacks, and calibration.

That pipeline has several trust boundaries, each one a place where security or privacy can fail:

```mermaid
flowchart LR
    A[Public benchmark datasets] --> B[Local research pipeline]
    M[Published model weights] --> B
    B --> F[Fairness and calibration evaluation]
    B --> R[Adversarial robustness testing]
    R -. Benchmark text for paraphrasing .-> API[Third-party LLM API]
    R --> H[Human annotation]
    F --> O[Research findings]
    H --> O
```

The assets at risk are model and dataset integrity, the validity of the results, API credentials, identity-related metadata and annotation records. The adversaries range from users trying to slip harmful content past a classifier, to attackers poisoning public training data or tampering with model weights and dependencies.

## Threats and mitigations

| Threat | Risk | Recommended controls |
|---|---|---|
| **Adversarial evasion** | Meaning-preserving paraphrases and semantic reframing let harmful text evade detection | Adversarial training, continuous red-teaming, threshold review, semantic-aware defences |
| **Data poisoning** | Malicious examples in public training corpora undermine model behaviour | Provenance auditing, training-data validation, backdoor detection |
| **Supply-chain compromise** | Tampered model weights or packages invalidate results and models | Pinned model revisions, checksum verification, locked dependencies, SBOM and vulnerability scanning |
| **White-box misuse** | Public weights let attackers probe blind spots offline | Careful release of attack details, layered deployment controls, abuse monitoring |
| **Calibration failure** | Over- or under-confident scores turn model errors into bad moderation decisions | Calibrated scores, per-use-case thresholds, human-review fallback |
| **Identity-related data** | Fairness audits need group information that carries privacy risk | DPIA for production use, access controls, retention limits, small-group suppression |
| **Third-party API exposure** | Text sent to an external LLM leaves the research boundary | Data-processing agreements, minimisation, local alternatives |
| **Annotation records** | Human judgements and repeated exposure to harmful text raise privacy and welfare issues | Identifier removal, restricted sharing, researcher welfare safeguards |

## Key arguments

1. **Robustness is a security property.** If a paraphrase can get harmful content past a moderation model, that's an attack surface. Robustness needs ongoing red-teaming, not a one-off benchmark score.
2. **Fairness and privacy pull in opposite directions.** You can't audit a model for group disparities without some identity information, but collecting it creates exactly the risk privacy principles try to avoid. The answer is careful design (local processing, group-level reporting, retention limits), not choosing one over the other.
3. **The risks grow sharply in deployment.** A research pipeline on public data is relatively low-risk. The same classifiers applied to live, identifiable user content bring in the GDPR, the EU AI Act and the Digital Services Act in a much more direct way.
4. **Publishing robustness research is dual-use.** The assessment argues for publishing findings and methods clearly, while holding back reusable attack templates that add little scientific value.

---

## Coursework

| Assignment | Focus | Deliverable |
|---|---|---|
| **[01 - Dissertation Security & Privacy Assessment](01-Dissertation-Security-Privacy-Assessment/README.md)** | Threat modelling, adversarial ML, privacy, regulation and responsible disclosure | [15-page report](01-Dissertation-Security-Privacy-Assessment/Fairness-and-Robustness-Security-and-Privacy-Assessment.pdf) |

### Related work

- **[Dissertation: Fairness and Robustness in Risk Detection Models](https://github.com/leahweldon/mscs-dissertation-fairness-robustness):** the research this assessment examines
- **[CS7CS6 research plan](../CS7CS6%20-%20Research-and-Innovation-Methods/04-Individual-Research-Plan/README.md):** the original proposal for the dissertation

## Folder structure

```text
CS7NS5 - Security-and-Privacy/
├── README.md
├── PROVENANCE.md
└── 01-Dissertation-Security-Privacy-Assessment/
    ├── README.md
    └── Fairness-and-Robustness-Security-and-Privacy-Assessment.pdf
```

---

## Academic context

**Module:** CS7NS5 · Security and Privacy  
**Institution:** Trinity College Dublin  
**Programme:** Integrated Master's in Computer Science  
**Academic Year:** 2025–2026  
**Level:** Year 5

The assignment is individual work, submitted in April 2026. Lecture material, past papers and other course documents are not included.

For further details, see [Provenance and attribution](PROVENANCE.md).

---

<sub>[← Back to Year 5](../README.md) · [All years](../../../README.md)</sub>
