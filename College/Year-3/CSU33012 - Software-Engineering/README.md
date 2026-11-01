
# CSU33012 – Software Engineering

Coursework completed for **CSU33012 – Software Engineering** during Year 3 of Computer Science at **Trinity College Dublin**.

## Overview

This module explored the principles and practices of software engineering, combining practical Java development with approaches to software architecture, service integration, testing and collaborative project development.

The individual coursework focused on building web services with **Java and Spring Boot**, progressing from simple REST endpoints to stateful services, persistence-backed applications and integration with external APIs.

The module also included a collaborative group project, **Melody Masters**, developed by Group 30 as a browser-based music-guessing-game prototype.

This repository preserves the individual coursework implementations, associated tests, Maven configurations and the recovered group-project artifacts. Each component is documented separately to distinguish original implementations, development snapshots, starter infrastructure and retrospective archival documentation.

## Topics Covered

- Software engineering principles and development processes
- Software architecture and modular application design
- Java application development
- Client-server architecture and web services
- RESTful API design and HTTP request handling
- Spring Boot and Spring MVC
- JSON request and response processing
- Data transfer objects and domain modelling
- Application controllers and service layers
- Persistence with Spring Data JPA
- In-memory databases and repository abstractions
- External REST API integration
- API response deserialisation and data transformation
- Automated testing with JUnit and Spring Boot Test
- Mocking and integration testing
- Maven project management
- Frontend development with React
- Component-based user interface design
- Client-side state and navigation
- Collaborative software development and version control

## Technology

| Category | Technologies |
|---|---|
| Backend Development | Java 17, Spring Boot, Spring MVC |
| API Development | REST, HTTP, JSON |
| Persistence | Spring Data JPA, H2 |
| External Integration | Spring `RestTemplate`, REST Countries API |
| Frontend Development | React, JavaScript, JSX, HTML, CSS |
| Testing | JUnit, Spring Boot Test, Mockito, React testing scaffold |
| Build Tools | Maven, npm, Create React App |
| Version Control | Git, GitLab (original coursework environment) |

Technologies vary between applications.

## Repository Contents

The module is organised into two main sections:

| Section | Contents |
|---|---|
| [Individual Assignments](Assignments/README.md) | Four Java/Spring Boot coursework applications covering microservices and external service integration |
| [Group Project – Melody Masters](Group-Project/README.md) | Group 30 music-guessing-game prototype, frontend development snapshots, backend scaffold and visual evidence |

### Assignment 01 - Microservices

The first assignment introduced web-service development using Java and Spring Boot through three separate applications.

The coursework progresses from simple HTTP interactions to stateful request handling and persistence-backed services.

| Application | Focus | Source |
|---|---|---|
| **Hello World** | Basic REST endpoints and controller testing | [`helloworld/`](Assignments/Assignment-01-Microservices/helloworld/README.md) |
| **Name List** | Stateful HTTP operations, JSON requests, name management and validation | [`namelist/`](Assignments/Assignment-01-Microservices/namelist/README.md) |
| **Social** | Domain entities, Spring Data repositories, service logic and H2 persistence | [`social/`](Assignments/Assignment-01-Microservices/social/README.md) |

#### Hello World

The `helloworld` application introduces the Spring Boot application lifecycle and REST controller design.

Its controller provides simple HTTP endpoints, including `/hello` and `/howareyou`.

The application demonstrates:

- Configuring a Spring Boot application.
- Implementing HTTP endpoints with Spring MVC.
- Returning responses through controller methods.
- Structuring a Maven-based Java application.
- Testing web endpoints using Spring Boot's testing framework.

#### Name List

The `namelist` application extends the basic web-service model to support interactions with a collection of names.

It explores:

- Handling multiple HTTP operations.
- Processing JSON request data.
- Using data transfer objects.
- Managing application state.
- Adding and retrieving names.
- Duplicate handling and sorted output.
- Resetting stored values.
- Testing controller behaviour and request validation.

#### Social

The `social` application introduces a persistence-backed application structure.

Its original source includes a message domain model, repository abstraction and service layer, with configuration for an in-memory H2 database.

The project explores:

