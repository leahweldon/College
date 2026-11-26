<sub>[← CSU33012 · Software Engineering](../../README.md) · [Year 3](../../../README.md)</sub>

# Assignment 01 · Microservices

**CSU33012 · Software Engineering · Trinity College Dublin · Year 3 · 2023–24**
**Java 17 · Spring Boot · Spring Data JPA · H2 · JUnit**

Three small Spring Boot services covering HTTP APIs, request handling, persistence and automated tests.

| Application | Focus | What it does |
|---|---|---|
| [`helloworld/`](helloworld/README.md) | Basic HTTP endpoints | A REST controller answering `/hello` and `/howareyou`, with integration tests |
| [`namelist/`](namelist/README.md) | Stateful REST interactions | Adds names, rejects duplicates, returns them sorted, and resets the list |
| [`social/`](social/README.md) | Persistence | A JPA `Message` entity with a repository, a service layer, an in-memory H2 database and repository tests |

Each project includes its `pom.xml`, Maven wrapper, `src/main` code and `src/test` tests.

## Concepts

- Spring Boot project structure with Maven
- Spring MVC controllers, HTTP methods and status codes
- JSON request bodies and data transfer objects
- Spring Data repositories and in-memory H2 persistence
- JUnit and Spring Boot tests, including mocked repositories

---

<sub>[← Back to Software Engineering](../../README.md) · [Year 3](../../../README.md)</sub>
