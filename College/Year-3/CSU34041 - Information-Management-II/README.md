
# CSU34041 – Information Management II

Coursework completed for **CSU34041 – Information Management II** during Year 3 of Computer Science at **Trinity College Dublin (2023–2024)**.

## Overview

Information Management II explored the principles of relational database systems, with an emphasis on database design, data modelling, SQL, normalisation and integrity constraints.

The module examined how information can be structured, stored, queried and maintained efficiently while preserving data consistency and supporting reliable database operations.

The practical coursework comprised five continuous assessment tasks, progressing from SQL fundamentals and relational queries to functional dependency analysis, schema design and the enforcement of database constraints.

The assignments demonstrate the application of database theory to practical scenarios, including customer records, football league management, airline reservations, hotel bookings and organisational data.

## Topics Covered

- Relational database systems and database management systems (DBMS)
- Relational data models, schemas and database architecture
- SQL data definition and manipulation
- Table creation, insertion, updating and deletion
- Relational queries, filtering, sorting and joins
- Entity–relationship modelling and database design
- Functional dependencies and determinants
- Primary keys, candidate keys and foreign keys
- Database normalisation and relational decomposition
- Referential integrity and integrity constraints
- Relational schema design and relationships
- Transaction processing and concurrency control
- Database security, privacy and data protection

## Technologies and Methods

| Category | Technologies and Techniques |
|---|---|
| Database Management | MariaDB, MySQL |
| Database Interface | phpMyAdmin |
| Query Language | SQL |
| Data Definition | `CREATE TABLE`, primary keys, foreign keys and column constraints |
| Data Manipulation | `INSERT`, `UPDATE`, `DELETE` |
| Data Retrieval | `SELECT`, `WHERE`, `ORDER BY`, `DISTINCT`, `LIKE`, `JOIN` |
| Database Design | Relational schemas, entity–relationship modelling and functional dependencies |
| Data Integrity | Referential integrity, uniqueness constraints and `NULL` handling |
| Database Theory | Normalisation, relational decomposition, transaction processing and concurrency control |

Technologies and techniques vary between assignments.

## Repository Contents

The module contains five continuous assessment tasks, organised into four assignment folders.

| Assignment | Description | Coursework |
|---|---|---|
| **CA Task 01 – SQL Fundamentals** | Relational table creation, data manipulation and SQL querying | [SQL Source](Assignments/Assignment-01-SQL-Fundamentals/queries.sql) · [Execution Evidence](Assignments/Assignment-01-SQL-Fundamentals/Query-Execution-Evidence.pdf) |
| **CA Task 02 – Functional Dependencies and Normalisation** | Functional dependency analysis, relational decomposition and database constraints | [Assignment Submission](Assignments/Assignment-02-Functional-Dependencies-and-Normalisation/Submission.pdf) |
| **CA Tasks 03–04 – Relational Design and SQL** | Airline reservation database design, referential integrity and hotel booking queries | [Assignment Submission](Assignments/Assignment-03-04-Relational-Design-and-SQL/Submission.pdf) |
| **CA Task 05 – Database Constraints** | Relational integrity, schema definitions and the effects of SQL operations | [Assignment Submission](Assignments/Assignment-05-Database-Constraints/Submission.pdf) |

## Coursework

### CA Task 01 - SQL Fundamentals

The first assignment introduced SQL through the creation and manipulation of a relational customer database using MariaDB/MySQL.

The coursework involved defining a `Customers` table, populating it with sample records and performing SQL operations to retrieve, filter, modify and organise the stored information.

Key concepts demonstrated include:

- Creating relational tables with appropriate data types and primary keys.
- Inserting records using `INSERT INTO`.
- Retrieving complete datasets and selected records using `SELECT`.
- Filtering results with `WHERE`, `AND` and `LIKE`.
- Identifying distinct values using `DISTINCT`.
- Sorting query results with `ORDER BY`.
- Checking for missing information using `IS NULL` and `IS NOT NULL`.
- Modifying and removing records using `UPDATE` and `DELETE`.

