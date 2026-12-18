# ColdFusion REST API Integration | Claims Lookup Demo

**Portfolio project (independently developed).** A ColdFusion 2023-targeted demonstration of **consuming a JSON REST-style HTTP API** with `cfhttp`, validating responses, handling HTTP errors, and displaying safe CFML output.

The **insurance claims** subject connects to my professional insurance-domain experience, but all IDs and records are **fictional**. This sample is separate from my ODOT modernization collection.

## Highlights

- A simple local **mock API provider**: `mock-api/claims.cfm` (returns JSON and meaningful HTTP statuses).
- A CFC **HTTP consumer**: `components/ClaimApiClient.cfc` makes server-side GET requests using `cfhttp` and `cfhttpparam`.
- `isJSON()` and `deserializeJSON()` to process the response safely.
- Differentiates success, not-found, unavailable, malformed JSON, and connection failure.
- Input format validation, output encoding, request timeout, no credentials, and a fixed local endpoint.
- A usable CFML page to exercise the integration.

## File map

```text
coldfusion-rest-api-portfolio/
  Application.cfc
  config.cfm
  index.cfm
  components/ClaimApiClient.cfc
  mock-api/claims.cfm
  assets/site.css
  tests/manual-test-cases.md
  tests/test-results-template.md
  docs/architecture-and-errors.md
  README.md
```

## Run locally on Adobe ColdFusion 2023

1. Extract the folder to your **ColdFusion webroot**, using folder name `coldfusion-rest-api-portfolio`.
2. Open `config.cfm` and update **only this administrator-controlled value** to match the real host, port and context path for your **local** ColdFusion server:
   ```cfml
   <cfset apiEndpoint = "http://127.0.0.1:8500/coldfusion-rest-api-portfolio/mock-api/claims.cfm">
   ```
3. Visit `http://127.0.0.1:8500/coldfusion-rest-api-portfolio/mock-api/claims.cfm?id=101` first (adjust based on your configuration). Expect JSON representing fictionally identified claim 101.
4. Visit `http://127.0.0.1:8500/coldfusion-rest-api-portfolio/index.cfm` (adjust host/port) and enter different IDs.
5. Record the outcomes in `tests/test-results-template.md` after **actually running each test**.

**No external API subscription, database, credentials, or internet connectivity is required.** Requests use the URL configured locally within `config.cfm`.

## Demo inputs / expected behavior

| Input | Mock HTTP response | Client behavior |
|---|---|---|
| 101, 102 | 200 + valid JSON | Show fictional claim details |
| 999 | 404 | Friendly “Claim not found” message |
| 503 | 503 | Friendly “Service temporarily unavailable” message |
| 998 | 200 + malformed JSON | “API returned invalid JSON” message |
| ABC | No API call | Validation message |
| Endpoint changed to unused local port | Transport failure | Generic connection error (restore configuration afterward) |

These are **expected** values, not recorded test passes. Test them on your local CF2023 instance.

## Architecture and error handling

The form submits to a ColdFusion page, which validates the ID, calls the `ClaimApiClient` component, and renders the resulting struct. The component calls a fixed local HTTP endpoint and interprets HTTP status and JSON structure. The endpoint provides only dummy data and deliberate error scenarios. See [architecture and errors](docs/architecture-and-errors.md).

## Scope

- Provides a **GET** API consuming example using an independent local API fixture. Not an actual insurance carrier API or production application.
- Does not implement OAuth, persistence, a production API gateway, caching, retry/backoff, rate limiting or full observability. Those would be separate enhancements.
- The mock endpoint is **not authenticated**: keep this demo local and do not expose it on a public server.
- No live Adobe ColdFusion test has been run by the generator. The archive/vocabulary was inspected, but **you should validate CFML compilation and outputs locally**.

## Future upgrades

Add controlled POST with JSON body, dedicated integration tests, and a mock XML response to showcase handling both JSON and XML.

## References

- [Adobe ColdFusion cfhttp documentation](https://helpx.adobe.com/coldfusion/cfml-reference/coldfusion-tags/tags-g-h/cfhttp.html)
- [Adobe ColdFusion IsJSON](https://helpx.adobe.com/coldfusion/cfml-reference/coldfusion-functions/functions-in-k/isjson.html)

## Confidentiality

An original educational demonstration with synthetic data. No proprietary source code, actual claim records, customer information, internal URLs, API keys, or real credentials are used.
