# ColdFusion REST API Integration Portfolio

## Overview

This repository showcases practical REST API integration techniques
using Adobe ColdFusion (CFML).

The projects demonstrate how ColdFusion applications communicate
with REST APIs, exchange JSON data, process HTTP responses,
handle errors, and integrate external services into
business applications.

The demonstrations use fictional insurance claims scenarios,
drawing on my professional experience developing and supporting
enterprise applications in the insurance domain.

Each project focuses on a specific HTTP method and includes
independently developed sample code, technical documentation,
and testing scenarios.

## Project Objectives

- Demonstrate REST API integration using Adobe ColdFusion.
- Implement HTTP operations using `cfhttp` and `cfhttpparam`.
- Process JSON request and response data.
- Develop reusable ColdFusion Components (CFCs).
- Implement input validation and exception handling.
- Handle HTTP response codes appropriately.
- Document API integration and troubleshooting workflows.
- Validate application functionality on Adobe ColdFusion 2023.

## Portfolio Projects

### 01. REST API Integration - GET

**Status:** Implemented and Locally Tested

**Technologies:** Adobe ColdFusion 2023, CFML, CFC,
REST API, HTTP GET, JSON, HTML, CSS

#### Project Overview

Demonstrates how a ColdFusion application
consumes a REST-style API to retrieve fictional
insurance claim information.

The application accepts a claim identifier,
sends an HTTP GET request to a locally hosted
mock API, processes the JSON response,
and displays the retrieved claim details.

#### Technical Features

- HTTP GET requests using `cfhttp`
- Request parameters using `cfhttpparam`
- JSON response validation and deserialization
- Input validation
- HTTP status code handling
- API exception handling
- Reusable API integration component
- Separation of presentation and integration logic
- Local mock API for independent testing

#### Validation

The application was successfully deployed and tested
on a local Adobe ColdFusion 2023 server.

A component variable naming conflict was identified
during development and corrected by using an
explicitly scoped variable.

The updated application executed successfully
and behaved as expected during local testing.

Individual test execution results are documented
separately as they are verified.

**[View GET Integration Project](01-rest-api-get/)**

---

### 02. REST API Integration - POST

**Status:** Planned

#### Planned Implementation

Demonstrates submitting JSON data from a ColdFusion
application to a REST API using HTTP POST.

#### Planned Technical Features

- HTTP POST requests
- JSON request payload creation
- Request headers and content types
- Server-side input validation
- API response processing
- HTTP error handling
- Reusable ColdFusion Components

---

### 03. REST API Integration - PUT

**Status:** Planned

#### Planned Implementation

Demonstrates updating an existing fictional
insurance claim record using HTTP PUT.

#### Planned Technical Features

- HTTP PUT requests
- JSON request and response handling
- Updating existing resource data
- Input validation
- Resource-not-found handling
- API exception handling

---

### 04. REST API Integration - DELETE

**Status:** Planned

#### Planned Implementation

Demonstrates deleting a fictional insurance
claim record through a REST API.

#### Planned Technical Features

- HTTP DELETE requests
- Resource identification
- HTTP status code validation
- Resource-not-found handling
- Error response processing
- Safe demonstration using fictional data

---

## Planned Repository Structure

```text
coldfusion-rest-api-integration/
|
|-- README.md
|
|-- 01-rest-api-get/
|   |-- README.md
|   |-- Application.cfc
|   |-- config.cfm
|   |-- index.cfm
|   |-- components/
|   |-- mock-api/
|   |-- assets/
|   |-- docs/
|   |-- tests/
|
|-- 02-rest-api-post/
|
|-- 03-rest-api-put/
|
|-- 04-rest-api-delete/
```

The POST, PUT, and DELETE project folders will be
added as their implementations are developed.

## Technologies and Tools

| Category | Technology |
|---|---|
| Application Server | Adobe ColdFusion 2023 |
| Programming Language | CFML |
| Application Components | ColdFusion Components (CFCs) |
| API Communication | REST-style HTTP APIs |
| HTTP Client | cfhttp, cfhttpparam |
| Data Format | JSON |
| Frontend | HTML, CSS |
| Development Tools | Visual Studio Code |
| Version Control | Git, GitHub |
| Testing | Manual Functional Testing |

## Technical Skills Demonstrated

- REST API Consumption
- HTTP Request and Response Processing
- JSON Serialization and Deserialization
- ColdFusion Component Development
- Application-Level Error Handling
- Input Validation
- API Troubleshooting
- Separation of Business Logic
- Reusable CFML Code Development
- Application Testing and Documentation

## Testing and Validation

Each implemented project is intended to include:

1. Test environment details
2. Functional test scenarios
3. Expected application behavior
4. Actual test execution results
5. Error-handling scenarios
6. Validation conclusions

The GET integration demonstration has been
deployed and tested locally on Adobe ColdFusion 2023.

Additional scenarios and HTTP methods will be
documented as they are implemented and validated.

## About Me

**Sravanthi Aitha**

Adobe Certified ColdFusion Developer  
Professional Scrum Master (PSM I)  
14+ Years of IT Experience

I specialize in developing, maintaining,
troubleshooting, and modernizing enterprise
ColdFusion applications.

My technical experience includes:

- Adobe ColdFusion / CFML
- ColdFusion Components (CFCs)
- REST API Integration
- SQL Server and Oracle
- HTML, CSS, and JavaScript
- Enterprise Application Modernization
- Production Support and Troubleshooting
- Application Testing and Validation

## Related Portfolio

**ColdFusion Application Modernization**

A separate portfolio repository demonstrating:

1. Enterprise ColdFusion Application Migration
2. Legacy Flash Navigation Modernization

Repository: `coldfusion-application-modernization`

## Disclaimer

All applications, claim records, API responses,
and related examples in this repository are
independently developed for portfolio and
educational purposes.

The demonstrations use fictional data and do not
contain proprietary employer source code,
confidential business information, or production data.
