# Assignment 02 – External Services

**CSU33012 – Software Engineering | Trinity College Dublin | 2023–2024**

## Overview

This assignment contains the original [`countryinfo/`](countryinfo/) Spring Boot application. It exposes country-information HTTP endpoints while consuming the external REST Countries API (`restcountries.com`).

The implementation contains a controller, service layer, and Java domain classes for deserialising external API responses. Its supported operations include retrieving country information, flag and map URLs, continents, translations and population-sorted country name queries.

## Coursework Contents

- `countryinfo/src/main/java/` — Spring Boot application, REST controller, service and domain models
- `countryinfo/src/test/java/` — original Spring Boot and controller test sources
- `countryinfo/pom.xml` — Maven dependencies and build configuration
- `countryinfo/.mvn/`, `mvnw`, `mvnw.cmd` — original Maven wrapper support
- `countryinfo/src/main/resources/` — application resources

## Technical Context

- Java 17, Spring Boot, Spring MVC and Maven
- `RestTemplate` for external HTTP API requests
- JSON response mapping into typed Java domain objects
- HTTP response status handling
- JUnit/Spring Boot controller integration tests

## Archive Note

The project depends on a third-party web API whose current response schema and behaviour may differ from the 2023 coursework environment.

Generated `target/` output, IDE configuration, Git history and GitLab boilerplate README text were excluded to keep the public-facing code archive focused on original work.
