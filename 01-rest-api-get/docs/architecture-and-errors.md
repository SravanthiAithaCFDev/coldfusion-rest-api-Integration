# Architecture and error handling

## Call flow

1. `index.cfm` receives an ID from its GET form, validates the ID's format, and invokes `ClaimApiClient.getClaim()`.
2. `ClaimApiClient.cfc` sends a server-side HTTP GET with `cfhttp`, an `Accept: application/json` header, and a URL parameter.
3. `mock-api/claims.cfm` returns a JSON payload and sets an HTTP status.
4. The client checks the HTTP status, confirms the body is JSON and contains expected keys, and builds a response struct with `success`, `httpStatus`, `message`, and `data`.
5. `index.cfm` encodes any rendered remote strings with `encodeForHTML()`.

## Known error cases

| Situation | HTTP status | App handling |
| --- | --- | --- |
| Valid claim | 200 | Parse JSON, validate fields, display details |
| Claim not found | 404 | Friendly not-found text |
| Service unavailable | 503 | Helpful unavailability text |
| Malformed JSON | 200 | Explicit parsing validation error |
| Network failure | Varies | Catch exception, do not expose configuration |
| Invalid user ID | No request | Reject before calling API |

## Security boundaries

The API endpoint is server-owned configuration (`config.cfm`) rather than visitor-supplied input. Leave it pointing at an approved **loopback/local** server, and do not publish the fixture to the public internet. No request/response bodies, internal hosts, or secrets are written to logs. For production use, review SSRF controls, TLS, API authentication, input schema requirements, observability, and exception handling with your organization.
