<sub>[← CS7IS5 · Adaptive Applications](../README.md) · [Year 5](../../README.md)</sub>

# Assignment 02 · Individual Project Reflection

**Individual coursework · CS7IS5 · April 2026**

**[Read the reflection (PDF)](Clarity-Layer-Individual-Reflection.pdf)**

A critical evaluation of [Clarity Layer](../01-Clarity-Layer/README.md) through three lenses from the module: user modelling, scrutability and user control, and adaptation techniques. It weighs each design decision against the course literature, including Brusilovsky, Kay, Sweller, and the ELEKTRA and CULTURA case studies.

## Key arguments

**Explicit and implicit modelling both fall short alone.** Readers can't always predict the support they'll need, but behavioural signals are ambiguous: during development, accumulated upward scrolling fired on ordinary navigation rather than genuine rereading. Clarity Layer combines the two, and keeps simple, explainable signals rather than trying to infer cognitive states.

**Stereotypes should be starting points, not labels.** Following Kay, presets only initialise the model and never lock a setting. The reflection also critiques the team's own design: naming presets after conditions risks a deficit-based framing, and organising them around reading contexts such as "deep study" would solve the cold-start problem without it.

**Scrutability is a chain, not a feature.** Visibility enables understanding, understanding enables reflection, and reflection enables meaningful control. The three side-panel views were built to mirror that chain. The reflection argues that a separate panel risks feeling like overhead, and proposes progressive disclosure: brief explanations surfacing in place, as adaptations happen.

**Transparent rules have a cost.** Rule-based adaptation makes every decision traceable, but rigid. The three-minute pause threshold, calibrated on a mid-length academic text, never fired on a short passage and fired too early on long ones. Thresholds would need to adapt themselves, while staying scrutable.

**What's missing.** Adaptive navigation support, cross-session learning, and empirical calibration of thresholds. The narrative approach to personalisation (guide, explore, suggest, reflect) is proposed as a route to adaptive navigation.

> In adaptive applications, explainability and reversibility are not optional refinements but core design requirements.

---

<sub>[← Back to Adaptive Applications](../README.md) · [Year 5](../../README.md)</sub>