The assignment includes the original SQL source and recorded query execution results from the university's phpMyAdmin environment.

**Source:** [`queries.sql`](Assignments/Assignment-01-SQL-Fundamentals/queries.sql)

**Execution Evidence:** [SQL Query Results](Assignments/Assignment-01-SQL-Fundamentals/Query-Execution-Evidence.pdf)

### CA Task 02 - Functional Dependencies and Normalisation

The second assignment explored relational database design through a football league management scenario.

The objective was to identify the information required to represent teams, players, positions and performance attributes, establish relationships between those attributes, and develop an appropriate relational structure.

The coursework examines:

- Identifying entities and relevant attributes from a problem description.
- Distinguishing unique identifiers from non-unique attributes.
- Determining functional dependencies between database attributes.
- Constructing functional dependency diagrams.
- Identifying primary, foreign and composite keys.
- Decomposing data into related tables.
- Defining assumptions and constraints for the resulting database model.

The proposed design separates team information, player details and position-specific expertise into related structures, illustrating the relationship between functional dependencies and database normalisation.

**Submission:** [Functional Dependencies and Normalisation](Assignments/Assignment-02-Functional-Dependencies-and-Normalisation/Submission.pdf)

### CA Tasks 03–04 - Relational Database Design and SQL Queries

The third and fourth continuous assessments examined relational schema design, referential integrity and SQL querying through two database scenarios.

#### CA Task 03 - Airline Reservation Database

This task involved analysing the relationships within an airline reservation system and developing SQL statements to represent its relational schema.

The database scenario included information about flights, flight legs, aircraft, airports, fares, seats and reservations.

The work focused on:

- Identifying referential integrity relationships between tables.
- Defining primary and foreign key constraints.
- Translating a relational schema into SQL table definitions.
- Representing dependencies between related database entities.
- Applying data types and integrity constraints to database attributes.

The resulting SQL statements demonstrate the process of translating a database design into relational table definitions.

#### CA Task 04 - Hotel Booking Database

This task applied SQL querying techniques to a hotel reservation database containing information about hotels, rooms, guests and bookings.

The queries addressed:

- Retrieving complete hotel records.
- Filtering hotels by city.
- Combining guest, booking and hotel information using joins.
- Sorting query results according to specified attributes.

Together, these tasks demonstrate database design and querying across interconnected relational structures.

**Submission:** [Relational Database Design and SQL Queries](Assignments/Assignment-03-04-Relational-Design-and-SQL/Submission.pdf)

### CA Task 05 - Database Integrity Constraints

The final continuous assessment investigated the role of integrity constraints in maintaining consistency within a relational database.

The coursework used a company database model containing employees, departments, projects, department locations, dependants and employee project assignments.

The assessment explored how SQL operations interact with the rules governing relationships between tables.

Key areas included:

- Defining relational tables with primary and foreign keys.
- Representing relationships between employees, departments and projects.
- Populating tables with sample records.
- Evaluating the effects of `INSERT`, `UPDATE` and `DELETE` operations.
- Identifying operations that violate referential integrity.
- Understanding the effects of `NOT NULL` and uniqueness constraints.
- Explaining why particular database operations succeed or fail.

The submission includes SQL schema definitions, sample data and written analysis of database operations and their integrity implications.

**Submission:** [Database Integrity Constraints](Assignments/Assignment-05-Database-Constraints/Submission.pdf)

## Academic Context

**Institution:** Trinity College Dublin  
**Degree:** Computer Science  
**Module:** CSU34041 – Information Management II  
**Academic Year:** 2023–2024  
**Year:** 3

The repository preserves my original coursework submissions, SQL implementations, database design exercises and selected study notes.

The coursework reflects the assignments completed during the module, with accompanying documentation provided to explain their technical context and organisation.

See [PROVENANCE.md](PROVENANCE.md) for further information about the original coursework and its attribution.
