# Assignment 01 – Microservices

**CSU33012 – Software Engineering | Trinity College Dublin | 2023–2024**

## Overview

This assignment contains three original Java/Spring Boot coursework applications developed to explore HTTP APIs, service design, request handling, persistence, and automated tests.

| Application | Focus | Selected implementation |
|---|---|---|
| [`helloworld/`](helloworld/) | Basic HTTP endpoints | A REST controller responding to `/hello` and `/howareyou`, with integration tests |
| [`namelist/`](namelist/) | Stateful REST interactions | Name addition, retrieval, duplicate handling, sorted output, and reset endpoints |
| [`social/`](social/) | Persistence-backed service | Spring Data/JPA message entity, repository, service, in-memory H2 configuration, and repository-focused tests |

Each project retains its original `pom.xml`, Java `src/main` implementation, relevant `src/test` files and project configuration. The small Maven-wrapper bootstrap files are also retained where present.

## Technical Context

- Java 17 and Spring Boot/Maven project structure
- Spring MVC controllers, HTTP verbs and responses
- JSON request bodies and data transfer objects
- JPA/Spring Data repository concepts and in-memory H2 persistence
- JUnit/Spring Boot tests, including repository mocking and REST-related tests

## Archive Note

Generated build output (`target/`), local IDE state and Git metadata were excluded from the curated GitHub upload. Original GitLab-generated README boilerplate was omitted and replaced by this archive overview.
