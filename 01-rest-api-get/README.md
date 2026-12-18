# ColdFusion REST API Integration - GET
### Consuming JSON APIs Using Adobe ColdFusion

## About This Project

I created this project to demonstrate how a ColdFusion
application communicates with a REST API to retrieve
and process information.

Having worked with enterprise ColdFusion applications
and API integrations, I wanted to create a small
example that demonstrates the complete process,
from sending an HTTP request to handling the response.

For this demonstration, I chose an insurance claims
lookup scenario because of my professional experience
working with insurance applications.

The application retrieves fictional claim information
from a locally hosted API using HTTP GET requests.

My focus was on implementing reusable CFML code,
processing JSON responses, validating user input,
and handling API errors appropriately.

## What the Application Does

The application allows a user to enter a claim ID
and retrieve the associated claim information.

For example, when a user enters Claim ID 101,
the application sends an HTTP GET request to
the sample API.

The API returns a JSON response containing
fictional claim information.

The ColdFusion application processes the response
and displays the claim details.

### Sample JSON Response

```json
{
  "id": 101,
  "type": "Auto",
  "status": "Open"
}
```

All claim information used in this project is fictional.

## How I Implemented the Integration

### 1. Creating the API Consumer

I created a ColdFusion Component named
ClaimApiClient.cfc to handle communication
with the API.

Instead of writing HTTP request logic directly
inside the presentation page, I separated it
into a reusable component.

This makes the integration logic easier to
understand, maintain, and reuse.

The application uses:

- cfhttp to send HTTP requests
- cfhttpparam to pass request parameters
- HTTP headers to indicate the expected response format
- Request timeouts to avoid indefinite waiting

### 2. Sending the HTTP GET Request

The API consumer sends an HTTP GET request
using the claim ID provided by the user.

Example:

```cfml
<cfhttp
    url="#arguments.endpoint#"
    method="get"
    timeout="8"
    result="httpResult"
    throwonerror="false"
    redirect="false">

    <cfhttpparam
        type="url"
        name="id"
        value="#arguments.claimID#">

    <cfhttpparam
        type="header"
        name="Accept"
        value="application/json">

</cfhttp>
```

The API endpoint is configured separately
rather than being supplied directly by the user.

This helps keep the API integration configuration
separate from the user interface.

### 3. Processing JSON Responses

After receiving the API response, the application
checks the HTTP status code.

For successful responses, it validates the JSON
before deserializing the response.

I used:

- isJSON()
- deserializeJSON()
- Struct validation

The application also verifies that the response
contains the expected claim information before
displaying the results.

### 4. Handling API Errors

One of my objectives was to demonstrate
how applications should respond when an API
request does not succeed.

The sample application includes several
error-handling scenarios.

| Scenario | Expected Application Behavior |
|----------|-------------------------------|
| Successful request (200) | Display claim details |
| Claim not found (404) | Display a friendly not-found message |
| Service unavailable (503) | Display a service-unavailable message |
| Invalid JSON | Display an invalid-response message |
| Invalid claim ID | Display an input validation message |
| Connection failure | Handle the error without exposing internal details |

The application uses cftry and cfcatch
to handle unexpected request failures.

I also included a request timeout and
avoided displaying internal exception details
directly to the user.

These scenarios demonstrate the API error
handling implemented in the sample code.

Individual test execution results are
recorded separately.

### 5. Input Validation

Before making an API request, the application
checks the claim ID entered by the user.

The sample accepts a numeric claim identifier
containing up to four digits.

Invalid input is rejected before sending
the HTTP request.

The application also uses output encoding
when displaying response information.

### 6. Creating a Local Mock API

To test the integration without relying on
an external API, I created a local mock endpoint.

The endpoint returns fictional insurance
claim information in JSON format.

It also supports predefined error scenarios
that help demonstrate how the API consumer
responds to unsuccessful requests.

Using a local endpoint allows me to test
the application without external credentials
or actual customer information.

## Technical Issue Encountered During Development

During development, I identified an issue
with the variable name used to initialize
the API component.

Initially, I used:

```cfml
<cfset client = new components.ClaimApiClient()>
```

However, Client is a built-in ColdFusion scope.

Using client as the component instance variable
created a naming conflict.

I corrected the implementation by using
a descriptive variable name with explicit scoping:

```cfml
<cfset variables.ClientC =
    new components.ClaimApiClient()>
```

I also updated the references to the
component instance.

