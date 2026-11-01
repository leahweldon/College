# Hello World — Spring Boot REST Service

**CSU33012 – Software Engineering · Trinity College Dublin · 2023–2024**

## Overview

The introductory microservice implements two HTTP GET endpoints using Spring MVC annotations and a `HelloController` class. It is a compact exercise in application bootstrapping, controllers and HTTP responses.

## API and behaviour

| Method | Path | Behaviour |
|---|---|---|
| `GET` | `/hello` | Returns `Hello, World!!!` |
| `GET` | `/howareyou` | Returns `Grand. How are you?` |

## Source layout

- `src/main/java/.../HelloworldApplication.java` — Spring Boot application entry point
- `src/main/java/.../controller/HelloController.java` — REST endpoint handlers
- `src/test/java/` — preserved application and controller tests
- `pom.xml` and `.mvn/` — Maven configuration and wrapper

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

The original `.gitlab-ci.yml` is included as evidence of the historical GitLab CI configuration. It is not a GitHub Actions workflow.

## Historical archive and verification

Some initial structure and tests may have been supplied as part of the teaching materials.

Running locally requires Java 17 or compatible tooling, Maven dependencies, and an appropriate network connection for any external services.
