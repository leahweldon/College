# Social — Spring Data REST and Persistence

**CSU33012 – Software Engineering · Trinity College Dublin · 2023–2024**

## Overview

This assignment explores persistence-backed HTTP APIs using a JPA `Message` entity, a Spring Data `CrudRepository`, a small service layer and an in-memory H2 database. The application seeds sample messages on startup and uses Spring Data REST to expose repository operations.

## API and behaviour

| Interface | Purpose |
|---|---|
| Spring Data REST repository | Exposes persistence operations for `Message` entities (typically under `/messages`) |
| Seed data | Creates sample keys `a`, `ab`, and `xyz` at startup |
| Included tests | Exercise repository behaviour and REST interactions |

## Source layout

- `src/main/java/.../domain/Message.java` — JPA entity and fields
- `src/main/java/.../repo/MessageRepository.java` — Spring Data repository
- `src/main/java/.../service/MessageService.java` — message creation and database seeding
- `src/main/java/.../SocialApplication.java` — application entry point
- `src/test/java/` — preserved mocking and HTTP repository tests
- `src/main/resources/application.properties` — original local H2 configuration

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

The application uses a local **in-memory H2 development database**. `application.properties` contains only example H2 credentials (`sa` / `password`); these must not be reused for any real database. The H2 console and SQL logging are development settings. Test data and state may affect repeatability.

## Historical archive and verification

Some initial structure and tests may have been supplied as part of the teaching materials.

Running locally requires Java 17 or compatible tooling, Maven dependencies, and an appropriate network connection for any external services.
