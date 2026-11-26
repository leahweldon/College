<sub>[← CSU33012 · Software Engineering](../../README.md) · [Year 3](../../../README.md)</sub>

# Melody Masters · Backend project

**CSU33012 · Software Engineering · Group 30 · 2023–24**
**Java 17 · Spring Boot 3.1.5 · Maven**

The group's Spring Boot backend project. It was set up for the game's API, but the project ended before any game endpoints were written, so it contains the generated application skeleton only.

## Files

- [`pom.xml`](pom.xml): Java 17, Spring Boot 3.1.5 and Maven configuration
- [`MusicGuessingGameApplication.java`](src/main/java/com/group30/musicguessinggame/MusicGuessingGameApplication.java): the Spring Boot entry point
- [`MusicGuessingGameApplicationTests.java`](src/test/java/com/group30/musicguessinggame/MusicGuessingGameApplicationTests.java): the generated context-load test

## Running it

```bash
./mvnw test
./mvnw spring-boot:run
```

Depending on your setup, you may need to configure or disable the unused starter dependencies in `pom.xml` before the app will start.

The source and Maven files are unchanged from the group's project; this README replaces the generated Spring Initializr `HELP.md`.

---

<sub>[← Back to Software Engineering](../../README.md) · [Year 3](../../../README.md)</sub>
