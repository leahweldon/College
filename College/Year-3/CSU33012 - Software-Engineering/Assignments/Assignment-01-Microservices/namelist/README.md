<sub>[← CSU33012 · Software Engineering](../../../README.md) · [Year 3](../../../../README.md)</sub>

# Name List · Stateful Spring Boot REST service

**CSU33012 · Software Engineering · Assignment 01 · 2023–24**
**Java 17 · Spring Boot · Spring MVC**

A service that keeps a list of names in memory, with endpoints to add a name, get the sorted list and clear it. It covers JSON request bodies, DTOs, validation, HTTP status codes and stateful controllers.

## Endpoints

| Method | Path | Behaviour |
|---|---|---|
| `POST` | `/names` | Adds a name sent as JSON, e.g. `{"name":"Robin"}`; blank and duplicate names are rejected |
| `GET` | `/names` | Returns the names in alphabetical order, comma-separated |
| `GET` | `/reset` | Clears the list |

The list lives in memory, so it's empty again after a restart. `/reset` is a GET because that's what the assignment specified; in a real API a state-changing call like this would be a POST or DELETE.

## Source layout

- `src/main/java/.../controller/NamelistController.java`: the request handlers
- `src/main/java/.../dto/NameDto.java`: the input DTO
- `src/test/java/`: controller and application tests
- `pom.xml`: Maven and Spring Boot configuration

## Running it

From this folder, with Java 17 installed:

```sh
./mvnw spring-boot:run   # start the service
./mvnw test              # run the tests
```

On Windows, use `mvnw.cmd`.

---

<sub>[← Back to Software Engineering](../../../README.md) · [Year 3](../../../../README.md)</sub>
