<sub>[← CS7IS5 · Adaptive Applications](../README.md) · [Year 5](../../README.md)</sub>

# Assignment 03 · Individual Research Paper

**Individual coursework · CS7IS5 · April 2026**

**[Read the paper (PDF)](Scrutability-in-LLM-Personalisation.pdf)**

### Scrutability and User Control in LLM-Driven Personalisation: A Review of Challenges and Emerging Approaches

Large language models now generate explanations, build user profiles and drive whole personalised experiences. The adaptive systems literature has long held that users should be able to inspect and change how a system models them. This paper asks whether LLM-driven personalisation lives up to that principle.

It reviews six recent papers from UMAP, CHI, SIGIR and TheWebConf (2024–2025) and maps each one onto Kay's scrutability chain (visibility, understanding, reflection, control). It also rates how far each system's explanations are grounded in its actual reasoning.

## Papers reviewed

| Approach | Venue | Highest Kay stage | Grounding | Role of the LLM |
|---|---|---|---|---|
| Lubos et al. | UMAP '24 | Visibility | Low | Explanation generation |
| G-Refer | TheWebConf '25 | Understanding | High | Grounded explanation |
| LAPS (Joko et al.) | SIGIR '24 | Reflection | Medium | Preference elicitation |
| User-LLM | TheWebConf '25 | None | N/A | User embedding |
| Li et al. | CHI '25 | Visibility | Medium | Adaptive analysis |
| Jiang et al. | TheWebConf '25 | N/A | N/A | Evaluation framework |

## Key arguments

**Explanation is not scrutability.** Fluent natural-language explanations help users understand a single decision. Scrutability means being able to inspect and edit the model behind every decision. No reviewed system goes beyond the Reflection stage, and most do not reach Understanding.

**Performance and transparency still trade off.** User-LLM gets the largest efficiency gains by compressing user histories into dense embeddings that no one can read. G-Refer gives up some efficiency to ground its explanations in evidence that can be retrieved.

**User control is largely unaddressed.** None of the six systems lets users directly change how the LLM models them. LAPS comes closest: preferences shaped through dialogue are extracted as explicit statements.

**Reliability comes before trust.** Hallucinated items and candidate position bias mean that even a fully transparent system could expose reasoning users should not trust.

## Directions proposed

- **Hybrid architectures:** an explicit, inspectable preference layer alongside LLM generation, building on the narrative approach's separation of strategy from content.
- **Progressive scrutability:** designing deliberately for each stage of Kay's chain, from explanations to editable preferences.
- **Evaluation beyond utility:** measuring user understanding, trust calibration and controllability as well as accuracy.

The paper connects to [Clarity Layer](../01-Clarity-Layer/README.md), which chose a rule-based engine and an editable user model for exactly these reasons.

---

<sub>[← Back to Adaptive Applications](../README.md) · [Year 5](../../README.md)</sub>
