# Melody Masters — Backend Prototype

**Trinity College Dublin · CSU33012 Software Engineering · Group 30 · 2023–2024**

This directory preserves the group's **early Java/Spring Boot backend scaffold**. It documents an intended backend architecture, but the retained Java source contains no game-specific controllers, services, data models or REST API endpoints.

## Technology and files

- **Java 17**, **Spring Boot 3.1.5**, and **Maven**, as specified by [`pom.xml`](pom.xml).
- [`MusicGuessingGameApplication.java`](src/main/java/com/group30/musicguessinggame/MusicGuessingGameApplication.java) contains the generated Spring Boot entry point.
- [`MusicGuessingGameApplicationTests.java`](src/test/java/com/group30/musicguessinggame/MusicGuessingGameApplicationTests.java) is a generated context-load test.

## Build and startup status

The included Maven wrapper can normally be invoked from this folder with:

```bash
./mvnw test
./mvnw spring-boot:run
```

Additional setup or disabling unused integrations may be needed before the Spring application can start. There are no implemented game endpoints to exercise.

## Archive provenance

The Java source, Maven files and project configuration are unchanged. This retrospective README replaces the generated Spring Initializr `HELP.md`, which contained generic framework guides rather than project-specific documentation.

[Back to Melody Masters project overview](../README.md).
