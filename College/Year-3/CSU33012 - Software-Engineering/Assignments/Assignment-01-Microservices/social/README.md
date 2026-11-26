<sub>[← CSU33012 · Software Engineering](../../../README.md) · [Year 3](../../../../README.md)</sub>

# Social · Spring Data REST and persistence

**CSU33012 · Software Engineering · Assignment 01 · 2023–24**
**Java 17 · Spring Boot · Spring Data JPA · Spring Data REST · H2**

A persistence-backed API built on a JPA `Message` entity, a Spring Data `CrudRepository`, a small service layer and an in-memory H2 database. The app seeds sample messages at start-up, and Spring Data REST exposes the repository as HTTP endpoints.

## How it works

| Part | Purpose |
|---|---|
| Spring Data REST repository | Exposes create, read, update and delete operations for `Message` entities under `/messages` |
| Seed data | Creates sample messages with keys `a`, `ab` and `xyz` at start-up |
| Tests | Cover the repository with mocks and over HTTP |

## Source layout

- `src/main/java/.../domain/Message.java`: the JPA entity
- `src/main/java/.../repo/MessageRepository.java`: the Spring Data repository
- `src/main/java/.../service/MessageService.java`: message creation and seeding
- `src/main/java/.../SocialApplication.java`: the entry point
- `src/test/java/`: mocking and HTTP repository tests
- `src/main/resources/application.properties`: the local H2 configuration

The H2 database is in-memory and for development only: the credentials in `application.properties` (`sa` / `password`) are H2's standard local defaults, and the H2 console and SQL logging are switched on for debugging.

## Running it

From this folder, with Java 17 installed:

```sh
./mvnw spring-boot:run   # start the service
./mvnw test              # run the tests
```

On Windows, use `mvnw.cmd`.

---

<sub>[← Back to Software Engineering](../../../README.md) · [Year 3](../../../../README.md)</sub>