- Modelling domain entities.
- Mapping Java objects to persistent records.
- Using Spring Data JPA repositories.
- Separating persistence and service responsibilities.
- Testing repository behaviour.
- Mocking repository interactions.
- Working with REST-oriented persistence interfaces.

**Assignment documentation:** [Assignment 01 – Microservices](Assignments/Assignment-01-Microservices/README.md)

### Assignment 02 - External Services

The second assignment extends Spring Boot development through integration with an external web API.

The `countryinfo` application retrieves country information from the REST Countries service and exposes operations through its own HTTP endpoints.

The implementation contains a controller, a service layer and typed Java domain classes for representing externally supplied country data.

The coursework explores:

- Consuming third-party REST APIs.
- Sending HTTP requests with `RestTemplate`.
- Deserialising JSON into Java domain objects.
- Separating external service communication from HTTP controller logic.
- Handling HTTP responses and status codes.
- Retrieving country details and related geographic information.
- Working with country names, translations, flags and maps.
- Processing and sorting country information.
- Testing controller and service-related behaviour.

The application demonstrates how an independently developed backend service can consume, transform and expose information obtained from another system.

**Source:** [`countryinfo/`](Assignments/Assignment-02-External-Services/countryinfo/README.md)

**Assignment documentation:** [Assignment 02 – External Services](Assignments/Assignment-02-External-Services/README.md)

### Group Project - Melody Masters

**Melody Masters** was a collaborative software engineering project developed by **Group 30**.

The project explored a browser-based music-guessing game, with a React frontend and initial backend development using Spring Boot.

The retained material includes two frontend snapshots representing different stages of development, alongside a Java backend scaffold and a recovered interface screenshot.

**Modern playable remake (2026):** [Melody Masters standalone repository](https://github.com/leahweldon/Melody-Masters) · [Play online](https://leahweldon.github.io/Melody-Masters/). This is a separate, newly developed implementation inspired by the original group concept; it is not part of the historical Group 30 submission.

#### Project Concept

The concept involved a music-based game in which players would enter their names, interact with audio clips, submit guesses and view scores.

The preserved source demonstrates development towards this experience, including:

- A styled landing screen.
- A player name-entry interface.
- Client-side navigation between views.
- Audio-player and answer-entry components in the later snapshot.
- An initial scoring routine.
- A leaderboard component with sample scores.

#### Development and Architecture

The frontend was developed using React, with individual components for the game's screens.

The archived project contains:

| Component | Description |
|---|---|
| [Original Submission](Group-Project/Original-Submission/frontend/README.md) | Earlier React snapshot containing the landing and player-name screens |
| [Development Snapshot](Group-Project/Development-Snapshot/frontend/README.md) | Expanded interface with audio-player and leaderboard components |
| [Backend Prototype](Group-Project/Backend-Prototype/README.md) | Initial Java 17 / Spring Boot 3.1.5 project scaffold |
| [Interface Evidence](Group-Project/Evidence/Melody-Masters-Interface.png) | Screenshot preserved from the original project archive |

#### Interface

![Melody Masters interface](Group-Project/Evidence/Melody-Masters-Interface.png)

*Recovered interface evidence from the Group 30 project archive.*

#### Project Limitations

The later React snapshot includes an audio-player component referencing a local recording that is not redistributed in this archive.

**Full project documentation:** [Melody Masters – Group 30](Group-Project/README.md)

## Academic Context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** CSU33012 – Software Engineering  
**Academic Year:** 2023–2024  
**Year:** 3

The individual assignments and collaborative project formed part of the practical software engineering coursework undertaken during the academic year.

## Archive Note

This repository preserves original coursework recovered from local project archives and the associated academic development materials.

The individual assignment source files, tests and Maven project structures are retained alongside retrospective documentation explaining their purpose and organisation.

For the group project, the archived application source is preserved without modifying its implementation. Two distinct frontend snapshots are retained to reflect the recovered development history.

Generated dependency directories, compiled outputs, local Git metadata and unrelated third-party example applications have been excluded. Generic Create React App and Spring Initializr documentation has been replaced with project-specific READMEs.

Some integrations, including the external REST Countries API, may behave differently from their 2023 versions.

Melody Masters represents collaborative Group 30 work and should not be interpreted as an individually authored application.

---

> This repository is maintained as a personal academic archive of software engineering coursework completed at Trinity College Dublin.
