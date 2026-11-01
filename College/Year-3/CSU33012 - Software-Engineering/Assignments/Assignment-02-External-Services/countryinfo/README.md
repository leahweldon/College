# Country Information — External REST API Integration

**CSU33012 – Software Engineering · Trinity College Dublin · 2023–2024**

## Overview

This Spring Boot application integrates with the third-party REST Countries API. A controller delegates to a service using Spring `RestTemplate`, while typed domain classes map country, geographic, translation and population data returned as JSON.

## API and behaviour

| Method | Path | Purpose |
|---|---|---|
| `GET` | `/countries/{countryname}` | Fetch country information |
| `GET` | `/countries/{countryname}/flag` | Fetch a country flag URL |
| `GET` | `/countries/{countryname}/map` | Fetch a map URL |
| `GET` | `/countries/{countryname}/continents` | Return continent names |
| `GET` | `/countries/{substring}/mostPopulous` | List matching countries by descending population |
| `GET` | `/countries/{substring}/mostPopulousWithPopulation` | Include populations in the results |
| `GET` | `/countries/{countryname}/translation/{language}` | Retrieve a translated country name |

## Source layout

- `src/main/java/.../controller/CountryController.java` — HTTP endpoints
- `src/main/java/.../service/CountryService.java` — external API access and response processing
- `src/main/java/.../domain/` — Java models for REST Countries JSON fields
- `src/main/java/.../CountryinfoApplication.java` — application entry point and `RestTemplate` bean
- `src/test/java/` — preserved application and controller tests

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

The archived code calls `https://restcountries.com/v3.1/`; this API is external and may have changed since the assignment was completed. Behaviour, JSON schema compatibility, error handling and live API availability have not been independently revalidated. Some methods retain commented-out assignment scaffolding.

## Historical archive and verification

Some initial structure and tests may have been supplied as part of the teaching materials.

Running locally requires Java 17 or compatible tooling, Maven dependencies, and an appropriate network connection for any external services.
