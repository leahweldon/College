<sub>[← Year 2](../README.md) · [All years](../../../README.md)</sub>

# CSU22013 · Software Engineering Project I

**Trinity College Dublin · Year 2 · 2022–23**  
**React · Flask · MongoDB · Unity VR · Git · industry client**

## Overview

Software Engineering Project I introduced the practical principles of software engineering through collaborative development, project planning, version control and the delivery of a software system for an external industry client.

The module emphasised the software development lifecycle, including requirements analysis, iterative development, teamwork, Agile methodologies, testing, documentation and professional communication.

The principal project involved developing a **virtual reality analytics platform for Mersus Technologies**, an Irish company specialising in VR-based training solutions.

Working as part of a multidisciplinary student team, the project investigated how user interactions within a virtual environment could be recorded, processed and presented through a web-based analytics dashboard.

The system combined a Unity-based virtual reality application with backend data processing and a React frontend, enabling the visualisation of measurements captured during simulated training sessions.

My primary responsibility was **frontend development**, contributing to the React dashboard, user interface components, application styling, navigation and the visual presentation of hand-position data.

Alongside the group project, the module included introductory exercises in Git, branching and collaborative development workflows.

The industry project's source code stays private under the client's confidentiality agreement, so this page describes the system and my contribution; the Git exercises are included in full.

## Topics covered

- Software engineering principles and practices
- Software development lifecycle
- Requirements gathering and analysis
- Functional and non-functional requirements
- Agile software development
- Scrum methodology
- Sprint planning and iterative delivery
- Product backlogs and task prioritisation
- Collaborative development using Git and GitHub
- Branching, merging and version control workflows
- Pull requests and code reviews
- Frontend web application development
- React component-based architecture
- JavaScript, HTML and CSS
- User interface design and usability
- Dashboard development and data visualisation
- Frontend and backend integration
- REST API architecture
- Backend development with Python and Flask
- Database integration using MongoDB
- Virtual reality application development using Unity
- Capturing and processing data from VR interactions
- Software testing and debugging
- Continuous integration concepts
- Technical documentation and project reporting
- Collaborative problem-solving and professional communication
- Industry collaboration and software delivery

## Technology

- **Frontend:** React, JavaScript, HTML and CSS
- **Backend:** Python and Flask
- **Database:** MongoDB
- **Virtual Reality:** Unity and Oculus Quest 2
- **VR Development:** Oculus Interaction SDK
- **Programming Languages:** JavaScript, Python, C# and Java
- **Version Control:** Git and GitHub
- **Development Environment:** Visual Studio Code
- **Project Management:** Agile and Scrum
- **Collaboration:** GitHub branches, pull requests, issues and code reviews
- **Data Exchange:** JSON and HTTP-based application interfaces

The technology listed above reflects the broader group project's architecture and the supporting coursework. Individual contributions were concentrated primarily on the frontend.

## Repository contents

### Version control exercises

The Week 3 exercise investigates Git branching and collaborative software development using a small Java arithmetic library.

It contains three snapshots, one for each branch of work.

| Exercise | Files | Description |
|---|---|---|
| **Development** | [ArithmeticLibrary.java](Exercises/Week-03-Git/development/ArithmeticLibrary.java) | Initial Java class structure |
| **Implement Addition** | [ArithmeticLibrary.java](Exercises/Week-03-Git/implement-addition/ArithmeticLibrary.java) | Arithmetic library containing an integer addition implementation |
| **Implement Subtraction** | [ArithmeticLibrary.java](Exercises/Week-03-Git/implement-subtraction/ArithmeticLibrary.java) | Arithmetic library containing an integer subtraction implementation |

These files illustrate the use of separate development branches to isolate changes before integration.

**Files:** [Week 3 – Git Exercise](Exercises/Week-03-Git/)

### Industry group project · Virtual reality analytics platform

The central software engineering project was developed by **Group 10** in collaboration with **Mersus Technologies**.

The project explored the collection, processing and visualisation of interaction data generated within a virtual reality environment.

The intended system consisted of three major components:

1. **VR Application:** A Unity-based environment capable of collecting information about user actions during a VR session.
2. **Backend and Data Processing:** A Python Flask application responsible for receiving, processing and storing session data, with MongoDB providing database functionality.
3. **Analytics Dashboard:** A React web application designed to display processed session data through an interactive interface and graphical visualisations.

The project aimed to make user behaviour within virtual environments easier to interpret, supporting the assessment of training activity and performance.

#### System architecture

The overall application followed a data processing pipeline:

```text
Virtual Reality Environment
        |
        v
Unity Application
        |
        v
User Interaction Data
        |
        v
Python Flask Backend
        |
        v
Data Processing and Storage
        |
        v
MongoDB Database
        |
        v
React Analytics Dashboard
```

The application was developed iteratively, with frontend, backend and Unity functionality progressing across separate branches before integration into the shared application.

#### Frontend development

My principal contributions focused on developing and refining the React frontend.

Work recorded in the original project Git history includes:

**Frontend Prototyping**

- Contributed the initial HTML and CSS frontend prototype.
- Uploaded early frontend development files.
- Supported the transition towards the React-based application.

**Contact Us Interface**

- Developed Contact Us components for the React application.
- Integrated contact functionality into the application structure.
- Updated navigation and supporting application dependencies.

**Dashboard Navigation and Styling**

- Contributed to sidebar and footer development.
- Updated application-level styling and colour schemes.
- Improved the appearance and layout of dashboard pages.

**Hand Position Analytics Interface**

- Modified the Hand Position page.
- Contributed changes to the associated 3D graph component.
- Refined layout and styling for the hand-position visualisation interface.

**Home Page Development**

- Updated homepage content.
- Contributed text and presentation improvements to the application landing page.

These contributions are supported by the original project commit history, including changes to:

- `React-App/src/pages/ContactForm.jsx`
- `React-App/src/pages/HandPosition.jsx`
- `React-App/src/components/HandPosition3dGraph.js`
- `React-App/src/pages/Home.jsx`
- `React-App/src/components/Sidebar.jsx`
- `React-App/src/App.css`

#### Collaborative development

The project followed an Agile development process involving sprint planning, task allocation, iterative implementation and integration testing.

The development workflow included:

- Dividing work across frontend, backend and VR development responsibilities.
- Maintaining feature branches for individual development tasks.
- Using GitHub to collaborate on a shared codebase.
- Integrating functionality into development branches.
- Testing and refining the combined application.
- Tracking project progress across multiple sprints.
- Preparing technical documentation and project deliverables.

The original repository contains the complete collaborative development history, including branches dedicated to dashboard components, backend services, Unity integration and testing.

#### Project repository and confidentiality

The complete application is in the client's private GitHub repository. The project was developed with an external company under a confidentiality agreement, so its source code, datasets and internal documents are not published here.

This README provides a high-level account of the academic work, system architecture and personally attributable contributions without distributing the original client project.

## Academic context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** CSU22013 · Software Engineering Project I  
**Academic Year:** 2022–2023  
**Year:** 2

---

<sub>[← Back to Year 2](../README.md) · [All years](../../../README.md)</sub>