After making the correction, I tested
the application again on ColdFusion 2023.

The updated application worked as expected.

This issue reinforced the importance of
understanding ColdFusion variable scopes
and using clear naming conventions.

## Technologies Used

| Technology | How I Used It |
|------------|---------------|
| Adobe ColdFusion 2023 | Application execution and local testing |
| CFML | Application development |
| ColdFusion Components | Reusable API integration logic |
| cfhttp | HTTP GET requests |
| cfhttpparam | Request parameters and headers |
| JSON | Data exchange and response processing |
| cftry / cfcatch | Exception handling |
| HTML / CSS | User interface |
| Visual Studio Code | Code development and troubleshooting |

## Project Files

```text
01-rest-api-get/
│
├── README.md
├── Application.cfc
├── config.cfm
├── index.cfm
│
├── components/
│   └── ClaimApiClient.cfc
│
├── mock-api/
│   └── claims.cfm
│
├── assets/
│   └── site.css
│
├── docs/
│   └── architecture-and-errors.md
│
└── tests/
    ├── manual-test-cases.md
    └── test-results-template.md
```

### Application.cfc

Defines the ColdFusion application configuration.

### config.cfm

Contains the local API endpoint configuration.

### index.cfm

Provides the user interface for entering a
claim ID and displaying the API response.

### ClaimApiClient.cfc

Contains the HTTP request, JSON processing,
and error-handling logic.

### mock-api/claims.cfm

Provides fictional claim responses for testing.

### architecture-and-errors.md

Documents the application design,
request flow, and error-handling approach.

### tests/

Contains functional test scenarios
and a template for recording actual results.

## Running the Application

The project can be executed using
Adobe ColdFusion 2023.

1. Download or clone the repository.
2. Copy the project folder into a
   ColdFusion web-accessible directory.
3. Update config.cfm with the correct
   local API endpoint URL.
4. Open the mock API endpoint in the browser.
5. Verify that the endpoint returns JSON.
6. Open index.cfm.
7. Enter a sample claim ID.
8. Review the returned information.
9. Test the documented error scenarios.

The application does not require
an external API subscription or database.

## Local Testing

**Project Status: Implemented and Locally Tested**

I deployed the application on my local
Adobe ColdFusion 2023 server.

During testing, I identified and corrected
the component variable naming issue.

After the correction, I successfully
executed the application and confirmed
that it worked as expected.

### Test Environment

- Application Server: Adobe ColdFusion 2023
- Environment: Local Development
- Testing Approach: Manual Functional Testing

### Validation Summary

- Local application deployment was successful.
- The component initialization issue was corrected.
- The updated application executed successfully.
- The observed functionality worked as expected.

Detailed test scenarios are included in
tests/manual-test-cases.md.

Individual error-handling test results should
be recorded as they are verified.

## What I Learned

### Keep API Integration Logic Separate

Creating a dedicated CFC for API communication
helps separate integration logic from the
application's presentation layer.

### Understand ColdFusion Variable Scopes

The component naming issue reminded me
that ColdFusion's built-in scopes need
to be considered when naming application variables.

### Handle Unsuccessful API Responses

An API integration should not assume that
every request will return a successful response.

Checking status codes and validating response
data helps prevent unexpected application behavior.

### Validate Data Before Processing

Both user input and API responses should
be validated before they are used.

### Test Error Scenarios

Testing should cover more than successful
API responses.

Connection problems, invalid inputs,
and unexpected response formats should also
be considered during application development.

## Next Steps

This project currently demonstrates consuming
a REST-style API using HTTP GET.

I plan to expand my REST API Integration portfolio
with separate examples covering:

- POST requests to create resources
- PUT requests to update resources
- DELETE requests to remove resources
- XML request and response processing
- Additional troubleshooting scenarios

These will be added as separate demonstrations
within the REST API Integration repository.

## About Me

I'm Sravanthi Aitha, an Adobe Certified
ColdFusion Developer with over 14 years
of IT experience.

My background includes enterprise application
development, database integration,
REST API integration, application modernization,
and production troubleshooting.

I also have approximately seven years
of experience working with insurance applications.

I enjoy working on practical technical problems
and finding ways to make enterprise applications
more maintainable and reliable.

## Disclaimer

This project is an independently developed
technical demonstration inspired by my
professional experience.

All claim records and API responses are fictional.

No proprietary employer code, confidential
information, actual insurance records,
or production API credentials are included.

The sample application is intended
for local development and educational purposes.
