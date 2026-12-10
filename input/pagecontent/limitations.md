Listed so that an app developer or a deployment can plan around them. Measured against SMART App Launch 2.2.0 on 10 December 2026.

- **Scopes are not enforced.** A launched app acts with all the privileges of the user who launched it. See [Scopes](scopes.html).
- **No encounter context in a standalone launch.** `launch/encounter` without an EHR launch is answered `501`.
- **`context-ehr-encounter`, `permission-offline` and `client-confidential-asymmetric` are not advertised**, though the first two work in the reference stack, until each is exercised end to end.
- **No backend services.** `client_credentials` with `system/` scopes is not implemented.
- **Launch context depends on the realm's flow order.** See [Launch context](context.html#fresh-context-per-launch).
- **Launch handles live in one JVM.** A clustered OpenMRS needs sticky sessions, which it already needs for the HTTP session.
- **No registration screen.** Apps are registered over REST only.
- **No conformance test run.** The server has not been run through the ONC Inferno SMART App Launch test kit.
