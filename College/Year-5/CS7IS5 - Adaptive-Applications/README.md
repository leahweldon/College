<sub>[← Year 5](../README.md) · [All years](../../../README.md)</sub>

# CS7IS5 · Adaptive Applications

**Trinity College Dublin · Year 5 · 2025–26**  

**User Modelling · Adaptive Presentation · Scrutability · React · TypeScript · Human-Centred AI**

How can software personalise itself to a user without becoming a black box?

This module covered user modelling, content adaptation, scrutability and the ethics of personalisation. Its centrepiece was a five-person project to design and build an adaptive application, followed by an individual critical reflection on the design decisions behind it and an individual research paper on scrutability in LLM-driven personalisation.

---

## Featured project: Clarity Layer

[![Clarity Layer onboarding with bionic-reading preview and persona presets](assets/onboarding.png)](https://github.com/leahweldon/Clarity-Layer)

### An adaptive reading workspace that explains every change it makes

**Clarity Layer** (Team Kojack) adapts how documents are presented, through chunking, bionic reading, glossary support and typography, based on the reader's explicit preferences and simple behavioural signals such as rereading and long pauses. Every adaptation is logged in plain language, attributed to the trigger that caused it, and reversible from a dedicated scrutability panel.

- A **three-layer user model** separating what the reader chose from what the system inferred
- **Persona presets** (Default, ADHD Focus, Dyslexia Support, Visual Impairment) to solve cold start, all fully editable
- A **rule-based adaptation engine**, chosen over machine learning so every decision can be explained
- **Scenario-based evaluation:** prompts triggered correctly in 5 of 5 scenarios, and all 4 presets applied correctly

Built with React 19, TypeScript, Vite, Tailwind CSS, shadcn/ui and Clerk.

**[Try the live demo](https://leahweldon.github.io/Clarity-Layer/)** · **[Explore Clarity Layer on GitHub](https://github.com/leahweldon/Clarity-Layer)** · **[Read the final report](01-Clarity-Layer/Clarity-Layer-Final-Report.pdf)** · **[View the presentation](01-Clarity-Layer/Clarity-Layer-Presentation.pdf)**

## My contribution

The concept came from my own reading needs, and I argued early for the transparent, rule-based design. I set up the repository and built the front-end proof of concept the team developed on (onboarding, document input, the reading workspace and the scrutability side panel), then refined the reader layout, progress tracking and theming. My [individual reflection](02-Individual-Reflection/README.md) critically evaluates the design, and my [research paper](03-Research-Paper/README.md) reviews how recent LLM-driven personalisation measures up to the same scrutability principles.

Team Kojack: **Tanmay Birari, Liam Byrne, Petra Marcokova (team lead), Martha Ryan and Leah Weldon**. See the [contributions record](https://github.com/leahweldon/Clarity-Layer/blob/main/CONTRIBUTIONS.md).

---

## Coursework

| Assignment | Focus | Deliverables |
|---|---|---|
| **[01 - Clarity Layer](01-Clarity-Layer/README.md)** | Group project: user model, adaptive engine, scrutability, implementation and evaluation | [Final report](01-Clarity-Layer/Clarity-Layer-Final-Report.pdf) · [Presentation](01-Clarity-Layer/Clarity-Layer-Presentation.pdf) · [Project outline](01-Clarity-Layer/Clarity-Layer-Project-Outline.pdf) · [Source code](https://github.com/leahweldon/Clarity-Layer) |
| **[02 - Individual Reflection](02-Individual-Reflection/README.md)** | Critical evaluation of Clarity Layer through user modelling, scrutability and adaptation theory | [Reflection paper](02-Individual-Reflection/Clarity-Layer-Individual-Reflection.pdf) |
| **[03 - Research Paper](03-Research-Paper/README.md)** | Review of scrutability and user control in LLM-driven personalisation across six papers from UMAP, CHI, SIGIR and TheWebConf | [Paper](03-Research-Paper/Scrutability-in-LLM-Personalisation.pdf) |

---

## Methods and skills

| Area | Topics covered |
|---|---|
| **User modelling** | Explicit vs implicit modelling, layered models, stereotypes and overlays, the cold-start problem |
| **Adaptation** | Adaptive presentation (Brusilovsky's taxonomy), conditional text, rule-based adaptation engines |
| **Scrutability** | Inspectable user models, explanation logs, user override and control |
| **Ethics** | Transparency, privacy-preserving session modelling, deficit-based framing of stereotypes |
| **Engineering** | React 19, TypeScript, Vite, Tailwind CSS, shadcn/ui, Clerk authentication, React Context state |
| **Team practice** | Agile delivery, Jira, feature branches and pull requests, scenario-based evaluation |

## Folder structure

```text
CS7IS5 - Adaptive-Applications/
├── README.md
├── PROVENANCE.md
├── assets/
├── 01-Clarity-Layer/
│   ├── README.md
│   ├── Clarity-Layer-Final-Report.pdf
│   ├── Clarity-Layer-Presentation.pdf
│   └── Clarity-Layer-Project-Outline.pdf
├── 02-Individual-Reflection/
│   ├── README.md
│   └── Clarity-Layer-Individual-Reflection.pdf
└── 03-Research-Paper/
    ├── README.md
    └── Scrutability-in-LLM-Personalisation.pdf
```

---

## Academic context

**Module:** CS7IS5 · Adaptive Applications  
**Institution:** Trinity College Dublin  
**Programme:** Integrated Master's in Computer Science  
**Academic Year:** 2025–2026  
**Level:** Year 5

Assignment 1 is a five-person group project, with all contributors credited. Assignments 2 and 3 are individual work. Lecture material, case studies, assigned readings and other teams' projects are not included.

For further details, see [Provenance and attribution](PROVENANCE.md).

---

<sub>[← Back to Year 5](../README.md) · [All years](../../../README.md)</sub>
