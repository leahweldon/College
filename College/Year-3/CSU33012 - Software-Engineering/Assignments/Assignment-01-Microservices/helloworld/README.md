<sub>[← CSU33012 · Software Engineering](../../../README.md) · [Year 3](../../../../README.md)</sub>

# Hello World · Spring Boot REST service

**CSU33012 · Software Engineering · Assignment 01 · 2023–24**
**Java 17 · Spring Boot · Spring MVC**

The introductory microservice: two GET endpoints in a `HelloController`, covering application start-up, controllers and HTTP responses.

## Endpoints

| Method | Path | Response |
|---|---|---|
| `GET` | `/hello` | `Hello, World!!!` |
| `GET` | `/howareyou` | `Grand. How are you?` |

## Source layout

- `src/main/java/.../HelloworldApplication.java`: the Spring Boot entry point
- `src/main/java/.../controller/HelloController.java`: the endpoint handlers
- `src/test/java/`: application and controller tests
- `pom.xml` and `.mvn/`: Maven configuration and wrapper
- `.gitlab-ci.yml`: the GitLab CI pipeline the module used for submissions

## Running it

From this folder, with Java 17 installed:

```sh
./mvnw spring-boot:run   # start the service
./mvnw test              # run the tests
```

On Windows, use `mvnw.cmd`.

---

<sub>[← Back to Software Engineering](../../../README.md) · [Year 3](../../../../README.md)</sub>
