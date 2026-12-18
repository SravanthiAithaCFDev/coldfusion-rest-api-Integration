# ColdFusion REST API Integration

## About This Repository

I created this repository to share practical examples
of REST API integration using Adobe ColdFusion.

Throughout my career, I've worked with enterprise
ColdFusion applications involving database interactions,
business logic, and integration with other systems.

I wanted to use this portfolio to demonstrate how
ColdFusion applications can communicate with REST APIs,
exchange data, handle responses, and manage errors.

Rather than combining everything into one application,
I've organized the examples by HTTP method so that
each implementation can be explored separately.

The projects use fictional insurance claims scenarios,
inspired by my professional experience working
with insurance applications.

## What I'm Demonstrating

The main areas I want to demonstrate include:

- Consuming REST APIs using ColdFusion
- Sending HTTP requests using cfhttp
- Passing parameters and headers using cfhttpparam
- Processing JSON responses
- Using reusable ColdFusion Components (CFCs)
- Handling HTTP errors and exceptions
- Validating input and response data
- Separating API integration logic from presentation
- Testing successful and unsuccessful API requests

## Projects

### 01. REST API Integration - GET

**Status: Implemented and Locally Tested**

[View GET Integration Project](01-rest-api-get/README.md)

I started with GET because retrieving information
from APIs is a common integration requirement.

For this example, I developed a small insurance
claims lookup application.

The application accepts a fictional claim ID,
sends an HTTP GET request to a locally hosted API,
processes the JSON response, and displays the results.

The implementation demonstrates:

- HTTP GET requests
- Request parameters and headers
- JSON deserialization
- HTTP status code handling
- Input validation
- Exception handling
- Reusable CFC-based integration logic

During development, I also identified a variable
naming conflict involving ColdFusion's built-in
Client scope.

I corrected the component instance variable name
and successfully retested the application.

The updated sample worked as expected on my
local Adobe ColdFusion 2023 server.

Detailed implementation notes and test scenarios
are available in the project folder.

---

### 02. REST API Integration - POST

**Status: Planned**

The next example will demonstrate submitting
information to an API using HTTP POST.

I plan to cover:

- Creating JSON request payloads
- Sending request bodies
- Handling response codes
- Validating submitted information
- Processing success and error responses

The demonstration will use fictional insurance
claim registration.

---

### 03. REST API Integration - PUT

**Status: Planned**

This example will focus on updating
an existing resource through an API.

The planned implementation includes:

- Sending HTTP PUT requests
- Updating fictional claim information
- JSON request processing
- Input validation
- Handling unsuccessful responses

---

### 04. REST API Integration - DELETE

**Status: Planned**

This example will demonstrate deleting
a fictional resource through an API.

The planned implementation includes:

- Sending HTTP DELETE requests
- Identifying the resource to delete
- Processing HTTP response codes
- Handling missing resources
- Error handling and validation

All deletion examples will use fictional data.

---

## Repository Structure

```text
coldfusion-rest-api-integration/
│
├── README.md
│
├── 01-rest-api-get/
│   ├── README.md
│   ├── Application.cfc
│   ├── config.cfm
│   ├── index.cfm
│   ├── components/
│   ├── mock-api/
│   ├── assets/
│   ├── docs/
│   └── tests/
│
├── 02-rest-api-post/   (Planned)
│
├── 03-rest-api-put/    (Planned)
│
└── 04-rest-api-delete/ (Planned)
```

The additional project folders will be created
as each implementation is developed.

## Technologies Used

| Technology | Purpose |
|------------|---------|
| Adobe ColdFusion | Application development |
| CFML | Backend implementation |
| ColdFusion Components | Reusable integration logic |
| cfhttp / cfhttpparam | 
