# Narrative planning map

This diagram summarises routes found in the **story design documents**. It is an editorial aid for navigating the archived material, **not** an automatically extracted graph of the final compiled game. Some proposed scenes or relationships may differ from what was implemented.

```mermaid
flowchart TD
    A[Awakening: central chamber] --> B{Opening choice}
    B --> C[Discover a key]
    B --> D[Interact with podium]
    C --> E[Locked door and hidden compartment]
    E --> F[Map and cryptic note]
    F --> G[Hidden archive and new trials]
    D --> H{Choose a trial}
    H --> I[Labyrinth]
    H --> J[Arena debate]
    I --> K{Navigation or shortcut}
    K --> L[Riddles and puzzles]
    K --> M[Shortcut outcome]
    J --> N[Debate preparation and audience]
    G --> O[Forest and shadows]
    O --> P[Find the glowing orb]
    P --> Q[Explore ruins and temple]
    L --> R[Return to chamber or new choices]
    M --> R
    N --> R
    Q --> S[Alternative routes and outcomes]
    R --> S
```

### Design principles illustrated

**Choice and agency:** early decisions alter the available route and may reveal hidden pathways. **Persistent items:** the key, holographic map, cryptic note and orb are used as narrative devices and potential interaction gates. **Replayability:** different branches were intended to reward exploration. **Reflection:** debates, puzzles and choice consequences relate to the elective's themes of engagement and digital experience design.

See [Selected narrative scenes](Story-Design/Selected-Narrative-Scenes.pdf) and the [original group report](Group-Report.pdf) for the underlying historical materials and limits of implementation.
