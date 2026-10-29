# Registration workflow - design interpretation

**Historical source:** Group 28 report (14 October 2022), Leah Weldon's presentation script and registration activity diagram.

The diagram models an online sports-club registration process with **four swimlanes**: user, registration system, Gardaí and club treasurer.

1. A visitor logs in or signs up. New applicants supply the required details and undergo account verification.
2. Incorrect login or account verification leads to an error or an unsuccessful application path.
3. Applicants under 18 must provide consent.
4. Applicants choose a member or referee registration route.
5. Referee applicants undergo additional documentation and vetting checks; failed vetting terminates the application.
6. Applicants must accept the club rules.
7. Applicants pay online or in person. The club treasurer confirms in-person payment. Failed or unconfirmed payment terminates the original diagram's successful path.
8. Successful applicants can submit special requests and conclude registration.
