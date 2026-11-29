<sub>[← CS7IS5 · Adaptive Applications](../README.md) · [Year 5](../../README.md)</sub>

# Assignment 01 · Clarity Layer

**Team Kojack · Five-person group project · CS7IS5 · February–April 2026**

**[Source code on GitHub](https://github.com/leahweldon/Clarity-Layer)** · **[Final report (PDF)](Clarity-Layer-Final-Report.pdf)** · **[Presentation (PDF)](Clarity-Layer-Presentation.pdf)** · **[Project outline (PDF)](Clarity-Layer-Project-Outline.pdf)**

![Clarity Layer onboarding](../assets/onboarding.png)

Most reading tools offer little beyond zoom and a dark mode. Clarity Layer is an adaptive reading workspace that adjusts how a document is presented based on what the reader asks for and how they actually read, while keeping every adaptation visible, explained and reversible.

## Design

**A three-layer user model.** A *preference* layer holds explicit choices (reading goal, support level, accessibility settings). An *inferred support* layer records sections that seemed difficult. A *session interaction* layer captures live signals such as scroll-backs, pauses and feature use. Keeping these apart lets the interface always distinguish what the reader chose from what the system guessed.

**Interpretable signals.** A scroll-back of more than 60px counts as a reread and three minutes of inactivity as a long pause. Suggestions wait for 30 seconds of reading, follow a fixed priority order and respect cooldowns tied to the chosen support level.

**Rule-based by design.** The adaptation engine uses transparent rules rather than machine learning, so every prompt traces back to a specific trigger in the *Why* log.

**Scrutability panel.** *Your Model* shows what the system believes, *Why* logs every adaptation as info, suggestion or auto, and *Controls* lets the reader override, disable or lock anything.

## Evaluation

The team evaluated the prototype against four goals (adaptivity, scrutability, user control and accessibility) through five scenarios:

| Measure | Result |
|---|---|
| Adaptive prompt trigger accuracy | 5 of 5 scenarios |
| User model update on accepting a prompt | Same render cycle |
| Persona presets applying correct configuration | 4 of 4 |
| Prompts suppressed by Layout Lock | 100% |

Informal feedback suggested chunking made dense passages easier to follow, and one tester found the *Why* tab revealed a rereading habit they hadn't noticed.

## My contribution

I set up the repository and built the front-end proof of concept (Vite, React, TypeScript and shadcn/ui) that the team developed the app from: onboarding, document input, the reading workspace and the scrutability side panel. I then refined the reader layout, reading progress and theming, and wrote the project README.

## Team

Tanmay Birari · Liam Byrne · Petra Marcokova (team lead) · Martha Ryan · Leah Weldon. See the [contributions record](https://github.com/leahweldon/Clarity-Layer/blob/main/CONTRIBUTIONS.md) for each member's role.

---

<sub>[← Back to Adaptive Applications](../README.md) · [Year 5](../../README.md)</sub>
