<sub>[← CSU33012 · Software Engineering](../../../README.md) · [Year 3](../../../../README.md)</sub>

# Country Info · External REST API integration

**CSU33012 · Software Engineering · Assignment 02 · 2023–24**
**Java 17 · Spring Boot · RestTemplate**

A Spring Boot service built on the public REST Countries API. The controller passes requests to a service that calls the API with `RestTemplate`, and typed domain classes map the country, geography, translation and population data in its JSON responses.

## Endpoints

| Method | Path | Purpose |
|---|---|---|
| `GET` | `/countries/{countryname}` | Country information |
| `GET` | `/countries/{countryname}/flag` | Flag image URL |
| `GET` | `/countries/{countryname}/map` | Map URL |
| `GET` | `/countries/{countryname}/continents` | Continent names |
| `GET` | `/countries/{substring}/mostPopulous` | Matching countries, most populous first |
| `GET` | `/countries/{substring}/mostPopulousWithPopulation` | The same list with populations |
| `GET` | `/countries/{countryname}/translation/{language}` | The country's name in another language |

## Source layout

- `src/main/java/.../controller/CountryController.java`: the endpoints
- `src/main/java/.../service/CountryService.java`: API calls and response processing
- `src/main/java/.../domain/`: Java models for the REST Countries JSON
- `src/main/java/.../CountryinfoApplication.java`: the entry point and `RestTemplate` bean
- `src/test/java/`: application and controller tests

The service calls `https://restcountries.com/v3.1/`, so it needs an internet connection, and its results depend on that API's current response format. Some methods still contain the assignment's commented-out starter code.

## Running it

From this folder, with Java 17 installed:

```sh
./mvnw spring-boot:run   # start the service
./mvnw test              # run the tests
```

On Windows, use `mvnw.cmd`.

---

<sub>[← Back to Software Engineering](../../../README.md) · [Year 3](../../../../README.md)</sub>
