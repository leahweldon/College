
# CSU2013 – Software Engineering Project I

Coursework completed for **CSU2013 – Software Engineering Project I** during Year 2 of Computer Science at **Trinity College Dublin**.

## Overview

Software Engineering Project I introduced the practical principles of software engineering through collaborative development, project planning, version control and the delivery of a software system for an external industry client.

The module emphasised the software development lifecycle, including requirements analysis, iterative development, teamwork, Agile methodologies, testing, documentation and professional communication.

The principal project involved developing a **virtual reality analytics platform for Mersus Technologies**, an Irish company specialising in VR-based training solutions.

Working as part of a multidisciplinary student team, the project investigated how user interactions within a virtual environment could be recorded, processed and presented through a web-based analytics dashboard.

The system combined a Unity-based virtual reality application with backend data processing and a React frontend, enabling the visualisation of measurements captured during simulated training sessions.

My primary responsibility was **frontend development**, contributing to the React dashboard, user interface components, application styling, navigation and the visual presentation of hand-position data.

Alongside the group project, the module included introductory exercises in Git, branching and collaborative development workflows.

This repository preserves the independently archivable coursework associated with the module. The complete industry group project, including its original development history, is maintained separately in a private repository.

## Topics Covered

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

## Repository Contents

### Version Control Exercises

The archived independent coursework includes a Week 3 exercise investigating Git branching and collaborative software development using a small Java arithmetic library.

The exercise preserves three original development snapshots corresponding to separate branches of work.

| Exercise | Files | Description |
|---|---|---|
| **Development** | [ArithmeticLibrary.java](Exercises/Week-03-Git/development/ArithmeticLibrary.java) | Initial Java class structure |
| **Implement Addition** | [ArithmeticLibrary.java](Exercises/Week-03-Git/implement-addition/ArithmeticLibrary.java) | Arithmetic library containing an integer addition implementation |
| **Implement Subtraction** | [ArithmeticLibrary.java](Exercises/Week-03-Git/implement-subtraction/ArithmeticLibrary.java) | Arithmetic library containing an integer subtraction implementation |

These files illustrate the use of separate development branches to isolate changes before integration.

The preserved files are historical exercise snapshots rather than a complete executable Java application or a reconstructed Git repository.

**Files:** [Week 3 – Git Exercise](Exercises/Week-03-Git/)

### Industry Group Project – Virtual Reality Analytics Platform

The central software engineering project was developed by **Group 10** in collaboration with **Mersus Technologies**.

The project explored the collection, processing and visualisation of interaction data generated within a virtual reality environment.

The intended system consisted of three major components:

1. **VR Application:** A Unity-based environment capable of collecting information about user actions during a VR session.
2. **Backend and Data Processing:** A Python Flask application responsible for receiving, processing and storing session data, with MongoDB providing database functionality.
3. **Analytics Dashboard:** A React web application designed to display processed session data through an interactive interface and graphical visualisations.

The project aimed to make user behaviour within virtual environments easier to interpret, supporting the assessment of training activity and performance.

#### System Architecture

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

#### Frontend Development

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

#### Collaborative Development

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

#### Project Repository and Confidentiality

The complete application is preserved in its original private GitHub repository:

`SimonMersus/TCD---Data-Recording`

As the project was developed in collaboration with an external company and involved a confidentiality undertaking, the original implementation, associated datasets and internal project documents are not reproduced in this public academic archive.

This README provides a high-level account of the academic work, system architecture and personally attributable contributions without distributing the original client project.

## Academic Context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** CSU2013 – Software Engineering Project I  
**Academic Year:** 2022–2023  
**Year:** 2

## Archive Note

This repository preserves the independently archivable coursework associated with CSU2013 – Software Engineering Project I.

The Week 3 Git exercise is retained in its original Java source-file structure, representing separate development and feature implementation snapshots.

The primary software engineering project was completed collaboratively with an external industry client. Its full source code, Git history, project documentation and development materials remain in the original private repository and supporting archive.

---

> This repository is maintained as a personal academic archive. The coursework reflects the software engineering principles, collaborative development practices and practical implementation experience explored during the module.
