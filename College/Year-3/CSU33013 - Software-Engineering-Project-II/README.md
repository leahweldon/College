# CSU33013 – Software Engineering Project II

Coursework completed for **CSU33013 - Software Engineering Project II** during Year 3 of Computer Science at **Trinity College Dublin (2023–2024)**.

## Overview

Software Engineering Project II was an industry-sponsored, semester-long group project focused on delivering software through collaborative design, iterative development and practical engineering processes.

For this module, **Group 18** worked with **IBM** to develop **CodeCraft**, a web-based developer assistant that brought together multiple AI model integrations for code analysis, completion, generation and translation.

The team developed the application across four sprints, coordinating frontend, backend and AI integration work through GitHub, Scrum practices, code reviews, testing and continuous integration.

CodeCraft won **first place and the Industry Award at the 2024 Software Engineering Projects Showcase**, sponsored by Munich Re Automation Solutions. [Award announcement](https://www.linkedin.com/posts/munich-re-automation-solutions_congratulations-to-the-trinity-college-activity-7183824602916114433-FbLj)

**Project repositories:** [Portfolio fork](https://github.com/leahweldon/CodeCraft) · [Original Group 18 repository](https://github.com/TCD-SWENG-Group-18-2024/CodeCraft)

## Topics Covered

- Agile software development and Scrum
- Requirements gathering, scope definition and stakeholder communication
- User-centred interface design and frontend engineering
- Component-based development with React
- REST API integration and client–server communication
- Python web services with Flask
- Integration of language-model services for developer workflows
- User input validation, file upload and application state
- Git branching, collaborative development and code review
- Issue tracking, sprint planning and Kanban boards
- Automated testing and continuous integration
- Docker-based development and deployment workflows
- Team leadership, interdisciplinary collaboration and project delivery

## Technologies and Methods

| Area | Technologies and approaches |
|---|---|
| Frontend | React, JavaScript, HTML, CSS, Material UI |
| Backend | Python, Flask, REST APIs |
| AI integration | Language-model API integrations; the project explored OpenAI, Hugging Face and IBM watsonx.ai |
| Data and application state | SQLAlchemy-backed application components, local state and vector-database experimentation |
| Testing | React Testing Library, Jest, Python tests and GitHub Actions workflows |
| Delivery | Docker, Docker Compose, GitHub Actions |
| Project management | Agile/Scrum, sprint reviews, GitHub issues and Kanban planning |

The table describes technologies and methods used or investigated by the **group**, not components implemented individually by every team member.

## Repository Contents

| Material | Description | File |
|---|---|---|
| **Requirements and Sprint Documentation** | Collaborative project documentation covering scope, engineering decisions, team organisation, testing and sprint outcomes | [Group report](Project-Materials/Requirements-and-Sprint-Documentation.pdf) |
| **Group Presentation** | Presentation covering CodeCraft, team workflows, CI/CD and demonstrations | [Presentation](Project-Materials/Group-18-Presentation.pdf) |
| **Showcase Poster** | Original team poster describing the product, architecture, development process and contributors | [Poster](Project-Materials/Showcase-Poster.pdf) |
| **Frontend Development Walkthrough** | Historical screen recording of frontend source and development work | [Video](Project-Materials/Frontend-Development-Walkthrough.mp4) |
| **Individual Reflection** | My original reflective essay on frontend leadership, implementation and group collaboration | [Reflective essay](Individual-Work/Frontend-Leadership-Reflection.pdf) |
| **Application Source** | React frontend, Flask backend, automated tests and deployment configuration | [CodeCraft on GitHub](https://github.com/leahweldon/CodeCraft) |

## Project - CodeCraft

### Project Concept

CodeCraft was designed as an AI-assisted software development environment that gave developers a single interface for several common programming tasks:

- **Code analysis:** submit code and request explanatory or diagnostic feedback.
- **Code generation:** request code from a natural-language description.
- **Code completion:** obtain suggestions for incomplete code.
- **Code translation:** request equivalent code in another programming language.

The interface supported text and file-based submissions, model and use-case selection, and the display of responses from backend services. The original project also explored authentication, conversation history and additional personalisation features, with differing levels of completeness during the sprints.

### Design and Implementation

The team organised the application into a **React frontend** and **Flask backend**. The frontend managed navigation, forms, file submission, selectors, feedback display and user interactions. The backend handled HTTP requests and communication with supported AI services.

Development was coordinated through GitHub issues, branches and team workflows, with automated testing and Docker configuration forming part of the delivery process.

The [original group repository](https://github.com/TCD-SWENG-Group-18-2024/CodeCraft) preserves the shared implementation and commit history. My [personal fork](https://github.com/leahweldon/CodeCraft) presents the project in my technical portfolio while retaining its collaborative provenance.

### Development Process

The twelve-week project was organised around four sprints:

| Sprint | Focus |
|---|---|
| **Sprint 1** | Project foundations, requirements, team structure and initial prototypes |
| **Sprint 2** | Connecting core frontend, backend and AI workflows |
| **Sprint 3** | Expanding application functionality, authentication and interface integration |
| **Sprint 4** | Refinement, integration, testing, deployment and showcase preparation |

The detailed [requirements and sprint report](Project-Materials/Requirements-and-Sprint-Documentation.pdf) preserves the decisions, changing priorities and development progress recorded by the team during the project.

## My Contributions

I served as **frontend team lead** and later **frontend styling lead**, combining implementation with sprint coordination and cross-team collaboration.

My responsibilities included:

- **Frontend leadership:** coordinated tasks, supported teammates and organised regular frontend meetings and progress reviews.
- **UI development:** worked on React components, interface improvements and Material UI styling, including changes to the main submission experience.
- **Input workflows:** helped implement frontend functionality for code/file submission, use-case dropdowns and integration with backend responses.
- **Cross-team coordination:** worked with the backend and AI/API teams to align frontend behaviour with available endpoints and evolving requirements.
- **Planning and adaptation:** supported sprint planning, prioritisation, documentation and restructuring as team workloads shifted.
- **Testing and delivery:** contributed to the integration and testing of the frontend and preparation of the project showcase.

These contributions are documented in my [individual reflective essay](Individual-Work/Frontend-Leadership-Reflection.pdf) and the group sprint documentation. The wider application was **jointly developed by Group 18**; this section does not claim sole authorship of its features.

## Outcome and Recognition

In April 2024, **Group 18 received first place and the Industry Award** at Trinity College Dublin's Software Engineering Projects Showcase for CodeCraft. The award recognised the team's technical delivery, adaptability and collaboration. [Munich Re Automation Solutions' announcement](https://www.linkedin.com/posts/munich-re-automation-solutions_congratulations-to-the-trinity-college-activity-7183824602916114433-FbLj)

The project provided practical experience working with an industry client, developing across team boundaries and adapting a complex software scope to a fixed semester timeline.

## Academic Context and Attribution

**Institution:** Trinity College Dublin  
**Degree:** Computer Science  
**Academic year:** 2023–2024  
**Module:** CSU33013 – Software Engineering Project II  
**Project:** CodeCraft — Group 18  
**Industry partner:** IBM

This directory presents my own reflection alongside **group-authored** presentation and project documents. CodeCraft remains a collaborative project; its original source and commit history are linked above.

The application and documentation are preserved in their **2024 academic context**. Historical deployments, API credentials and third-party services are not represented as currently operational.

See [PROVENANCE.md](PROVENANCE.md) for authorship and source attribution.
