
# CSU22041 – Information Management I

Coursework completed for **CSU22041 – Information Management I** during Year 2 of Computer Science at **Trinity College Dublin**.

## Overview

This module developed an understanding of information management and information-system design, focusing on the representation, organisation and modelling of data and the processes through which information is collected, processed and maintained.

The coursework introduced Unified Modeling Language (UML) for analysing system requirements and representing software behaviour and structure, alongside XML, XQuery and foundational Semantic Web concepts for working with structured and interconnected information.

The repository preserves a collaborative UML design project undertaken in October 2022, in which Group 28 designed a conceptual information-management system for a local sports club. The project explores membership registration, referee applications, identity verification, payment processing, training participation and club administration through use-case, class and activity diagrams.

The original group report and my individual registration activity diagram are retained alongside supporting documentation describing the system design, registration workflow and division of work.

## Topics Covered

- Information management and information-system design
- Requirements analysis, domain modelling and system specification
- Unified Modeling Language (UML) and object-oriented modelling
- UML use-case diagrams, actors and system interactions
- UML class diagrams, attributes, operations and relationships
- UML activity diagrams, control flow and process modelling
- Swimlanes, decision nodes, conditional branches and workflow termination
- Modelling registration, authentication and verification processes
- Multi-actor systems and external stakeholder interactions
- Business-process analysis and administrative workflows
- Ethical considerations in information-system design
- XML documents and hierarchical data representation
- XML querying using XQuery
- Semantic Web concepts, linked data and RDF
- Technical documentation, collaborative design and critical evaluation

## Technology

- **Modelling Language:** Unified Modeling Language (UML)
- **Diagramming Tools:** Lucidchart and diagrams.net
- **Data Technologies Studied:** XML, XQuery and RDF
- **Documentation:** Google Docs, Google Slides and PDF
- **Techniques:** Requirements analysis, use-case modelling, class modelling, activity modelling, workflow design and system evaluation

## Repository Contents

### Group Project – Local Sports Club Management System

The group project involved analysing the requirements of a local sports club and designing a conceptual information-management system to support its principal administrative and operational processes.

The proposed system considered both ordinary club members and referees, with workflows covering account registration, verification, eligibility requirements, membership payments and participation in club activities.

The group developed complementary UML models to describe the system from different perspectives:

1. **Use-Case Diagram:** Identified the principal system actors, supported interactions and registration or training-related operations.
2. **Class Diagram:** Represented the conceptual structure of the system through classes, attributes, operations and relationships.
3. **Registration Activity Diagram:** Modelled online registration, including account verification, age restrictions, referee eligibility, rules acceptance and payments.
4. **Club Activity Diagram:** Modelled the process of entering the club, verifying membership, selecting activities and participating in training.

The group also investigated ethical considerations and evaluated the strengths and limitations of its system models.

#### Project Files

| Resource | Files | Description |
|---|---|---|
| Group UML Design Report | [`Group-28-UML-Design-Report.pdf`](Group-Project/Reports/Group-28-UML-Design-Report.pdf) | Original collaborative report containing background research, ethical considerations, UML diagrams, workflow explanations, design evaluation and individual contributions |
| Registration Activity Diagram | [`Registration-Activity-Diagram.jpeg`](Group-Project/UML/Registration-Activity-Diagram.jpeg) | Original UML activity diagram representing the online registration process, developed as my principal individual contribution |
| Project Overview | [`Group-28-Project-Overview.md`](Group-Project/Documentation/Group-28-Project-Overview.md) | Retrospective documentation summarising the application domain, project objectives and proposed information system |
| Registration Workflow | [`Registration-Workflow.md`](Group-Project/Documentation/Registration-Workflow.md) | Supporting explanation of the registration process, including its principal stages, conditional branches and stakeholder responsibilities |
| Contributions and Provenance | [`Contributions-and-Provenance.md`](Group-Project/Documentation/Contributions-and-Provenance.md) | Documentation distinguishing the original collaborative coursework, individual contributions and subsequently prepared archive materials |

