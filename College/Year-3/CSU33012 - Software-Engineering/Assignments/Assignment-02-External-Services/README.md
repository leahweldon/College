<sub>[← CSU33012 · Software Engineering](../../README.md) · [Year 3](../../../README.md)</sub>

# Assignment 02 · External services

**CSU33012 · Software Engineering · Trinity College Dublin · Year 3 · 2023–24**
**Java 17 · Spring Boot · RestTemplate · JUnit**

This assignment is the [`countryinfo/`](countryinfo/README.md) service: a Spring Boot app with its own country-information endpoints, which gets its data from the public REST Countries API (`restcountries.com`).

It has a controller, a service layer, and Java domain classes that the API's JSON responses are mapped into. It can return a country's details, flag and map links, continents and name translations, and list matching countries by population.

## Contents

- `countryinfo/src/main/java/`: the application, REST controller, service and domain models
- `countryinfo/src/test/java/`: application and controller tests
- `countryinfo/pom.xml`: Maven dependencies and build configuration
- `countryinfo/.mvn/`, `mvnw`, `mvnw.cmd`: the Maven wrapper
- `countryinfo/src/main/resources/`: application resources

## Concepts

- Java 17, Spring Boot, Spring MVC and Maven
- `RestTemplate` for outgoing HTTP requests
- Mapping JSON responses to typed Java objects
- HTTP status handling
- JUnit and Spring Boot controller tests

---

<sub>[← Back to Software Engineering](../../README.md) · [Year 3](../../../README.md)</sub>
