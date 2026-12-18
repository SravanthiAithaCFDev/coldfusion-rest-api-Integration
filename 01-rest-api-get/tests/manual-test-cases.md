# Manual test scenarios (local CF2023)

1. **API fixture:** Open `mock-api/claims.cfm?id=101`. Expect HTTP 200 and a JSON object with id, type, and status.
2. **Happy path, claim 101:** Open `index.cfm?id=101`. Expect ID 101 and status Open.
3. **Happy path, claim 102:** Open `index.cfm?id=102`. Expect ID 102 and Under Review.
4. **Not found:** Open `index.cfm?id=999`. Expect HTTP 404 reported in the UI and a friendly message.
5. **Unavailable:** Open `index.cfm?id=503`. Expect HTTP 503 and service-unavailable message.
6. **Malformed JSON:** Open `index.cfm?id=998`. Expect JSON parse-validation message.
7. **Invalid input:** Open `index.cfm?id=ABC`. Expect local validation and no API request.
8. **Transport error:** Temporarily edit `config.cfm` to use an unused local port; expect safe connection error. Restore immediately.
9. **Keyboard/UI:** Navigate the form by keyboard and verify basic focus visibility.
10. **Browser response:** Verify page rendering and no unexpected server errors.

Record actual results for every scenario; do not mark unexecuted cases as passed.