#### Individual Contribution – Online Registration Activity Diagram

My principal contribution focused on designing a UML activity diagram for a local sports club's **online registration system**.

The objective was to represent the complete registration process, including alternative pathways for ordinary members and referees, the verification steps required for different applicants, and the interactions between users, the registration system and external stakeholders.

The diagram was organised into four swimlanes:

| Swimlane | Responsibility |
|---|---|
| **User** | Initiates registration, supplies personal information, selects registration options and completes required actions |
| **Registration System** | Handles account registration, authentication, verification and progression through the registration workflow |
| **Gardaí** | Represents the external vetting process required for referee applications |
| **Club Treasurer** | Confirms membership payments completed in person |

The registration workflow covers the following stages:

1. **Account access and registration:** Determines whether an individual already has an account or needs to create one.
2. **Account verification:** Collects the required information and validates the applicant before allowing the registration process to continue.
3. **Age restrictions:** Introduces an additional consent requirement for applicants under 18.
4. **Registration type:** Distinguishes between applicants registering as ordinary club members and those applying to become referees.
5. **Referee verification:** Models the additional documentation and external vetting requirements associated with referee registration.
6. **Acceptance of club rules:** Requires applicants to accept the club's conditions before proceeding.
7. **Payment processing:** Represents alternative online and in-person payment pathways, including confirmation by the club treasurer.
8. **Additional preferences:** Allows applicants to submit special requests, such as preferences relating to training sessions or participation.
9. **Registration completion:** Concludes the process once the required steps have been completed successfully.

The diagram also represents unsuccessful verification, rejected conditions, alternative branches and termination paths.

An activity diagram was selected because the registration process contains multiple conditional decisions, dependencies and interactions between different stakeholders. Swimlanes distinguish the responsibilities of each participant, while decision nodes, transitions and joins illustrate how applicants progress through the workflow.

The design aimed to communicate a complex administrative process in a structured and understandable way, while making the conditions for progressing between different registration stages explicit.

The original group report attributes the following responsibilities to me:

- Designed the UML activity diagram for online user registration.
- Conducted background research relevant to the proposed system.
- Prepared the written description and explanation of the registration diagram.
- Presented the diagram during the group video presentation.
- Contributed to the overall UML design report.

The remaining system diagrams and project components were developed collaboratively, with the contributions of individual group members recorded in the original report.

#### Design Evaluation

The original group report discussed both the strengths and limitations of the proposed information system and its UML representations.

**Strengths**

- The use of multiple UML diagram types provided complementary views of the system's functionality, structure and behaviour.
- Activity diagrams made multi-stage administrative processes and conditional decisions easier to understand.
- Swimlanes distinguished responsibilities between users, internal systems and external stakeholders.
- The class diagram captured important entities and relationships required for managing a sports club.
- The registration workflow represented alternative routes and unsuccessful outcomes rather than assuming a single successful path.
- The diagrams provided a foundation for discussing and refining the proposed system's requirements.

**Limitations**

- Some administrative processes were simplified to maintain diagram readability.
- The activity diagrams did not describe every interaction or communication mechanism between stakeholders.
- Certain requirements, including aspects of vetting and documentation, could not be represented as entirely online processes.
- Not all structural elements in the class diagram were fully connected to the behaviours represented in the activity diagrams.
- The conceptual models did not constitute an implemented, integrated or tested software system.

These observations formed part of the project's critical evaluation and highlighted the practical trade-offs involved in modelling a complex information system.

## Academic Context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** CSU22041 – Information Management I  
**Academic Year:** 2022–2023  
**Year:** 2  
**Semester:** 1

## Archive Note

The Group 28 UML Design Report and Registration Activity Diagram are preserved as historical coursework from October 2022. The report documents the group's collaborative work and identifies the individual contributions of its members.

---

> This repository is maintained as a personal academic archive. The coursework reflects the concepts studied and designs developed during the module.
