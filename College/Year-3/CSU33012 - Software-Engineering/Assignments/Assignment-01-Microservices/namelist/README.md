# Name List — Stateful Spring Boot REST Service

**CSU33012 – Software Engineering · Trinity College Dublin · 2023–2024**

## Overview

This microservice maintains a list of names in memory and provides HTTP operations to add names, retrieve a sorted list and reset its contents. It illustrates JSON request bodies, DTOs, validation, HTTP status codes and stateful controller behaviour.

## API and behaviour

| Method | Path | Behaviour |
|---|---|---|
| `POST` | `/names` | Adds a nonblank, nonduplicate name supplied as JSON, e.g. `{"name":"Robin"}` |
| `GET` | `/names` | Returns the alphabetically sorted names as comma-separated text |
| `GET` | `/reset` | Clears the list |

## Source layout

- `src/main/java/.../controller/NamelistController.java` — HTTP request handlers
- `src/main/java/.../dto/NameDto.java` — input DTO
- `src/test/java/` — preserved controller and application tests
- `pom.xml` — Maven/Spring Boot configuration

## Local development

From this application's directory, with Java 17 available:

```sh
./mvnw spring-boot:run
```

Run the included tests with:

```sh
./mvnw test
```

On Windows, use `mvnw.cmd` instead. Commands document the intended Maven workflow.

## Notes and limitations

The list is stored in application memory rather than persistent storage and will reset on restart. The preserved controller uses `GET /reset` for a state-changing action; this is historical coursework behaviour rather than a production REST recommendation.

## Historical archive and verification

Some initial structure and tests may have been supplied as part of the teaching materials.

Running locally requires Java 17 or compatible tooling, Maven dependencies, and an appropriate network connection for any external services.
