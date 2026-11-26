<sub>[← CS7NS5 · Security and Privacy](../README.md) · [Year 5](../../README.md)</sub>

# Assignment 01 · Dissertation Security & Privacy Assessment

**Individual coursework · CS7NS5 Security & Privacy · April 2026**

**[Read the report (PDF)](Fairness-and-Robustness-Security-and-Privacy-Assessment.pdf)**

## The brief

Document the security and privacy considerations of your own dissertation. Mine, [*Fairness and Robustness in Risk Detection Models*](https://github.com/leahweldon/mscs-dissertation-fairness-robustness), evaluates toxicity classifiers, the models platforms use to flag hate speech and harassment, for fairness across identity groups and robustness to adversarial rewording. That made it a natural fit: the robustness experiments are essentially attacks on a moderation system, and the fairness analysis depends on sensitive identity information.

## What the report covers

| Section | Question |
|---|---|
| **System context and threat model** | What are the assets, adversaries and trust boundaries in the research pipeline? |
| **Security** | How do evasion attacks, data poisoning, supply-chain compromise, public model weights and miscalibration threaten the system? |
| **Privacy** | What risks come from identity labels, training-data memorisation, third-party API calls and human annotation records? |
| **Regulation** | How do the GDPR, the EU AI Act and the Digital Services Act apply in research versus deployment? |
| **Privacy vs fairness** | How do you audit a model for group bias while minimising identity data? |
| **Mitigations** | Which safeguards does the dissertation already have, and what more would deployment need? |
| **Responsible disclosure** | How do you publish robustness findings without handing attackers a playbook? |

## Highlights

**A threat-to-mitigation map.** Each threat is matched against what the dissertation already does (local processing, group-level reporting, secrets kept out of source control, calibration analysis) and what a production deployment would add, such as pinned and checksummed model revisions, a DPIA, small-group suppression and human-review fallbacks.

**Research versus deployment.** The same classifier carries very different risk on public benchmark data than on live, identifiable user content. The report tracks how each concern changes between the two settings.

**The fairness–privacy trade-off.** Differential privacy and data minimisation protect individuals but can make discrimination harder to detect, and can hurt accuracy unevenly across groups. The report argues for deliberate design choices rather than treating it as either/or.

## Skills demonstrated

Threat modelling · adversarial machine learning · ML supply-chain security · privacy risk analysis · GDPR, EU AI Act and DSA · responsible disclosure · technical writing (LaTeX)

---

<sub>[← Back to Security and Privacy](../README.md) · [Year 5](../../README.md)</sub>
